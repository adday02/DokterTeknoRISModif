from app import create_app, db
from app.models import Worklist

app = create_app()

with app.app_context():
    acc = 'PR202312120001'
    wl = Worklist.query.filter_by(accession_number=acc).first()
    if wl:
        print(f"FOUND: Accession {acc}")
        print(f"Date: {wl.scheduled_date}")
        print(f"Patient: {wl.patient.patient_name}")
    else:
        print(f"NOT FOUND: Accession {acc}")
