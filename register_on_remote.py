
import requests
import json
import sys

# Remote Orthanc (Old)
REMOTE_URL = "http://100.82.224.3:8043"
# No auth based on config provided (AuthenticationEnabled: false)

# Local Details to Register
MODALITY_NAME = "DOKTERTEKNORIS"
LOCAL_AET = "ORTHANC"
LOCAL_IP = "100.117.85.114"
LOCAL_PORT = 4242

def register_on_remote():
    print(f"Connecting to Remote Orthanc at {REMOTE_URL}...")
    
    # payload matches Orthanc API format
    payload = {
        "AET": LOCAL_AET,
        "Host": LOCAL_IP,
        "Port": LOCAL_PORT
    }
    
    url = f"{REMOTE_URL}/modalities/{MODALITY_NAME}"
    
    try:
        print(f"Registering {MODALITY_NAME} -> {LOCAL_AET}@{LOCAL_IP}:{LOCAL_PORT}")
        resp = requests.put(url, json=payload, timeout=10)
        
        if resp.status_code == 200:
            print("✅ SUCCESS: Modality registered on Remote Orthanc.")
        else:
            print(f"❌ FAILED: {resp.status_code} - {resp.text}")
            
    except Exception as e:
        print(f"❌ Exception: {e}")

if __name__ == "__main__":
    register_on_remote()
