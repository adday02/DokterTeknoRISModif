
import random
import time
import json
from datetime import datetime
from app import db
from app.models import StudyAnalysis, OrthancStudy

class AIService:
    """Service to handle AI Analysis simulation."""
    
    @staticmethod
    def analyze_study(study_instance_uid):
        """
        Simulate AI analysis on a study.
        In reality, this would call an external AI inference server.
        Here we just generate random findings.
        """
        # Check if study exists
        study = OrthancStudy.query.filter_by(study_instance_uid=study_instance_uid).first()
        if not study:
            raise ValueError(f"Study with UID {study_instance_uid} not found")

        import requests
        from app.services.orthanc_service import OrthancService
        
        # Check if analysis already exists
        existing_analysis = StudyAnalysis.query.filter_by(study_instance_uid=study_instance_uid).first()
        if existing_analysis:
            analysis = existing_analysis
            analysis.status = 'PENDING'
            analysis.completed_at = None
        else:
            analysis = StudyAnalysis(
                study_instance_uid=study_instance_uid,
                status='PENDING',
                model_name='MONAI DenseNet121',
                model_version='0.1.0-poc'
            )
            db.session.add(analysis)
        
        db.session.commit()

        try:

            # 1. Provide Orthanc ID
            orthanc_study_id = study.orthanc_id
            
            # Fallback if orthanc_id is missing in DB (legacy records?)
            if not orthanc_study_id:
                # Let's search by StudyInstanceUID using /tools/find since /tools/lookup can be flaky
                find_payload = {
                    'Level': 'Study',
                    'Query': {'StudyInstanceUID': study_instance_uid}
                }
                lookup_resp = OrthancService._make_request('/tools/find', method='POST', data=find_payload)
                
                if not lookup_resp or len(lookup_resp) == 0:
                     raise ValueError("Study not found in Orthanc")
                
                orthanc_study_id = lookup_resp[0]
                
                # Update DB
                study.orthanc_id = orthanc_study_id
                db.session.commit()

            
            # 2. Get first instance of first series
            study_meta = OrthancService.get_study_details(orthanc_study_id)
            if not study_meta or 'Series' not in study_meta or not study_meta['Series']:
                 raise ValueError("No series found in study")
                 
            first_series_id = study_meta['Series'][0]
            series_meta = OrthancService._make_request(f'/series/{first_series_id}')
            if not series_meta or 'Instances' not in series_meta or not series_meta['Instances']:
                 raise ValueError("No instances found in series")
                 
            first_instance_id = series_meta['Instances'][0]
            
            # 3. Download DICOM file
            # /instances/{id}/file
            config = OrthancService._get_orthanc_config()
            orthanc_url = config['url']
            auth = (config['username'], config['password'])
            
            file_url = f"{orthanc_url}/instances/{first_instance_id}/file"
            file_resp = requests.get(file_url, auth=auth, stream=True)
            file_resp.raise_for_status()
            
            # 4. Send to AI Server
            # We now use the /generate_report endpoint for VQA
            ai_server_url = "http://localhost:8000/generate_report" 
            files = {'file': ('image.dcm', file_resp.content, 'application/dicom')}
            # Request output in Indonesian with better structure
            prompt_text = (
                "Bertindaklah sebagai Dokter Spesialis Radiologi expert. "
                "Analisa gambar ini dan buatkan laporan radiologi dalam Bahasa Indonesia yang formal. "
                "Struktur laporan:\n"
                "1. **Temuan**: Deskripsikan secara detail semua organ dan kelainan yang terlihat.\n"
                "2. **Kesan**: Kesimpulan diagnosa singkat.\n"
                "\n"
                "PENTING: Jangan mengulang kalimat yang sama. Langsung ke poin."
            )
            data = {'prompt': prompt_text}
            
            ai_resp = requests.post(ai_server_url, files=files, data=data, timeout=60) # Increased timeout for GenAI
            ai_resp.raise_for_status()
            
            result = ai_resp.json()
            
            # 5. Save results
            # The result format is {"report": "..."}
            report_text = result.get('report', 'No report generated.')
            
            # We try to structure it a bit for the UI
            analysis.findings = {
                'summary': 'AI Report Generated',
                'details': [report_text],
                'alert_level': 'info',
                'raw_data': result
            }
            # For VQA we don't really have a confidence score in the same way, but LLogits are complex. 
            # We'll set a placeholder or use model metadata if available.
            analysis.confidence_score = 1.0 
            analysis.status = 'COMPLETED'
            analysis.completed_at = datetime.utcnow()
            
        except Exception as e:
            analysis.status = 'FAILED'
            analysis.findings = {'error': str(e)}
            db.session.commit()
            raise e
            
        db.session.commit()
        
        return analysis

    @staticmethod
    def _generate_mock_findings(modality, body_part):
        """Generate random findings based on modality."""
        
        is_abnormal = random.random() > 0.6  # 40% chance of abnormality
        
        if not is_abnormal:
            return {
                'confidence': 0.98,
                'findings': {
                    'summary': 'Normal Study',
                    'details': ['No significant abnormalities detected.', 'Normal anatomical structures.'],
                    'alert_level': 'normal'
                }
            }
        
        # Abnormal cases
        abnormalities = [
            {'name': 'Pneumonia', 'loc': 'Right Lower Lobe', 'type': 'pathology'},
            {'name': 'Nodule', 'loc': 'Left Upper Lobe', 'type': 'nodule'},
            {'name': 'Fracture', 'loc': 'Clavicle', 'type': 'trauma'},
            {'name': 'Pleural Effusion', 'loc': 'Bilateral', 'type': 'pathology'},
            {'name': 'Cardiomegaly', 'loc': 'Heart', 'type': 'anomaly'}
        ]
        
        selected = random.choice(abnormalities)
        confidence = random.uniform(0.75, 0.99)
        
        return {
            'confidence': round(confidence, 2),
            'findings': {
                'summary': f"Suspected {selected['name']}",
                'details': [
                    f"{selected['name']} detected in {selected['loc']}.",
                    f"Suggestion: Clinical correlation recommended."
                ],
                'alert_level': 'warning' if confidence < 0.9 else 'critical',
                'location': selected['loc']
            }
        }
