import sys
import os

# Force localhost DB
os.environ['DATABASE_URL'] = 'postgresql://postgres:password_db_dummy@localhost:5432/dokterteknoris'

from app import create_app, db
from app.models import OrthancStudy
from app.services.orthanc_service import OrthancService
from app.services.study_matching_service import StudyMatchingService

app = create_app()

with app.app_context():
    pid = '057309'
    date_str = '20250701'
    date_db = '2025-07-01'

    print(f"--- Checking for Patient {pid} on {date_str} ---")

    # 1. Local DB
    found_db = False
    try:
        studies = OrthancStudy.query.filter_by(patient_id=pid).all()
        for s in studies:
            if s.study_date and str(s.study_date) == date_db:
                 print(f"FOUND in DB! ID: {s.id}, Accession: {s.accession_number}, Match: {s.match_status}")
                 found_db = True
        
        if not found_db:
            print("NOT FOUND in Local Database.")
    except Exception as e:
        print(f"DB Error: {e}")

    # 2. Orthanc API
    try:
        results = OrthancService.search_studies(patient_id=pid, study_date=date_str)
        if results:
            print(f"FOUND in Orthanc: {len(results)} studies")
            # We won't sync here, just check.
        else:
             print("NOT FOUND in Orthanc.")
    except Exception as e:
        print(f"Error querying Orthanc: {e}")
