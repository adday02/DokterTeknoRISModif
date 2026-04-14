
from app import create_app, db
from app.models import OrthancStudy
import datetime

app = create_app()

with app.app_context():
    uid = '1.2.826.0.1.3680043.8.498.88925965094617386177866089527955840282'
    
    # Check if exists
    existing = OrthancStudy.query.filter_by(study_instance_uid=uid).first()
    if existing:
        print("Study already exists in DB")
    else:
        study = OrthancStudy(
            study_instance_uid=uid,
            patient_id='TEST001',
            patient_name='Test^Patient',
            study_date=datetime.date.today(),
            modality='CT',
            study_description='MONAI POC TEST',
            match_status='UNMATCHED'
        )
        db.session.add(study)
        db.session.commit()
        print("DB Inserted successfully")
