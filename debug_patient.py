
import sys
import os

# Add current directory to path
sys.path.append(os.getcwd())

from app import create_app, db
from app.models import OrthancStudy, Worklist

app = create_app()

def debug_patient(pid):
    with app.app_context():
        print(f"--- Debugging Patient ID: {pid} ---")
        
        # 1. Check OrthancStudy table
        studies = OrthancStudy.query.filter_by(patient_id=pid).all()
        if not studies:
            print(f"NO record found in 'orthanc_studies' table for patient_id {pid}.")
            print("This implies the webhook/sync from Orthanc hasn't run or failed for this study.")
        else:
            print(f"Found {len(studies)} record(s) in 'orthanc_studies':")
            for s in studies:
                print(f"  - ID: {s.id}")
                print(f"  - UID: {s.study_instance_uid}")
                print(f"  - Accession: {s.accession_number}")
                print(f"  - Match Status: {s.match_status}")
                print(f"  - Received At: {s.received_at}")
                
                # Check if it is linked
                if s.worklist_links.count() > 0:
                     print(f"  - Linked to Worklist IDs: {[link.worklist_id for link in s.worklist_links]}")

        # 2. Check Worklist table (just in case)
        worklists = Worklist.query.filter(Worklist.patient.has(patient_id=pid)).all()
        if worklists:
            print(f"\nFound {len(worklists)} Worklist entries for this patient:")
            for w in worklists:
                print(f"  - Worklist ID: {w.id}, Accession: {w.accession_number}, Status: {w.status}")
        else:
            print(f"\nNo Worklist entries found for patient_id {pid}.")

if __name__ == "__main__":
    debug_patient("007293")
