import sys
import os
from datetime import datetime
import uuid

# Add project root to path
sys.path.append('/home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS')

# Override DB URL for local testing BEFORE importing app
os.environ['DATABASE_URL'] = 'postgresql://postgres:password_db_dummy@localhost:5432/dokterteknoris'

from app import create_app, db
from app.models import Patient
from app.services.patient_service import PatientService

app = create_app('default')
app.config['SQLALCHEMY_DATABASE_URI'] = 'postgresql://postgres:password_db_dummy@localhost:5432/dokterteknoris'

def test_batch_patient_fix():
    print(f"Using DB URI: {app.config['SQLALCHEMY_DATABASE_URI']}")
    
    with app.app_context():
        # Setup multiple test patients
        patient_data = [
            ("BATCH-FIX-01", "Batch Patient 1"),
            ("BATCH-FIX-02", "Batch Patient 2"),
            ("BATCH-FIX-03", "Batch Patient 3")
        ]
        
        # Clean previous
        for pid, _ in patient_data:
            Patient.query.filter((Patient.patient_id == pid) | (Patient.patient_id == pid.replace('-', ''))).delete()
        db.session.commit()
        
        created_ids = []
        for pid, name in patient_data:
            p = Patient(patient_id=pid, patient_name=name, birth_date=datetime.now().date(), sex='M')
            db.session.add(p)
            db.session.flush()
            created_ids.append(p.id)
            
        db.session.commit()
        print(f"Created {len(created_ids)} test patients with dashes in ID.")
        
        # Verify they appear in get_patients_with_invalid_ids
        invalid = PatientService.get_patients_with_invalid_ids()
        invalid_ids = [p.id for p in invalid]
        
        count = 0
        for cid in created_ids:
            if cid in invalid_ids:
                count += 1
                
        if count == len(patient_data):
            print(f"SUCCESS: All {count} test patients found in invalid list.")
        else:
            print(f"ERROR: Only found {count} of {len(patient_data)} test patients.")
            return

        # Simulate Batch Execution
        print("Simulating batch fix loop...")
        success_count = 0
        fail_count = 0
        
        for cid in created_ids:
            # This should succeed on DB level even if Orthanc fails (mock/unavailable)
            # PatientService.fix_patient_id handles database update first?
            # Let's check logic: It finds Orthanc studies. If no studies, it just updates patient.
            # So this test should fully SUCCEED locally for the DB part.
            
            result = PatientService.fix_patient_id(cid)
            print(f"Result for ID {cid}: {result}")
            if result['success']:
                success_count += 1
            else:
                fail_count += 1
        
        print(f"Batch processed: {success_count} success, {fail_count} failed.")
        
        # Verify DB updates
        for pid, _ in patient_data:
            expected_new_id = pid.replace('-', '')
            p = Patient.query.filter_by(patient_id=expected_new_id).first()
            if p:
                print(f"Verified: {pid} -> {p.patient_id}")
            else:
                print(f"ERROR: Could not find patient with new ID {expected_new_id}")
        
        # Cleanup
        for pid, _ in patient_data:
             Patient.query.filter((Patient.patient_id == pid) | (Patient.patient_id == pid.replace('-', ''))).delete()
        db.session.commit()

if __name__ == "__main__":
    try:
        test_batch_patient_fix()
    except Exception as e:
        print(f"Test failed with exception: {e}")
