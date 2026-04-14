
import sys
import os
import requests
import json
from app import create_app

# Add current directory to path
sys.path.append(os.getcwd())

app = create_app()

def debug_query():
    with app.app_context():
        # Config
        orthanc_url = app.config.get('ORTHANC_URL', 'http://localhost:8042')
        username = app.config.get('ORTHANC_USERNAME', 'orthanc')
        password = app.config.get('ORTHANC_PASSWORD', 'orthanc')
        
        target_modality = "ORTHANC"
        
        # Payload for C-FIND
        # Search by StudyInstanceUID (GITA)
        query = {
            "Level": "Study",
            "Query": {
                "StudyInstanceUID": "1.2.276.0.26.1.1.1.2.2025.189.41271.1273422"
            },
            "Normalize": True
        }
        
        print(f"Sending C-FIND to {target_modality}...")
        print(f"Payload: {json.dumps(query, indent=2)}")
        
        query_url = f"{orthanc_url}/modalities/{target_modality}/query"
        
        try:
            # 1. Initiate Query
            resp = requests.post(query_url, json=query, auth=(username, password))
            if resp.status_code != 200:
                print(f"❌ Failed to initiate query: {resp.status_code} - {resp.text}")
                return
            
            query_data = resp.json()
            query_id = query_data.get('ID')
            print(f"✅ Query Initiated. ID: {query_id}")
            
            if not query_id:
                print("No Query ID returned.")
                return

            # 2. Get Answers
            answers_url = f"{orthanc_url}/queries/{query_id}/answers"
            answers_resp = requests.get(answers_url, auth=(username, password))
            answers = answers_resp.json()
            
            print(f"Found {len(answers)} matches.")
            
            # 3. Print Details
            for idx in answers:
                content_url = f"{orthanc_url}/queries/{query_id}/answers/{idx}/content?simplify"
                content = requests.get(content_url, auth=(username, password)).json()
                
                print(f"--- Result {idx} ---")
                print(f"PatientName: {content.get('PatientName')}")
                print(f"PatientID: {content.get('PatientID')}")
                print(f"StudyDate: {content.get('StudyDate')}")
                print(f"Accession: {content.get('AccessionNumber')}")
                print(json.dumps(content, indent=2))
                
            # 4. Cleanup
            requests.delete(f"{orthanc_url}/queries/{query_id}", auth=(username, password))
            
        except Exception as e:
            print(f"Exception: {e}")

if __name__ == "__main__":
    debug_query()
