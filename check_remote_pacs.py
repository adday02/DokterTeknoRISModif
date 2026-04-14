
import sys
import os
import requests
import json

# Add current directory to path
sys.path.append(os.getcwd())

from app import create_app

app = create_app()

def check_remote_pacs():
    with app.app_context():
        # Config
        orthanc_url = app.config.get('ORTHANC_URL', 'http://localhost:8042')
        username = app.config.get('ORTHANC_USERNAME', 'orthanc')
        password = app.config.get('ORTHANC_PASSWORD', 'orthanc')
        
        print(f"Checking configured modalities in Local Orthanc ({orthanc_url})...")
        
        try:
            resp = requests.get(f"{orthanc_url}/modalities", auth=(username, password))
            modalities = resp.json() # List of strings e.g., ["T3USG", "CTSCAN"]
            
            print(f"Registered Modalities: {modalities}")
            
            # Check details for each
            for mod in modalities:
                detail_resp = requests.get(f"{orthanc_url}/modalities/{mod}", auth=(username, password))
                detail = detail_resp.json()
                print(f"- {mod}: Type={type(detail)}")
                print(f"  Raw Config: {detail}")
                
                # Check list format (Old Orthanc) vs Dict format (New Orthanc)
                if isinstance(detail, list):
                     print(f"  Parsed: AET={detail[0]}, Host={detail[1]}, Port={detail[2]}")
                elif isinstance(detail, dict):
                     print(f"  Parsed: AET={detail.get('AET')}, Host={detail.get('Host')}")

                # Try Ping
                try:
                    echo = requests.post(f"{orthanc_url}/modalities/{mod}/echo", auth=(username, password), timeout=5)
                    status = "✅ ONLINE" if echo.status_code == 200 else f"❌ OFFLINE ({echo.status_code})"
                except:
                    status = "❌ ERROR"
                print(f"  Connection Status: {status}")

        except Exception as e:
            print(f"Error: {e}")

if __name__ == "__main__":
    check_remote_pacs()
