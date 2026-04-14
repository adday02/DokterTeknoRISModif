import sys
import os

# Add project root to path
sys.path.append('/home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS')

# Override DB URL for local testing BEFORE importing app
os.environ['DATABASE_URL'] = 'postgresql://postgres:password_db_dummy@localhost:5432/dokterteknoris'

from app import create_app, db
from app.models import Patient
from app.services.patient_service import PatientService
from datetime import datetime

app = create_app('default')

def test_patient_fix():
    print(f"Using DB URI: {app.config['SQLALCHEMY_DATABASE_URI']}")
    
    with app.app_context():
        # Clean up previous test data
        existing = Patient.query.filter((Patient.patient_id == 'TEST-12-34') | (Patient.patient_id == 'TEST1234')).all()
        for p in existing:
            db.session.delete(p)
        db.session.commit()
        
        # Create test patient with dashes
        p = Patient(
            patient_id='TEST-12-34', 
            patient_name='Test Patient Logic', 
            birth_date=datetime.now().date(),
            sex='M'
        )
        db.session.add(p)
        db.session.commit()
        
        print(f"Created patient {p.patient_id} with ID {p.id}")
        
        # Verify it exists
        p_check = Patient.query.get(p.id)
        assert p_check.patient_id == 'TEST-12-34'
        
        # Find patients with invalid IDs
        invalid_list = PatientService.get_patients_with_invalid_ids()
        found = False
        for inv in invalid_list:
            if inv.patient_id == 'TEST-12-34':
                found = True
                break
        
        if not found:
            print("ERROR: PatientService.get_patients_with_invalid_ids() did not find the test patient!")
        else:
            print("SUCCESS: Found test patient in invalid list.")
            
        # Fix the ID
        print("Attempting to fix ID...")
        result = PatientService.fix_patient_id(p.id)
        print(f"Result: {result}")
        
        # Verify
        p_after = Patient.query.get(p.id)
        print(f"Patient ID after fix: {p_after.patient_id}")
        
        if p_after.patient_id == 'TEST1234':
            print("SUCCESS: Patient ID updated successfully locally.")
        else:
            print(f"ERROR: Patient ID is {p_after.patient_id}, expected TEST1234")
            
        # Cleanup
        db.session.delete(p_after)
        db.session.commit()

if __name__ == "__main__":
    try:
        test_patient_fix()
    except Exception as e:
        print(f"Test failed with exception: {e}")
