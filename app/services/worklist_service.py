"""Worklist Service for generating DICOM worklist files."""
import os
from datetime import datetime
from flask import current_app
from pydicom.dataset import Dataset, FileDataset
from pydicom.uid import generate_uid, ImplicitVRLittleEndian
from pydicom.sequence import Sequence


class WorklistService:
    """Service for managing DICOM Modality Worklist files."""
    
    @staticmethod
    def generate_accession_number():
        """Generate a unique accession number."""
        timestamp = datetime.now().strftime('%Y%m%d%H%M%S')
        return f"ACC{timestamp}"
    
    @staticmethod
    def generate_worklist_file(worklist):
        """
        Generate a DICOM worklist file for Orthanc.
        
        Args:
            worklist: Worklist model instance
            
        Returns:
            str: Path to the generated worklist file
        """
        # Get worklist directory
        worklist_dir = current_app.config.get('WORKLIST_DIR', './worklists')
        
        # Create directory if it doesn't exist, with fallback
        try:
             if not os.path.exists(worklist_dir):
                 os.makedirs(worklist_dir)
        except PermissionError:
             # Fallback to local 'worklists' directory in project root
             base_dir = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
             worklist_dir = os.path.join(base_dir, 'worklists')
             if not os.path.exists(worklist_dir):
                 os.makedirs(worklist_dir)
             print(f"Warning: Using fallback worklist directory: {worklist_dir}")
        
        # Generate filename
        filename = f"{worklist.accession_number}.wl"
        filepath = os.path.join(worklist_dir, filename)
        
        # File meta information
        file_meta = Dataset()
        file_meta.MediaStorageSOPClassUID = '1.2.840.10008.5.1.4.31'  # MWL SOP Class
        file_meta.MediaStorageSOPInstanceUID = generate_uid()
        file_meta.TransferSyntaxUID = ImplicitVRLittleEndian
        file_meta.ImplementationClassUID = '1.2.826.0.1.3680043.8.498.1'  # pydicom
        
        # Create FileDataset with proper preamble
        ds = FileDataset(filepath, {}, file_meta=file_meta, preamble=b'\x00' * 128)
        
        # Patient Information
        patient_name = worklist.patient.patient_name.replace(' ', '^')
        ds.PatientName = patient_name
        ds.PatientID = worklist.patient.patient_id
        
        if worklist.patient.birth_date:
            ds.PatientBirthDate = worklist.patient.birth_date.strftime('%Y%m%d')
        else:
            ds.PatientBirthDate = ''
            
        ds.PatientSex = worklist.patient.sex or ''
        
        # Study Information
        ds.StudyInstanceUID = generate_uid()
        ds.AccessionNumber = worklist.accession_number[:16]  # Max 16 chars
        ds.RequestedProcedureID = (worklist.requested_procedure_id or worklist.study.study_code)[:16]
        ds.RequestedProcedureDescription = worklist.requested_procedure_description or worklist.study.description or ''
        
        # Referring Physician
        referring = worklist.referring_physician or ''
        ds.ReferringPhysicianName = referring.replace(' ', '^').replace('.', '')[:64]
        
        # Scheduled Procedure Step Sequence
        sps = Dataset()
        sps.Modality = worklist.study.modality
        sps.ScheduledStationAETitle = (worklist.scheduled_station_ae_title or 'ANYMODALITY')[:16]
        sps.ScheduledStationName = (worklist.scheduled_station_name or worklist.study.modality)[:16]
        
        if worklist.scheduled_date:
            sps.ScheduledProcedureStepStartDate = worklist.scheduled_date.strftime('%Y%m%d')
        else:
            sps.ScheduledProcedureStepStartDate = datetime.now().strftime('%Y%m%d')
        
        if worklist.scheduled_time:
            sps.ScheduledProcedureStepStartTime = worklist.scheduled_time.strftime('%H%M%S')
        else:
            sps.ScheduledProcedureStepStartTime = ''
            
        sps.ScheduledProcedureStepID = (worklist.scheduled_procedure_step_id or f"SPS{worklist.id}")[:16]
        sps.ScheduledProcedureStepDescription = worklist.scheduled_procedure_step_description or worklist.study.description or ''
        sps.ScheduledPerformingPhysicianName = ''
        
        ds.ScheduledProcedureStepSequence = Sequence([sps])
        
        # Set encoding
        ds.is_little_endian = True
        ds.is_implicit_VR = True
        
        # Save the worklist file
        ds.save_as(filepath)
        
        return filepath
    
    @staticmethod
    def delete_worklist_file(worklist):
        """
        Delete a worklist file.
        
        Args:
            worklist: Worklist model instance or filepath string
        """
        if isinstance(worklist, str):
            filepath = worklist
        else:
            worklist_dir = current_app.config.get('WORKLIST_DIR', './worklists')
            filepath = os.path.join(worklist_dir, f"{worklist.accession_number}.wl")
        
        if os.path.exists(filepath):
            os.remove(filepath)
    
    @staticmethod
    def sync_worklists():
        """
        Synchronize worklist files with database.
        Removes orphaned files and regenerates missing ones.
        """
        from app.models import Worklist
        
        worklist_dir = current_app.config.get('WORKLIST_DIR', './worklists')
        
        if not os.path.exists(worklist_dir):
            os.makedirs(worklist_dir)
            return
        
        # Get all scheduled worklists
        scheduled_worklists = Worklist.query.filter_by(status='SCHEDULED').all()
        expected_files = {f"{w.accession_number}.wl" for w in scheduled_worklists}
        
        # Get existing files
        existing_files = set(f for f in os.listdir(worklist_dir) if f.endswith('.wl'))
        
        # Remove orphaned files
        for filename in existing_files - expected_files:
            filepath = os.path.join(worklist_dir, filename)
            try:
                os.remove(filepath)
            except:
                pass
        
        # Regenerate missing files
        for worklist in scheduled_worklists:
            expected_filename = f"{worklist.accession_number}.wl"
            if expected_filename not in existing_files:
                try:
                    WorklistService.generate_worklist_file(worklist)
                except Exception as e:
                    print(f"Error generating worklist {worklist.id}: {e}")

    @staticmethod
    def generate_worklist_file_direct(
        patient_id,
        patient_name,
        birth_date,
        sex,
        accession_number,
        modality,
        scheduled_date,
        scheduled_time=None,
        scheduled_station_ae_title=None,
        referring_physician=None,
        procedure_description=None
    ):
        """
        Generate a DICOM worklist file directly from parameters (for SIMRS integration).
        
        Args:
            patient_id: No. Rekam Medis (string)
            patient_name: Patient name (string)
            birth_date: Birth date (YYYY-MM-DD string)
            sex: M or F (string)
            accession_number: Accession/Order number (string)
            modality: CT, MR, CR, US, etc. (string)
            scheduled_date: Scheduled date (YYYY-MM-DD string)
            scheduled_time: Scheduled time (HH:MM:SS string, optional)
            scheduled_station_ae_title: AE Title (string, optional)
            referring_physician: Referring physician name (string, optional)
            procedure_description: Procedure description (string, optional)
            
        Returns:
            str: Path to the generated worklist file
        """
        # Get worklist directory
        worklist_dir = current_app.config.get('WORKLIST_DIR', './worklists')
        
        # If path is absolute purely /worklists, it might be a docker config running locally
        # Try to resolve to local project dir first if we catch a permission error later, 
        # or proactively check if we are root.
        
        # Ensure directory exists with permission handling
        try:
            if not os.path.exists(worklist_dir):
                os.makedirs(worklist_dir)
        except PermissionError:
            # Fallback to local 'worklists' directory in project root
            # Get project root (3 levels up from this service file: app/services/worklist_service.py -> app/services -> app -> root)
            base_dir = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
            worklist_dir = os.path.join(base_dir, 'worklists')
            # Try creating again in safe location
            if not os.path.exists(worklist_dir):
                os.makedirs(worklist_dir)
        
        # Generate filename from accession number
        safe_accession = accession_number.replace('/', '_').replace('\\', '_')[:16]
        filename = f"{safe_accession}.wl"
        filepath = os.path.join(worklist_dir, filename)
        
        # File meta information
        file_meta = Dataset()
        file_meta.MediaStorageSOPClassUID = '1.2.840.10008.5.1.4.31'  # MWL SOP Class
        file_meta.MediaStorageSOPInstanceUID = generate_uid()
        file_meta.TransferSyntaxUID = ImplicitVRLittleEndian
        file_meta.ImplementationClassUID = '1.2.826.0.1.3680043.8.498.1'  # pydicom
        
        # Create FileDataset with proper preamble
        ds = FileDataset(filepath, {}, file_meta=file_meta, preamble=b'\x00' * 128)
        
        # Patient Information
        formatted_name = patient_name.upper().replace(' ', '^')
        ds.PatientName = formatted_name
        ds.PatientID = patient_id[:64]  # Max 64 chars
        
        # Birth Date
        if birth_date:
            try:
                parsed_date = datetime.strptime(birth_date, '%Y-%m-%d')
                ds.PatientBirthDate = parsed_date.strftime('%Y%m%d')
            except ValueError:
                ds.PatientBirthDate = ''
        else:
            ds.PatientBirthDate = ''
        
        # Sex
        ds.PatientSex = sex.upper() if sex else ''
        
        # Study Information
        ds.StudyInstanceUID = generate_uid()
        ds.AccessionNumber = accession_number[:16]  # Max 16 chars
        ds.RequestedProcedureID = accession_number[:16]
        ds.RequestedProcedureDescription = (procedure_description or modality)[:64]
        
        # Referring Physician
        if referring_physician:
            formatted_physician = referring_physician.replace(' ', '^').replace('.', '')[:64]
            ds.ReferringPhysicianName = formatted_physician
        else:
            ds.ReferringPhysicianName = ''
        
        # Scheduled Procedure Step Sequence
        sps = Dataset()
        sps.Modality = modality.upper()[:16]
        
        # Station AE Title - use 'ANYMODALITY' if not specified
        if scheduled_station_ae_title and scheduled_station_ae_title.strip():
            sps.ScheduledStationAETitle = scheduled_station_ae_title.upper()[:16]
        else:
            sps.ScheduledStationAETitle = 'ANYMODALITY'
        
        sps.ScheduledStationName = modality.upper()[:16]
        
        # Scheduled Date
        if scheduled_date:
            try:
                parsed_date = datetime.strptime(scheduled_date, '%Y-%m-%d')
                sps.ScheduledProcedureStepStartDate = parsed_date.strftime('%Y%m%d')
            except ValueError:
                sps.ScheduledProcedureStepStartDate = datetime.now().strftime('%Y%m%d')
        else:
            sps.ScheduledProcedureStepStartDate = datetime.now().strftime('%Y%m%d')
        
        # Scheduled Time
        if scheduled_time:
            try:
                # Handle both HH:MM:SS and HH:MM formats
                if len(scheduled_time) == 5:  # HH:MM
                    parsed_time = datetime.strptime(scheduled_time, '%H:%M')
                else:  # HH:MM:SS
                    parsed_time = datetime.strptime(scheduled_time, '%H:%M:%S')
                sps.ScheduledProcedureStepStartTime = parsed_time.strftime('%H%M%S')
            except ValueError:
                sps.ScheduledProcedureStepStartTime = ''
        else:
            sps.ScheduledProcedureStepStartTime = ''
        
        # Scheduled Procedure Step ID
        sps.ScheduledProcedureStepID = f"SPS{accession_number}"[:16]
        sps.ScheduledProcedureStepDescription = (procedure_description or modality)[:64]
        sps.ScheduledPerformingPhysicianName = ''
        
        ds.ScheduledProcedureStepSequence = Sequence([sps])
        
        # Set encoding
        ds.is_little_endian = True
        ds.is_implicit_VR = True
        
        # Save the worklist file
        ds.save_as(filepath)
        
        return filepath

    @staticmethod
    def extract_modality_from_code(procedure_code: str) -> str:
        """
        Extract modality from procedure code (first 2 characters).
        
        Args:
            procedure_code: Procedure/tindakan code from SIMRS
            
        Returns:
            Modality code (CT, MR, CR, US, etc.)
        """
        if not procedure_code or len(procedure_code) < 2:
            return 'CR'  # Default to CR (Computed Radiography)
        
        return procedure_code[:2].upper()

    @staticmethod
    def create_from_simrs(simrs_data: dict):
        """
        Create worklist from SIMRS data.
        
        Args:
            simrs_data: Dictionary with SIMRS radiology request data
                Required fields:
                - no_permintaan: Request number (used as accession number)
                - no_rkm_medis: Patient ID
                - nm_pasien: Patient name
                - tgl_lahir: Birth date (YYYY-MM-DD)
                - jk: Gender (L/P)
                - tgl_permintaan: Request date (YYYY-MM-DD)
                - jam_permintaan: Request time (HH:MM:SS)
                - kd_dokter: Doctor code
                - nm_dokter: Doctor name
                - kd_pj: Payment code
                - png_jawab: Payment type
                Optional fields:
                - kd_jenis_prw: Procedure code (for modality extraction)
                - nm_perawatan: Procedure description
                - informasi_tambahan: Additional info
                - diagnosa_klinis: Clinical diagnosis
                
        Returns:
            Tuple of (worklist, patient, study) or (None, error_message)
        """
        from app import db
        from app.models import Patient, Study, Worklist
        from app.services.barcode_service import BarcodeService
        import json
        
        try:
            # Extract modality from procedure code (2 first characters)
            procedure_code = simrs_data.get('kd_jenis_prw', 'CR001')
            modality = WorklistService.extract_modality_from_code(procedure_code)
            
            # Find or create patient
            patient = Patient.query.filter_by(patient_id=simrs_data['no_rkm_medis']).first()
            
            if not patient:
                # Parse birth date
                birth_date = None
                if simrs_data.get('tgl_lahir'):
                    try:
                        birth_date = datetime.strptime(simrs_data['tgl_lahir'], '%Y-%m-%d').date()
                    except ValueError:
                        pass
                
                # Convert gender: L -> M, P -> F
                sex = 'M' if simrs_data.get('jk', 'L') == 'L' else 'F'
                
                patient = Patient(
                    patient_id=simrs_data['no_rkm_medis'],
                    patient_name=simrs_data['nm_pasien'],
                    birth_date=birth_date,
                    sex=sex
                )
                db.session.add(patient)
                db.session.flush()  # Get patient.id
            
            # Find or create study based on modality
            study_code = f"{modality}-{procedure_code}"
            study = Study.query.filter_by(study_code=study_code).first()
            
            if not study:
                study = Study(
                    study_code=study_code,
                    description=simrs_data.get('nm_perawatan', f'{modality} Examination'),
                    modality=modality,
                    duration_minutes=30
                )
                db.session.add(study)
                db.session.flush()  # Get study.id
            
            # Use no_permintaan as accession number
            accession_number = simrs_data['no_permintaan']
            
            # Check if worklist already exists
            existing_worklist = Worklist.query.filter_by(accession_number=accession_number).first()
            if existing_worklist:
                return None, f"Worklist with accession number {accession_number} already exists"
            
            # Parse scheduled date and time
            scheduled_date = datetime.strptime(simrs_data['tgl_permintaan'], '%Y-%m-%d').date()
            scheduled_time = None
            if simrs_data.get('jam_permintaan'):
                try:
                    scheduled_time = datetime.strptime(simrs_data['jam_permintaan'], '%H:%M:%S').time()
                except ValueError:
                    try:
                        scheduled_time = datetime.strptime(simrs_data['jam_permintaan'], '%H:%M').time()
                    except ValueError:
                        pass
            
            # Create worklist
            worklist = Worklist(
                accession_number=accession_number,
                patient_id=patient.id,
                study_id=study.id,
                scheduled_date=scheduled_date,
                scheduled_time=scheduled_time,
                requested_procedure_id=accession_number,
                requested_procedure_description=simrs_data.get('nm_perawatan', study.description),
                scheduled_procedure_step_id=f"SPS{accession_number}",
                scheduled_procedure_step_description=simrs_data.get('nm_perawatan', study.description),
                referring_physician=simrs_data.get('nm_dokter', ''),
                status='SCHEDULED',
                sync_status='PENDING'
            )
            
            db.session.add(worklist)
            db.session.flush()  # Get worklist.id
            
            # Generate barcode data
            barcode_data = BarcodeService.get_barcode_data(worklist)
            worklist.barcode_data = json.dumps(barcode_data)
            
            # Generate DICOM worklist file
            try:
                worklist_file = WorklistService.generate_worklist_file(worklist)
                worklist.worklist_file = worklist_file
            except Exception as e:
                print(f"Warning: Could not generate worklist file: {e}")
            
            db.session.commit()
            
            return worklist, patient, study
            
        except KeyError as e:
            db.session.rollback()
            return None, f"Missing required field: {e}"
        except Exception as e:
            db.session.rollback()
            return None, f"Error creating worklist: {e}"

    @staticmethod
    def update_sync_status(worklist_id: int, status: str, error: str = None):
        """
        Update worklist sync status.
        
        Args:
            worklist_id: Worklist ID
            status: Sync status (PENDING, SYNCED, FAILED)
            error: Error message if failed
        """
        from app import db
        from app.models import Worklist
        
        worklist = Worklist.query.get(worklist_id)
        if worklist:
            worklist.sync_status = status
            worklist.sync_error = error
            if status == 'SYNCED':
                worklist.synced_at = datetime.utcnow()
            db.session.commit()
