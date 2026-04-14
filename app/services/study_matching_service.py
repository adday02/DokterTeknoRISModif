"""Study Matching Service for auto-matching Orthanc studies with worklists."""
from datetime import datetime, date
from typing import Optional, Dict, List, Tuple
from app import db
from app.models import Worklist, OrthancStudy, StudyWorklistLink


class StudyMatchingService:
    """Service for matching Orthanc studies with worklists using multiple strategies."""
    
    @staticmethod
    def match_study(study_metadata: Dict) -> Tuple[Optional[Worklist], str, float]:
        """
        Main matching orchestrator - tries multiple strategies.
        
        Args:
            study_metadata: Dictionary with DICOM tags from Orthanc
            
        Returns:
            Tuple of (matched_worklist, strategy_used, confidence_score)
        """
        # Strategy 1: Match by Patient ID + Study Date + Modality (Highest Priority per User Request)
        if study_metadata.get('patient_id') and study_metadata.get('study_date'):
            worklist, confidence = StudyMatchingService.match_by_patient_date_modality(
                study_metadata['patient_id'],
                study_metadata['study_date'],
                study_metadata.get('modality')
            )
            if worklist:
                return worklist, 'PATIENT_DATE_MODALITY', confidence

        # Strategy 2: Match by Accession Number (Secondary)
        if study_metadata.get('accession_number'):
            worklist, confidence = StudyMatchingService.match_by_accession(
                study_metadata['accession_number']
            )
            if worklist:
                return worklist, 'ACCESSION_NUMBER', confidence
        
        # No match found
        return None, 'NONE', 0.0
    
    @staticmethod
    def match_by_accession(accession_number: str) -> Tuple[Optional[Worklist], float]:
        """
        Match by accession number (exact match).
        
        Args:
            accession_number: Accession number from DICOM
            
        Returns:
            Tuple of (worklist, confidence_score)
        """
        worklist = Worklist.query.filter_by(accession_number=accession_number).first()
        
        if worklist:
            return worklist, 1.0  # Perfect match
        
        return None, 0.0
    
    @staticmethod
    def match_by_patient_date_modality(
        patient_id: str,
        study_date_str: str,
        modality: Optional[str] = None
    ) -> Tuple[Optional[Worklist], float]:
        """
        Match by patient ID + study date + modality.
        
        Args:
            patient_id: Patient ID (No. Rekam Medis) from DICOM
            study_date_str: Study date in YYYYMMDD format
            modality: Modality type (CT, MR, CR, etc.)
            
        Returns:
            Tuple of (worklist, confidence_score)
        """
        # Parse study date
        try:
            if len(study_date_str) == 8:  # YYYYMMDD
                study_date = datetime.strptime(study_date_str, '%Y%m%d').date()
            else:
                return None, 0.0
        except ValueError:
            return None, 0.0
        
        # Build query: patient_id + scheduled_date
        from app.models import Patient
        
        query = db.session.query(Worklist).join(Worklist.patient).filter(
            db.func.lower(Patient.patient_id) == patient_id.lower(),
            Worklist.scheduled_date == study_date,
            Worklist.sync_status != 'SYNCED'
        )
        
        # Add modality filter if provided
        if modality:
            from app.models import Study
            query = query.join(Worklist.study).filter(
                db.func.lower(Study.modality) == modality.lower()
            )
            
        worklists = query.all()
        
        if not worklists:
            return None, 0.0
        
        if len(worklists) == 1:
            # Single match - high confidence
            return worklists[0], 0.9 if modality else 0.7
        
        # Multiple matches - return first but lower confidence
        return worklists[0], 0.6 if modality else 0.4
    
    @staticmethod
    def calculate_confidence_score(worklist: Worklist, study_metadata: Dict) -> float:
        """
        Calculate confidence score for a match.
        
        Args:
            worklist: Matched worklist
            study_metadata: Study metadata from Orthanc
            
        Returns:
            Confidence score (0.0 to 1.0)
        """
        score = 0.0
        checks = 0
        
        # Check accession number match
        if study_metadata.get('accession_number') and worklist.accession_number:
            checks += 1
            if study_metadata['accession_number'] == worklist.accession_number:
                score += 1.0
        
        # Check patient ID match
        if study_metadata.get('patient_id') and worklist.patient:
            checks += 1
            if study_metadata['patient_id'].lower() == worklist.patient.patient_id.lower():
                score += 1.0
        
        # Check study date match
        if study_metadata.get('study_date') and worklist.scheduled_date:
            checks += 1
            try:
                study_date = datetime.strptime(study_metadata['study_date'], '%Y%m%d').date()
                if study_date == worklist.scheduled_date:
                    score += 1.0
            except ValueError:
                pass
        
        # Check modality match
        if study_metadata.get('modality') and worklist.study:
            checks += 1
            if study_metadata['modality'].upper() == worklist.study.modality.upper():
                score += 1.0
        
        return score / checks if checks > 0 else 0.0
    
    @staticmethod
    def create_orthanc_study(study_metadata: Dict, orthanc_id: str) -> OrthancStudy:
        """
        Create OrthancStudy record from metadata.
        
        Args:
            study_metadata: Extracted DICOM tags
            orthanc_id: Orthanc internal study ID
            
        Returns:
            Created OrthancStudy instance
        """
        # Parse dates
        study_date = None
        if study_metadata.get('study_date'):
            try:
                study_date = datetime.strptime(study_metadata['study_date'], '%Y%m%d').date()
            except ValueError:
                pass
        
        study_time = None
        if study_metadata.get('study_time'):
            try:
                # DICOM time format: HHMMSS.FFFFFF
                time_str = study_metadata['study_time'].split('.')[0]  # Remove fractional seconds
                if len(time_str) == 6:
                    study_time = datetime.strptime(time_str, '%H%M%S').time()
            except ValueError:
                pass
        
        patient_birth_date = None
        if study_metadata.get('patient_birth_date'):
            try:
                patient_birth_date = datetime.strptime(study_metadata['patient_birth_date'], '%Y%m%d').date()
            except ValueError:
                pass
        
        orthanc_study = OrthancStudy(
            study_instance_uid=study_metadata.get('study_instance_uid', ''),
            orthanc_id=orthanc_id,
            accession_number=study_metadata.get('accession_number'),
            patient_id=study_metadata.get('patient_id'),
            patient_name=study_metadata.get('patient_name'),
            patient_birth_date=patient_birth_date,
            patient_sex=study_metadata.get('patient_sex'),
            study_date=study_date,
            study_time=study_time,
            study_description=study_metadata.get('study_description'),
            modality=study_metadata.get('modality'),
            number_of_series=study_metadata.get('number_of_series', 0),
            number_of_instances=study_metadata.get('number_of_instances', 0),
            referring_physician=study_metadata.get('referring_physician'),
            match_status='UNMATCHED',
            received_at=datetime.utcnow()
        )
        
        db.session.add(orthanc_study)
        db.session.commit()
        
        return orthanc_study
    
    @staticmethod
    def link_study_to_worklist(
        orthanc_study: OrthancStudy,
        worklist: Worklist,
        link_method: str = 'AUTO',
        confidence_score: float = 1.0,
        user_id: Optional[int] = None,
        notes: Optional[str] = None
    ) -> StudyWorklistLink:
        """
        Create link between OrthancStudy and Worklist.
        
        Args:
            orthanc_study: OrthancStudy instance
            worklist: Worklist instance
            link_method: 'AUTO' or 'MANUAL'
            confidence_score: Confidence score (0.0 to 1.0)
            user_id: User ID for manual links
            notes: Optional notes
            
        Returns:
            Created StudyWorklistLink instance
        """
        # Check if link already exists
        existing_link = StudyWorklistLink.query.filter_by(
            orthanc_study_id=orthanc_study.id,
            worklist_id=worklist.id
        ).first()
        
        if existing_link:
            return existing_link
        
        link = StudyWorklistLink(
            orthanc_study_id=orthanc_study.id,
            worklist_id=worklist.id,
            link_method=link_method,
            confidence_score=confidence_score,
            linked_by_user_id=user_id,
            notes=notes
        )
        
        db.session.add(link)
        
        # Update orthanc_study match status
        orthanc_study.match_status = 'MATCHED' if link_method == 'AUTO' else 'MANUAL'
        orthanc_study.match_strategy = link_method
        orthanc_study.match_confidence = confidence_score
        orthanc_study.matched_at = datetime.utcnow()
        
        # Update worklist sync status
        worklist.sync_status = 'SYNCED'
        worklist.synced_at = datetime.utcnow()
        
        # Sync Accession Number to Orthanc (New Feature)
        try:
            StudyMatchingService._sync_accession_to_orthanc(orthanc_study, worklist)
        except Exception as e:
            print(f"Error syncing accession number: {e}")
            # Continue anyway, don't block linking
        
        db.session.commit()
        
        return link

    @staticmethod
    def _sync_accession_to_orthanc(orthanc_study: OrthancStudy, worklist: Worklist) -> None:
        """
        Sync Accession Number from Worklist to Orthanc if different.
        
        Args:
            orthanc_study: OrthancStudy instance
            worklist: Worklist instance
        """
        if not orthanc_study.orthanc_id:
            return

        # Check if update is needed
        if orthanc_study.accession_number != worklist.accession_number:
            print(f"Syncing Accession Number for Study {orthanc_study.id}: {orthanc_study.accession_number} -> {worklist.accession_number}")
            
            from app.services.orthanc_service import OrthancService
            
            success = OrthancService.modify_study(
                orthanc_study.orthanc_id,
                {'AccessionNumber': worklist.accession_number}
            )
            
            if success:
                # Update local record
                orthanc_study.accession_number = worklist.accession_number
                db.session.commit()
                print(f"Successfully synced Accession Number for study {orthanc_study.id}")
            else:
                print(f"Failed to sync Accession Number for study {orthanc_study.id}")

    @staticmethod
    def process_new_study(orthanc_id: str, study_metadata: Dict) -> Dict:
        """
        Process a new study from Orthanc webhook.
        
        Args:
            orthanc_id: Orthanc internal study ID
            study_metadata: Extracted DICOM tags
            
        Returns:
            Dictionary with processing result
        """
        # Check if study already exists
        existing_study = OrthancStudy.query.filter_by(
            study_instance_uid=study_metadata.get('study_instance_uid')
        ).first()
        
        if existing_study:
            return {
                'status': 'exists',
                'orthanc_study_id': existing_study.id,
                'match_status': existing_study.match_status
            }
        
        # Create OrthancStudy record
        orthanc_study = StudyMatchingService.create_orthanc_study(study_metadata, orthanc_id)
        
        # Try to match with worklist
        worklist, strategy, confidence = StudyMatchingService.match_study(study_metadata)
        
        if worklist:
            # Create link
            link = StudyMatchingService.link_study_to_worklist(
                orthanc_study,
                worklist,
                link_method='AUTO',
                confidence_score=confidence
            )
            
            return {
                'status': 'matched',
                'orthanc_study_id': orthanc_study.id,
                'worklist_id': worklist.id,
                'strategy': strategy,
                'confidence': confidence,
                'link_id': link.id
            }
        else:
            return {
                'status': 'unmatched',
                'orthanc_study_id': orthanc_study.id,
                'match_status': 'UNMATCHED'
            }
    
    @staticmethod
    def manual_link(study_id: int, worklist_id: int, user_id: int, notes: Optional[str] = None) -> Optional[StudyWorklistLink]:
        """
        Manually link a study to a worklist.
        
        Args:
            study_id: OrthancStudy ID
            worklist_id: Worklist ID
            user_id: User ID performing the link
            notes: Optional notes
            
        Returns:
            Created link or None if error
        """
        orthanc_study = OrthancStudy.query.get(study_id)
        worklist = Worklist.query.get(worklist_id)
        
        if not orthanc_study or not worklist:
            return None
        
        # Calculate confidence based on metadata match
        study_metadata = {
            'accession_number': orthanc_study.accession_number,
            'patient_id': orthanc_study.patient_id,
            'study_date': orthanc_study.study_date.strftime('%Y%m%d') if orthanc_study.study_date else None,
            'modality': orthanc_study.modality
        }
        
        confidence = StudyMatchingService.calculate_confidence_score(worklist, study_metadata)
        
        return StudyMatchingService.link_study_to_worklist(
            orthanc_study,
            worklist,
            link_method='MANUAL',
            confidence_score=confidence,
            user_id=user_id,
            notes=notes
        )
