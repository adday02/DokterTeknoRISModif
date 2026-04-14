
from app import create_app, db
from app.models import OrthancStudy
from datetime import datetime

app = create_app()

with app.app_context():
    print("Checking for existing studies...")
    study = OrthancStudy.query.first()
    
    if not study:
        print("No studies found. Creating dummy study...")
        study = OrthancStudy(
            study_instance_uid='1.2.840.113619.2.55.3.4271045733.996.1449464144.595',
            patient_id='123456',
            patient_name='TEST PATIENT AI',
            patient_birth_date=datetime(1980, 1, 1).date(),
            patient_sex='M',
            study_date=datetime.now().date(),
            modality='DX',
            study_description='CHEST PA',
            match_status='UNMATCHED'
        )
        db.session.add(study)
        db.session.commit()
        print(f"Created study: {study.study_instance_uid}")
    else:
        print(f"Found existing study: {study.study_instance_uid}")

    print(f"TEST_UID={study.study_instance_uid}")
