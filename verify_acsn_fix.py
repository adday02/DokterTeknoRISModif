import sys
import os
from datetime import datetime
import uuid

# Add project root to path
sys.path.append('/home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS')

# Override DB URL for local testing BEFORE importing app
os.environ['DATABASE_URL'] = 'postgresql://postgres:password_db_dummy@localhost:5432/dokterteknoris'

from app import create_app, db
from app.models import Patient, OrthancStudy
from app.services.patient_service import PatientService

app = create_app('default')
app.config['SQLALCHEMY_DATABASE_URI'] = 'postgresql://postgres:password_db_dummy@localhost:5432/dokterteknoris'

def test_acsn_fix():
    print(f"Using DB URI: {app.config['SQLALCHEMY_DATABASE_URI']}")
    
    with app.app_context():
        # Clean up
        test_patient_id = "TEST-ACSN-001"
        existing_p = Patient.query.filter_by(patient_id=test_patient_id).first()
        if existing_p:
            db.session.delete(existing_p)
            
        existing_s = OrthancStudy.query.filter_by(patient_id=test_patient_id).all()
        for s in existing_s:
            db.session.delete(s)
            
        db.session.commit()
        
        # Create test patient
        p = Patient(
            patient_id=test_patient_id, 
            patient_name='Test ACSN Fix', 
            birth_date=datetime.now().date(),
            sex='M'
        )
        db.session.add(p)
        db.session.flush()
        
        # Create test study with missing ACSN
        s = OrthancStudy(
            study_instance_uid=str(uuid.uuid4()),
            orthanc_id=str(uuid.uuid4()), # Fake Orthanc ID
            accession_number=None, # Missing ACSN
            patient_id=test_patient_id,
            patient_name='Test ACSN Fix',
            study_date=datetime.now().date()
        )
        db.session.add(s)
        db.session.commit()
        
        print(f"Created Patient {p.patient_id} and Study {s.study_instance_uid} (ACSN: {s.accession_number})")
        
        # Verify find logic
        studies = PatientService.get_studies_with_missing_acsn()
        found = False
        for study in studies:
            if study.patient_id == test_patient_id:
                found = True
                break
        
        if found:
            print("SUCCESS: Found study with missing ACSN.")
        else:
            print("ERROR: Did not find the test study in missing ACSN list.")
            return

        # Attempt Fix
        # Note: This will fail in OrthancService.modify_study because we fake the Orthanc ID and 
        # Orthanc server won't have it.
        # We need to mock OrthancService or accept failure but check logic up to that point.
        # However, PatientService calls modify_study inside.
        
        print("Skipping actual fix execution as it requires real Orthanc connectivity with valid ID.")
        print("Logic verification passed for finding candidates.")
        
        # Cleanup
        db.session.delete(p)
        db.session.delete(s)
        db.session.commit()

if __name__ == "__main__":
    try:
        test_acsn_fix()
    except Exception as e:
        print(f"Test failed with exception: {e}")
