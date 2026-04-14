
import sys
import os
import requests
import json

# Add current directory to path
sys.path.append(os.getcwd())

from app import create_app

app = create_app()

def check_orthanc(patient_id):
    with app.app_context():
        # Get config
        orthanc_url = app.config.get('ORTHANC_URL', 'http://localhost:8042')
        username = app.config.get('ORTHANC_USERNAME', 'orthanc')
        password = app.config.get('ORTHANC_PASSWORD', 'orthanc')
        
        print(f"Checking Orthanc at {orthanc_url} for PatientID {patient_id}...")
        
        # Search in Orthanc
        query = {
            "Level": "Study",
            "Query": {
                "PatientID": patient_id
            }
        }
        
        try:
            resp = requests.post(
                f"{orthanc_url}/tools/find", 
                json=query, 
                auth=(username, password),
                timeout=10
            )
            
            if resp.status_code != 200:
                print(f"Error querying Orthanc: {resp.status_code}")
                return
                
            study_ids = resp.json()
            print(f"Found {len(study_ids)} studies in Orthanc for this patient.")
            
            for index, sid in enumerate(study_ids):
                print(f"\n--- Study {index+1} ({sid}) ---")
                # Get details
                details_resp = requests.get(
                    f"{orthanc_url}/studies/{sid}",
                    auth=(username, password)
                )
                if details_resp.status_code == 200:
                    details = details_resp.json()
                    tags = details.get('MainDicomTags', {})
                    patient_tags = details.get('PatientMainDicomTags', {})
                    
                    print(f"  Accession: {tags.get('AccessionNumber')}")
                    print(f"  Study Date: {tags.get('StudyDate')}")
                    print(f"  Modality: {details.get('SamplingSeries', {}).get('MainDicomTags', {}).get('Modality')}") # Approximation
                    print(f"  Patient Name: {patient_tags.get('PatientName')}")
                
        except Exception as e:
            print(f"Exception: {e}")

if __name__ == "__main__":
    check_orthanc("007293")
