
import sys
import os
import requests
from app import create_app, db
from app.models import Modality, DicomModality

# Add current directory to path
sys.path.append(os.getcwd())

app = create_app()

def compare_configs():
    with app.app_context():
        print("=== 1. Checking Database (Dashboard View) ===")
        # These are what the user sees in the UI
        db_modalities = DicomModality.query.all()
        if not db_modalities:
            print("No modalities found in 'dicom_modalities' table.")
        else:
            for m in db_modalities:
                print(f"DB Record: AET='{m.aet}', Host='{m.host}', Port={m.port}, Name='{m.name}'")

        print("\n=== 2. Checking Orthanc Backend (System View) ===")
        # These are what the system actually uses
        orthanc_url = app.config.get('ORTHANC_URL', 'http://localhost:8042')
        username = app.config.get('ORTHANC_USERNAME', 'orthanc')
        password = app.config.get('ORTHANC_PASSWORD', 'orthanc')
        
        try:
            # ?expand returns the full details so we don't need separate calls
            resp = requests.get(f"{orthanc_url}/modalities?expand", auth=(username, password), timeout=5)
            if resp.status_code == 200:
                orthanc_mods = resp.json()
                for name, config in orthanc_mods.items():
                    # Config usually [AET, Host, Port] or Dict
                    print(f"Orthanc Config: Name='{name}', Value={config}")
            else:
                print(f"Error fetching Orthanc config: {resp.status_code}")
        except Exception as e:
            print(f"Exception contacting Orthanc: {e}")

if __name__ == "__main__":
    compare_configs()
