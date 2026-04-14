
import sys
import os
from datetime import date, timedelta

# Add current directory to path
sys.path.append(os.getcwd())

from app import create_app, db
from app.models import OrthancStudy

app = create_app()

def test_filter():
    with app.app_context():
        # specialized test to check if the route accepts parameters without crashing
        with app.test_client() as client:
            # Case 1: No params
            print("Testing no params...")
            resp = client.get('/api/v1/studies/unmatched')
            if resp.status_code == 200:
                print("SUCCESS: No params returned 200")
            else:
                print(f"FAILED: No params returned {resp.status_code}")
                
            # Case 2: With params
            print("Testing with date params...")
            today = date.today().isoformat()
            resp = client.get(f'/api/v1/studies/unmatched?start_date={today}&end_date={today}')
            if resp.status_code == 200:
                print("SUCCESS: Date params returned 200")
            else:
                print(f"FAILED: Date params returned {resp.status_code}")
                print(resp.json)

if __name__ == "__main__":
    test_filter()
