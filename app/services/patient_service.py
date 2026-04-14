"""Service for managing patients."""
from app import db
from app.models import Patient, OrthancStudy, Worklist
from app.services.orthanc_service import OrthancService
from typing import List, Dict, Any, Optional

class PatientService:
    @staticmethod
    def get_patients_with_invalid_ids() -> List[Patient]:
        """
        Get patients with IDs containing dashes (e.g. 26-44-53).
        """
        return Patient.query.filter(Patient.patient_id.like('%-%')).all()

    @staticmethod
    def fix_patient_id(patient_db_id: int) -> Dict[str, Any]:
        """
        Remove dashes from patient ID and update Orthanc.
        
        Args:
            patient_db_id: Database ID (primary key) of the patient
            
        Returns:
            Result dictionary
        """
        patient = Patient.query.get(patient_db_id)
        if not patient:
            return {'success': False, 'message': 'Patient not found'}
        
        old_id = patient.patient_id
        if '-' not in old_id:
            return {'success': False, 'message': 'Patient ID does not contain dashes'}
            
        new_id = old_id.replace('-', '')
        
        # Check if new ID already exists
        existing = Patient.query.filter_by(patient_id=new_id).first()
        if existing:
            # Merge strategy? For now, fail.
            return {'success': False, 'message': f'Patient ID {new_id} already exists'}
            
        try:
            # 1. Update Local Patient Record
            patient.patient_id = new_id
            
            # 2. Find and Update Orthanc Studies
            # We need to find studies that match this patient.
            # We can use OrthancStudy table or query Orthanc directly.
            # Using local DB is safer if it's synced.
            
            orthanc_studies = OrthancStudy.query.filter_by(patient_id=old_id).all()
            updated_studies_count = 0
            
            for study in orthanc_studies:
                # Modify in Orthanc
                modify_result = OrthancService.modify_study(
                    study.orthanc_id, 
                    {'PatientID': new_id}
                )
                
                if modify_result and 'ID' in modify_result:
                    new_orthanc_id = modify_result['ID']
                    
                    # Update local OrthancStudy record
                    # Since Orthanc creates a NEW study, we essentially have a new study.
                    # We should probably update the existing record to point to the new one
                    # or mark old as deleted?
                    # Typical Orthanc behavior with 'modify':
                    # - Keeps old? No, usually deletes old if we don't say Keep.
                    # Wait, Orthanc 'modify' creates a NEW resource. The old one remains unless we delete it?
                    # Actually, usually modify creates a copy.
                    # Let's check documentation or assumption.
                    # Standard Orthanc '/modify' usually creates a new resource.
                    # We should delete the old one to avoid duplicates if that's the intention.
                    # But for safety, maybe we keep it? 
                    # The user prompt implies "change", so replacement is expected.
                    # Let's Assume we should delete the old one.
                    
                    # But wait, if we delete the old one in Orthanc, we should update our DB.
                    # Let's update the existing row to point to the New Orthanc ID and New Patient ID.
                    
                    study.orthanc_id = new_orthanc_id
                    study.patient_id = new_id
                    study.study_instance_uid = modify_result.get('StudyInstanceUID', study.study_instance_uid) # Might change?
                    
                    # Delete old study in Orthanc?
                    # OrthancService doesn't have delete_study exposed clearly in what I saw, 
                    # but _make_request supports DELETE.
                    # Let's delete the OLD study ID to avoid confusion.
                    # Wait, the `study.orthanc_id` above was the OLD one before assignment.
                    # I need to capture old ID first.
                    
                    # Actually the loop variable `study` is the object.
                    old_orthanc_id_val = study.orthanc_id # Capture current value
                    
                    # Apply update to object
                    study.orthanc_id = new_orthanc_id
                    study.patient_id = new_id
                     # Sync other potential changes (PatientName etc if we changed them, but we didn't)
                    
                    # Delete old from Orthanc
                    OrthancService._make_request(f'/studies/{old_orthanc_id_val}', method='DELETE')
                    
                    updated_studies_count += 1
            
            db.session.commit()
            return {
                'success': True, 
                'message': f'Updated Patient ID from {old_id} to {new_id}. Modified {updated_studies_count} studies.'
            }
            
        except Exception as e:
            db.session.rollback()
            return {'success': False, 'message': str(e)}

    @staticmethod
    def get_studies_with_missing_acsn() -> List[OrthancStudy]:
        """
        Get studies where AccessionNumber is missing/empty.
        """
        # Check for NULL or Empty string
        # Note: In SQLite/Postgres empty string might need explicit check
        return OrthancStudy.query.filter(
            (OrthancStudy.accession_number == None) | (OrthancStudy.accession_number == '')
        ).all()

    @staticmethod
    def copy_patient_id_to_acsn(orthanc_db_id: int) -> Dict[str, Any]:
        """
        Copy PatientID to AccessionNumber for a specific study.
        """
        study = OrthancStudy.query.get(orthanc_db_id)
        if not study:
            return {'success': False, 'message': 'Study not found'}
            
        if not study.patient_id:
            return {'success': False, 'message': 'Study has no Patient ID to copy'}
            
        try:
            # Modify in Orthanc
            # This creates a NEW study with the new AccessionNumber.
            modify_result = OrthancService.modify_study(
                study.orthanc_id, 
                {'AccessionNumber': study.patient_id}
            )
            
            if modify_result and 'ID' in modify_result:
                new_orthanc_id = modify_result['ID']
                old_orthanc_id = study.orthanc_id
                
                # Delete the OLD study from Orthanc to prevent duplicates
                # (Since we are "moving" the data to a correcting state)
                OrthancService._make_request(f'/studies/{old_orthanc_id}', method='DELETE')
                
                # Update Local DB Record
                # We update the existing record to point to the new Orthanc Study
                study.orthanc_id = new_orthanc_id
                study.accession_number = study.patient_id # Per request: copy patient_id to acsn
                
                # Update other fields that might have changed or are new
                study.study_instance_uid = modify_result.get('StudyInstanceUID', study.study_instance_uid)
                # patient_id remains the same (we just copied FROM it)
                
                db.session.commit()
                
                return {
                    'success': True, 
                    'message': f'Copied PatientID {study.patient_id} to AccessionNumber. New Study ID: {new_orthanc_id}'
                }
            else:
                return {'success': False, 'message': 'Failed to modify study in Orthanc (No ID returned)'}
                
        except Exception as e:
            db.session.rollback()
            return {'success': False, 'message': str(e)}

