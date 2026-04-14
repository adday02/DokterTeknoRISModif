
import sys
import os
import requests
import json

# Add current directory to path
sys.path.append(os.getcwd())

from app import create_app

app = create_app()

def check_modality():
    with app.app_context():
        # Get config
        orthanc_url = app.config.get('ORTHANC_URL', 'http://localhost:8042')
        username = app.config.get('ORTHANC_USERNAME', 'orthanc')
        password = app.config.get('ORTHANC_PASSWORD', 'orthanc')
        
        print(f"Checking Modalities via Orthanc API at {orthanc_url}...")
        
        # 1. Get all modalities
        try:
            resp = requests.get(
                f"{orthanc_url}/modalities", 
                auth=(username, password),
                timeout=5
            )
            modalities = resp.json()
            print(f"Registered Modalities: {modalities}")
            
            if 'SATUSEHAT' not in modalities:
                print("❌ ERROR: 'SATUSEHAT' modality is NOT registered in Orthanc.")
            else:
                print("✅ 'SATUSEHAT' is registered.")
                # Get details
                detail_resp = requests.get(
                    f"{orthanc_url}/modalities/SATUSEHAT",
                     auth=(username, password),
                     timeout=5
                )
                print(f"   Config: {detail_resp.json()}")
                
                # 2. Try C-ECHO (Ping)
                print("\nAttempting C-ECHO (Ping) to SATUSEHAT...")
                echo_url = f"{orthanc_url}/modalities/SATUSEHAT/echo"
                try:
                    echo_resp = requests.post(echo_url, auth=(username, password), timeout=10)
                    if echo_resp.status_code == 200:
                         print("✅ C-ECHO SUCCESS! Connection is valid.")
                    else:
                         print(f"❌ C-ECHO FAILED with code {echo_resp.status_code}")
                         print(f"Error details: {echo_resp.text}")
                except Exception as e:
                     print(f"❌ C-ECHO EXCEPTION: {e}")

        except Exception as e:
            print(f"Exception checking modalities: {e}")

if __name__ == "__main__":
    check_modality()
