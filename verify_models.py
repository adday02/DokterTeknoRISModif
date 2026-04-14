
from app import create_app
from app.models import Study, OrthancStudy

app = create_app()

def verify_models():
    with app.app_context():
        # Check if Study has patient_id
        if hasattr(Study, 'patient_id'):
            print("Study model has patient_id")
        else:
            print("Study model DOES NOT have patient_id")

        # Check if OrthancStudy has patient_id
        if hasattr(OrthancStudy, 'patient_id'):
            print("OrthancStudy model has patient_id")
        else:
            print("OrthancStudy model DOES NOT have patient_id")

if __name__ == "__main__":
    verify_models()
