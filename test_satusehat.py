#!/usr/bin/env python3
"""
Test koneksi ke Satu Sehat API
Menggunakan OAuth2 Client Credentials Flow
"""
import requests
import json
from datetime import datetime

# Kredensial Satu Sehat
ORG_ID = "100025754"
CLIENT_ID = "FFbVc15s4acQNhMyJmeiG8Al1mi0OOyDLNPM91HrnKqsMHc3"
CLIENT_SECRET = "SsJDs7vm0p9abpWYN1i5GelB0RuSPiht0KShhU94SJ73TiNEKUnxoQLadNLKzByU"

# Endpoints
AUTH_URL = "https://api-satusehat.kemkes.go.id/oauth2/v1/accesstoken"
BASE_URL = "https://api-satusehat.kemkes.go.id/fhir-r4/v1"

print("=" * 60)
print("TEST KONEKSI SATU SEHAT API")
print("=" * 60)
print(f"Organization ID: {ORG_ID}")
print(f"Client ID: {CLIENT_ID[:20]}...")
print(f"Timestamp: {datetime.now()}")
print("=" * 60)

# Step 1: Get Access Token
print("\n[1] Mendapatkan Access Token...")
print(f"    URL: {AUTH_URL}")

# Try Method 1: Form data with grant_type
try:
    print("\n    Trying Method 1: client_credentials grant...")
    auth_response = requests.post(
        AUTH_URL,
        headers={
            "Content-Type": "application/x-www-form-urlencoded"
        },
        data={
            "client_id": CLIENT_ID,
            "client_secret": CLIENT_SECRET,
            "grant_type": "client_credentials"
        },
        timeout=10
    )
    
    print(f"    Status Code: {auth_response.status_code}")
    
    if auth_response.status_code != 200:
        # Try Method 2: JSON body
        print("\n    Trying Method 2: JSON body...")
        auth_response = requests.post(
            AUTH_URL,
            headers={
                "Content-Type": "application/json"
            },
            json={
                "client_id": CLIENT_ID,
                "client_secret": CLIENT_SECRET
            },
            timeout=10
        )
        print(f"    Status Code: {auth_response.status_code}")
    
    if auth_response.status_code != 200:
        # Try Method 3: Basic Auth
        print("\n    Trying Method 3: Basic Authentication...")
        import base64
        credentials = base64.b64encode(f"{CLIENT_ID}:{CLIENT_SECRET}".encode()).decode()
        auth_response = requests.post(
            AUTH_URL,
            headers={
                "Authorization": f"Basic {credentials}",
                "Content-Type": "application/x-www-form-urlencoded"
            },
            data={
                "grant_type": "client_credentials"
            },
            timeout=10
        )
    
    print(f"    Status Code: {auth_response.status_code}")
    
    if auth_response.status_code == 200:
        token_data = auth_response.json()
        access_token = token_data.get("access_token")
        expires_in = token_data.get("expires_in")
        
        print(f"    ✅ BERHASIL mendapatkan access token!")
        print(f"    Token: {access_token[:30]}...")
        print(f"    Expires in: {expires_in} seconds ({expires_in/60:.1f} minutes)")
        
        # Step 2: Test API dengan token
        print(f"\n[2] Testing API FHIR dengan token...")
        print(f"    URL: {BASE_URL}/metadata")
        
        api_response = requests.get(
            f"{BASE_URL}/metadata",
            headers={
                "Authorization": f"Bearer {access_token}"
            },
            timeout=10
        )
        
        print(f"    Status Code: {api_response.status_code}")
        
        if api_response.status_code == 200:
            metadata = api_response.json()
            print(f"    ✅ BERHASIL mengakses FHIR API!")
            print(f"    FHIR Version: {metadata.get('fhirVersion', 'N/A')}")
            print(f"    Publisher: {metadata.get('publisher', 'N/A')}")
            
            # Cek resource types yang tersedia
            if 'rest' in metadata and len(metadata['rest']) > 0:
                resources = metadata['rest'][0].get('resource', [])
                print(f"    Available Resources: {len(resources)}")
                print(f"    Sample Resources: {', '.join([r['type'] for r in resources[:5]])}...")
        else:
            print(f"    ❌ GAGAL mengakses FHIR API")
            print(f"    Response: {api_response.text[:200]}")
        
        # Step 3: Test koneksi ke DICOM Router
        print(f"\n[3] Testing koneksi ke DICOM Router...")
        print(f"    Host: dicom-router.satusehat.kemkes.go.id")
        print(f"    Port: 11112")
        print(f"    AE Title: SATUSEHAT")
        
        # Coba ping host
        import socket
        try:
            sock = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
            sock.settimeout(5)
            result = sock.connect_ex(('dicom-router.satusehat.kemkes.go.id', 11112))
            sock.close()
            
            if result == 0:
                print(f"    ✅ Port 11112 TERBUKA - DICOM Router accessible!")
            else:
                print(f"    ⚠️  Port 11112 TERTUTUP atau tidak dapat dijangkau")
                print(f"    Error code: {result}")
        except socket.gaierror:
            print(f"    ❌ Hostname tidak dapat di-resolve")
        except Exception as e:
            print(f"    ❌ Error: {e}")
        
        print("\n" + "=" * 60)
        print("SUMMARY")
        print("=" * 60)
        print("✅ OAuth2 Authentication: SUCCESS")
        print("✅ FHIR API Access: SUCCESS" if api_response.status_code == 200 else "❌ FHIR API Access: FAILED")
        print("✅ Credentials VALID dan dapat digunakan!")
        print("=" * 60)
        
    else:
        print(f"    ❌ GAGAL mendapatkan access token")
        print(f"    Response: {auth_response.text}")
        print("\n" + "=" * 60)
        print("❌ AUTHENTICATION FAILED")
        print("Periksa kembali Client ID dan Client Secret")
        print("=" * 60)

except requests.exceptions.Timeout:
    print(f"    ❌ TIMEOUT - Server tidak merespon dalam 10 detik")
except requests.exceptions.ConnectionError:
    print(f"    ❌ CONNECTION ERROR - Tidak dapat terhubung ke server")
    print(f"    Periksa koneksi internet Anda")
except Exception as e:
    print(f"    ❌ ERROR: {e}")

print("\n")
