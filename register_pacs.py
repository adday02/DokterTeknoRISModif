
import sys
import os
import requests
from app import create_app, db
from app.models import DicomModality

# Add current directory to path
sys.path.append(os.getcwd())

app = create_app()

def sync_pacs_config():
    with app.app_context():
        # Get config from DB
        # User said: AE Title=ORTHANC, Host=100.82.224.3, Port=4343
        # In our DB it is recorded as such.
        
        orthanc_url = app.config.get('ORTHANC_URL', 'http://localhost:8042')
        username = app.config.get('ORTHANC_USERNAME', 'orthanc')
        password = app.config.get('ORTHANC_PASSWORD', 'orthanc')
        
        target_aet = "ORTHANC" # This acts as the ID key in Orthanc
        target_host = "100.82.224.3"
        target_port = 4343
        
        print(f"Registering Modality: {target_aet} -> {target_host}:{target_port}")
        
        payload = {
            "AET": target_aet,
            "Host": target_host,
            "Port": target_port
        }
        
        try:
            # PUT /modalities/{id}
            url = f"{orthanc_url}/modalities/{target_aet}"
            resp = requests.put(url, json=payload, auth=(username, password))
            
            if resp.status_code == 200:
                print("✅ SUCCESS: Modality registered.")
            else:
                print(f"❌ FAILED: {resp.status_code} - {resp.text}")
                
            # Test Ping
            print("Testing Connection...")
            ping = requests.post(f"{orthanc_url}/modalities/{target_aet}/echo", auth=(username, password))
            if ping.status_code == 200:
                print("✅ PING SUCCESS")
            else:
                print(f"❌ PING FAILED: {ping.status_code} - {ping.text}")
                
        except Exception as e:
            print(f"Exception: {e}")

if __name__ == "__main__":
    sync_pacs_config()
