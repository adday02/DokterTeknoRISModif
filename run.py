"""Application entry point."""
import os
from app import create_app, db
from app.models import Patient, Study, Worklist, User, Modality

# Get environment from FLASK_ENV or default to development
env = os.environ.get('FLASK_ENV', 'development')
app = create_app(env)


@app.cli.command('init-db')
def init_db():
    """Initialize the database."""
    db.create_all()
    print('Database initialized.')


@app.cli.command('create-admin')
def create_admin():
    """Create default admin user."""
    if User.query.filter_by(username='admin').first():
        print('Admin user already exists.')
        return
    
    admin = User(
        username='admin',
        email='admin@dokterteknoris.local',
        full_name='Administrator',
        role='admin'
    )
    admin.set_password('admin123')
    db.session.add(admin)
    db.session.commit()
    print('Admin user created: admin / admin123')


@app.cli.command('seed-db')
def seed_db():
    """Seed the database with sample data."""
    # Create admin if not exists
    if not User.query.filter_by(username='admin').first():
        admin = User(
            username='admin',
            email='admin@dokterteknoris.local',
            full_name='Administrator',
            role='admin'
        )
        admin.set_password('admin123')
        db.session.add(admin)
        print('Admin user created.')
    
    # Sample studies/modalities
    studies = [
        Study(study_code='CT-HEAD-001', description='CT Scan Kepala', modality='CT', body_part='HEAD', duration_minutes=20),
        Study(study_code='CT-CHEST-001', description='CT Scan Thorax', modality='CT', body_part='CHEST', duration_minutes=25),
        Study(study_code='CT-ABD-001', description='CT Scan Abdomen', modality='CT', body_part='ABDOMEN', duration_minutes=30),
        Study(study_code='MR-HEAD-001', description='MRI Kepala', modality='MR', body_part='HEAD', duration_minutes=45),
        Study(study_code='MR-SPINE-001', description='MRI Spine', modality='MR', body_part='SPINE', duration_minutes=40),
        Study(study_code='CR-CHEST-001', description='Rontgen Dada', modality='CR', body_part='CHEST', duration_minutes=10),
        Study(study_code='US-ABD-001', description='USG Abdomen', modality='US', body_part='ABDOMEN', duration_minutes=20),
    ]
    
    for study in studies:
        existing = Study.query.filter_by(study_code=study.study_code).first()
        if not existing:
            db.session.add(study)
    
    db.session.commit()
    print('Database seeded with sample data.')


@app.cli.command('import-modalities')
def import_modalities():
    """Import DICOM modalities from orthanc.json to database."""
    from app.services.dicom_modality_service import DicomModalityService
    
    with app.app_context():
        count = DicomModalityService.load_from_json()
        print(f'Imported {count} DICOM modalities from orthanc.json')


@app.cli.command('sync-orthanc')
def sync_orthanc_data():
    """Bulk sync all existing studies from Orthanc to local DB."""
    from app.services.orthanc_service import OrthancService
    from app.services.study_matching_service import StudyMatchingService
    
    print("Starting bulk sync from Orthanc...")
    
    # 1. Get all study IDs
    orthanc_ids = OrthancService._make_request('/studies')
    if not orthanc_ids:
        print("No studies found in Orthanc or connection failed.")
        return
        
    print(f"Found {len(orthanc_ids)} studies in Orthanc. Processing...")
    
    synced_count = 0
    skipped_count = 0
    
    for idx, oid in enumerate(orthanc_ids):
        try:
            # 2. Get details
            study_details = OrthancService.get_study_details(oid)
            study_metadata = OrthancService.extract_dicom_tags(study_details)
            
            # 3. Process
            result = StudyMatchingService.process_new_study(oid, study_metadata)
            
            if result['status'] == 'exists':
                skipped_count += 1
                status_char = '.'
            else:
                synced_count += 1
                status_char = '+'
                
            print(f"{status_char}", end='', flush=True)
            
            if (idx + 1) % 50 == 0:
                print(f" ({idx + 1}/{len(orthanc_ids)})")
                
        except Exception as e:
            print(f"x (Error on {oid}: {e})")

            
            if result['status'] == 'exists':
                skipped_count += 1
                status_char = '.'
            else:
                synced_count += 1
                status_char = '+'
                
            print(f"{status_char}", end='', flush=True)
            
            if (idx + 1) % 50 == 0:
                print(f" ({idx + 1}/{len(orthanc_ids)})")
                
        except Exception as e:
            print(f"x (Error on {oid}: {e})")
            
    print(f"\n\nSync Complete!")
    print(f"Synced: {synced_count}")
    print(f"Skipped (Already Exists): {skipped_count}")



if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5001, debug=True)
