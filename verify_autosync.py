
import sys
import os
from datetime import date

# Add current directory to path
sys.path.append(os.getcwd())

from app import create_app, db
from app.models import OrthancStudy, Worklist

app = create_app()

def verify_fix():
    with app.app_context():
        print("Checking OrthancStudy query compatibility...")
        try:
             # Just check if the query compiles/runs without error
            unmatched_studies = OrthancStudy.query.filter(
                (OrthancStudy.match_status == 'UNMATCHED') | (OrthancStudy.match_status.is_(None))
            ).limit(1).all()
            print("SUCCESS: OrthancStudy query works.")
        except Exception as e:
            print(f"FAILED: query error: {e}")

if __name__ == "__main__":
    verify_fix()
