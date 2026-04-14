
import sys
import os
import requests
from app import create_app

# Add current directory to path
sys.path.append(os.getcwd())

app = create_app()

def get_local_info():
    with app.app_context():
        orthanc_url = app.config.get('ORTHANC_URL', 'http://localhost:8042')
        username = app.config.get('ORTHANC_USERNAME', 'orthanc')
        password = app.config.get('ORTHANC_PASSWORD', 'orthanc')
        
        try:
            resp = requests.get(f"{orthanc_url}/system", auth=(username, password))
            info = resp.json()
            
            print(f"=== Local Orthanc Info ===")
            print(f"AETitle: {info.get('DicomAet')}")
            print(f"Version: {info.get('Version')}")
            print(f"Name:    {info.get('Name')}")
            print(f"==========================")
            
        except Exception as e:
            print(f"Error: {e}")

if __name__ == "__main__":
    get_local_info()
