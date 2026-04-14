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

def test_batch_acsn_fix():
    print(f"Using DB URI: {app.config['SQLALCHEMY_DATABASE_URI']}")
    
    with app.app_context():
        # Setup multiple test studies
        patient_ids = ["BATCH-01", "BATCH-02", "BATCH-03"]
        created_studies = []
        
        # Clean previous
        for pid in patient_ids:
            Patient.query.filter_by(patient_id=pid).delete()
            OrthancStudy.query.filter_by(patient_id=pid).delete()
        db.session.commit()
        
        for pid in patient_ids:
            p = Patient(patient_id=pid, patient_name=f'Test {pid}', birth_date=datetime.now().date(), sex='M')
            db.session.add(p)
            db.session.flush()
            
            s = OrthancStudy(
                study_instance_uid=str(uuid.uuid4()),
                orthanc_id=str(uuid.uuid4()),
                accession_number=None, # Missing
                patient_id=pid,
                patient_name=f'Test {pid}',
                study_date=datetime.now().date()
            )
            db.session.add(s)
            created_studies.append(s)
            
        db.session.commit()
        print(f"Created {len(created_studies)} test studies with missing ACSN.")
        
        # Verify they appear in get_studies
        missing = PatientService.get_studies_with_missing_acsn()
        missing_ids = [s.id for s in missing]
        
        count = 0
        for s in created_studies:
            if s.id in missing_ids:
                count += 1
                
        if count == len(patient_ids):
            print(f"SUCCESS: All {count} test studies found in missing list.")
        else:
            print(f"ERROR: Only found {count} of {len(patient_ids)} test studies.")
            return

        # Simulate Batch Execution
        # We simulate the loop that the route does
        print("Simulating batch fix loop...")
        success_count = 0
        fail_count = 0
        
        for s in created_studies:
            # We expect failure because of fake Orthanc ID, but we check if the service handles it gracefully
            result = PatientService.copy_patient_id_to_acsn(s.id)
            print(f"Result for {s.patient_id}: {result['message']}")
            if result['success']:
                success_count += 1
            else:
                fail_count += 1
        
        print(f"Batch processed: {success_count} success, {fail_count} failed (Expected failure due to mock Orthanc).")
        
        # Cleanup
        for pid in patient_ids:
            Patient.query.filter_by(patient_id=pid).delete()
            OrthancStudy.query.filter_by(patient_id=pid).delete()
        db.session.commit()

if __name__ == "__main__":
    try:
        test_batch_acsn_fix()
    except Exception as e:
        print(f"Test failed with exception: {e}")
