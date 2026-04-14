
import sys
import os
import time
import requests
from app import create_app
from app.services.orthanc_service import OrthancService

# Add current directory to path
sys.path.append(os.getcwd())

app = create_app()

def debug_retrieve():
    with app.app_context():
        # Config
        modality = "ORTHANC" # Remote AET
        # UID found in previous step
        study_uid = "1.2.276.0.26.1.1.1.2.2025.189.41271.1273422" 
        
        print(f"Attempting C-MOVE for Study: {study_uid} from {modality}")
        
        try:
            # Initiate Transfer
            result = OrthancService.retrieve_remote_study(modality, study_uid)
            print(f"Transfer Response: {result}")
            
            if not result:
                print("❌ Failed: No response from Retrieve service")
                return

            # Check if it's a job (Async) or direct result
            job_id = result.get('ID')
            if job_id:
                print(f"✅ Job Initiated: {job_id}. Waiting for completion...")
                
                # Poll Job Status
                orthanc_url = app.config.get('ORTHANC_URL', 'http://localhost:8042')
                username = app.config.get('ORTHANC_USERNAME', 'orthanc')
                password = app.config.get('ORTHANC_PASSWORD', 'orthanc')
                
                for _ in range(10): # Wait up to 10s
                    job_resp = requests.get(f"{orthanc_url}/jobs/{job_id}", auth=(username, password))
                    job_info = job_resp.json()
                    state = job_info.get('State')
                    print(f"Job State: {state}")
                    
                    if state == 'Success':
                        print("✅ Transfer Complete!")
                        return
                    elif state == 'Failure':
                        print(f"❌ Transfer Failed. Details: {job_info}")
                        return
                        
                    time.sleep(1)
            else:
                 # Synch result?
                 print(f"Result: {result}")
                 
        except Exception as e:
            print(f"Exception: {e}")

if __name__ == "__main__":
    debug_retrieve()
