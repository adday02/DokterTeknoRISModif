"""API Routes for Worklist Management."""
from flask import request, jsonify, render_template
from werkzeug.utils import secure_filename
from datetime import datetime
from flasgger import swag_from

from app.api import api_bp
from app.models import Worklist, Patient, Study, Modality
from app import db
from app.services.worklist_service import WorklistService
from app.services.dicom_converter import DicomConverterService
from app.auth import require_auth, basic_auth
from app import limiter


# ==================== PATIENT ENDPOINTS ====================

@api_bp.route('/patients', methods=['GET'])
def get_patients():
    """
    Get all patients
    ---
    tags:
      - Patients
    responses:
      200:
        description: List of patients
    """
    patients = Patient.query.all()
    return jsonify({
        'success': True,
        'data': [p.to_dict() for p in patients],
        'total': len(patients)
    })


@api_bp.route('/patients/<int:id>', methods=['GET'])
def get_patient(id):
    """
    Get a patient by ID
    ---
    tags:
      - Patients
    parameters:
      - name: id
        in: path
        type: integer
        required: true
    responses:
      200:
        description: Patient data
      404:
        description: Patient not found
    """
    patient = Patient.query.get_or_404(id)
    return jsonify({
        'success': True,
        'data': patient.to_dict()
    })


@api_bp.route('/patients', methods=['POST'])
@require_auth
def create_patient():
    """
    Create a new patient
    ---
    tags:
      - Patients
    parameters:
      - name: body
        in: body
        required: true
        schema:
          type: object
          required:
            - patient_id
            - patient_name
          properties:
            patient_id:
              type: string
            patient_name:
              type: string
            birth_date:
              type: string
              format: date
            sex:
              type: string
              enum: [M, F, O]
            phone:
              type: string
            address:
              type: string
    responses:
      201:
        description: Patient created
      400:
        description: Validation error
    """
    data = request.get_json()
    
    if not data.get('patient_id') or not data.get('patient_name'):
        return jsonify({
            'success': False,
            'message': 'patient_id and patient_name are required'
        }), 400
    
    # Check if patient_id already exists
    existing = Patient.query.filter_by(patient_id=data['patient_id']).first()
    if existing:
        return jsonify({
            'success': False,
            'message': 'Patient ID already exists'
        }), 400
    
    patient = Patient(
        patient_id=data['patient_id'],
        patient_name=data['patient_name'],
        birth_date=datetime.strptime(data['birth_date'], '%Y-%m-%d').date() if data.get('birth_date') else None,
        sex=data.get('sex'),
        phone=data.get('phone'),
        address=data.get('address')
    )
    
    db.session.add(patient)
    db.session.commit()
    
    return jsonify({
        'success': True,
        'message': 'Patient created successfully',
        'data': patient.to_dict()
    }), 201


@api_bp.route('/patients/<int:id>', methods=['PUT'])
@require_auth
def update_patient(id):
    """
    Update a patient
    ---
    tags:
      - Patients
    parameters:
      - name: id
        in: path
        type: integer
        required: true
      - name: body
        in: body
        required: true
        schema:
          type: object
    responses:
      200:
        description: Patient updated
      404:
        description: Patient not found
    """
    patient = Patient.query.get_or_404(id)
    data = request.get_json()
    
    if 'patient_name' in data:
        patient.patient_name = data['patient_name']
    if 'birth_date' in data:
        patient.birth_date = datetime.strptime(data['birth_date'], '%Y-%m-%d').date() if data['birth_date'] else None
    if 'sex' in data:
        patient.sex = data['sex']
    if 'phone' in data:
        patient.phone = data['phone']
    if 'address' in data:
        patient.address = data['address']
    
    db.session.commit()
    
    return jsonify({
        'success': True,
        'message': 'Patient updated successfully',
        'data': patient.to_dict()
    })


@api_bp.route('/patients/<int:id>', methods=['DELETE'])
@require_auth
def delete_patient(id):
    """
    Delete a patient
    ---
    tags:
      - Patients
    parameters:
      - name: id
        in: path
        type: integer
        required: true
    responses:
      200:
        description: Patient deleted
      404:
        description: Patient not found
    """
    patient = Patient.query.get_or_404(id)
    db.session.delete(patient)
    db.session.commit()
    
    return jsonify({
        'success': True,
        'message': 'Patient deleted successfully'
    })


# ==================== STUDY ENDPOINTS ====================

@api_bp.route('/studies', methods=['GET'])
def get_studies():
    """
    Get all studies
    ---
    tags:
      - Studies
    responses:
      200:
        description: List of studies
    """
    studies = Study.query.filter_by(is_active=True).all()
    return jsonify({
        'success': True,
        'data': [s.to_dict() for s in studies],
        'total': len(studies)
    })


@api_bp.route('/studies', methods=['POST'])
@require_auth
def create_study():
    """
    Create a new study type
    ---
    tags:
      - Studies
    parameters:
      - name: body
        in: body
        required: true
        schema:
          type: object
          required:
            - study_code
            - description
            - modality
          properties:
            study_code:
              type: string
            description:
              type: string
            modality:
              type: string
            body_part:
              type: string
            duration_minutes:
              type: integer
    responses:
      201:
        description: Study created
    """
    data = request.get_json()
    
    study = Study(
        study_code=data['study_code'],
        description=data['description'],
        modality=data['modality'],
        body_part=data.get('body_part'),
        duration_minutes=data.get('duration_minutes', 30)
    )
    
    db.session.add(study)
    db.session.commit()
    
    return jsonify({
        'success': True,
        'message': 'Study created successfully',
        'data': study.to_dict()
    }), 201


# ==================== WORKLIST ENDPOINTS ====================

@api_bp.route('/worklists', methods=['GET'])
def get_worklists():
    """
    Get all worklists with optional filters
    ---
    tags:
      - Worklists
    parameters:
      - name: date
        in: query
        type: string
        format: date
        description: Filter by scheduled date
      - name: status
        in: query
        type: string
        description: Filter by status
      - name: modality
        in: query
        type: string
        description: Filter by modality
      - name: search
        in: query
        type: string
        description: Search by patient ID, patient name, or accession number
    responses:
      200:
        description: List of worklists
    """
    query = Worklist.query
    
    # Apply filters
    if request.args.get('date'):
        date = datetime.strptime(request.args.get('date'), '%Y-%m-%d').date()
        query = query.filter(Worklist.scheduled_date == date)
        
    # Date Range Filter
    if request.args.get('start_date'):
        start_date = datetime.strptime(request.args.get('start_date'), '%Y-%m-%d').date()
        query = query.filter(Worklist.scheduled_date >= start_date)
        
    if request.args.get('end_date'):
        end_date = datetime.strptime(request.args.get('end_date'), '%Y-%m-%d').date()
        query = query.filter(Worklist.scheduled_date <= end_date)
        
    # Name Filter
    if request.args.get('patient_name'):
        search = f"%{request.args.get('patient_name')}%"
        query = query.join(Patient).filter(Patient.patient_name.ilike(search))
    
    # General Search Filter (patient_id, patient_name, or accession_number)
    if request.args.get('search'):
        search_term = f"%{request.args.get('search')}%"
        query = query.join(Patient).filter(
            db.or_(
                Patient.patient_id.ilike(search_term),
                Patient.patient_name.ilike(search_term),
                Worklist.accession_number.ilike(search_term)
            )
        )
    
    if request.args.get('status'):
        query = query.filter(Worklist.status == request.args.get('status'))
    
    if request.args.get('modality'):
        query = query.join(Study).filter(Study.modality == request.args.get('modality'))
    
    worklists = query.order_by(Worklist.scheduled_date.desc(), Worklist.scheduled_time.desc()).all()
    
    return jsonify({
        'success': True,
        'data': [w.to_dict() for w in worklists],
        'total': len(worklists)
    })


@api_bp.route('/worklists/<int:id>', methods=['GET'])
def get_worklist(id):
    """
    Get a worklist by ID
    ---
    tags:
      - Worklists
    parameters:
      - name: id
        in: path
        type: integer
        required: true
    responses:
      200:
        description: Worklist data
      404:
        description: Worklist not found
    """
    worklist = Worklist.query.get_or_404(id)
    return jsonify({
        'success': True,
        'data': worklist.to_dict()
    })


@api_bp.route('/worklists', methods=['POST'])
@require_auth
def create_worklist():
    """
    Create a new worklist entry
    ---
    tags:
      - Worklists
    parameters:
      - name: body
        in: body
        required: true
        schema:
          type: object
          required:
            - patient_id
            - study_id
            - scheduled_date
          properties:
            patient_id:
              type: integer
            study_id:
              type: integer
            scheduled_date:
              type: string
              format: date
            scheduled_time:
              type: string
              format: time
            scheduled_station_ae_title:
              type: string
            scheduled_station_name:
              type: string
            referring_physician:
              type: string
    responses:
      201:
        description: Worklist created
      400:
        description: Validation error
    """
    data = request.get_json()
    
    # Validate required fields
    if not data.get('patient_id') or not data.get('study_id') or not data.get('scheduled_date'):
        return jsonify({
            'success': False,
            'message': 'patient_id, study_id, and scheduled_date are required'
        }), 400
    
    # Verify patient and study exist
    patient = Patient.query.get(data['patient_id'])
    study = Study.query.get(data['study_id'])
    
    if not patient:
        return jsonify({'success': False, 'message': 'Patient not found'}), 404
    if not study:
        return jsonify({'success': False, 'message': 'Study not found'}), 404
    
    # Generate accession number
    accession_number = WorklistService.generate_accession_number()
    
    worklist = Worklist(
        accession_number=accession_number,
        patient_id=data['patient_id'],
        study_id=data['study_id'],
        scheduled_date=datetime.strptime(data['scheduled_date'], '%Y-%m-%d').date(),
        scheduled_time=datetime.strptime(data['scheduled_time'], '%H:%M').time() if data.get('scheduled_time') else None,
        scheduled_station_ae_title=data.get('scheduled_station_ae_title'),
        scheduled_station_name=data.get('scheduled_station_name'),
        requested_procedure_id=accession_number,
        requested_procedure_description=study.description,
        scheduled_procedure_step_id=f"SPS{accession_number}",
        scheduled_procedure_step_description=study.description,
        referring_physician=data.get('referring_physician'),
        status='SCHEDULED'
    )
    
    db.session.add(worklist)
    db.session.commit()
    
    # Generate worklist file for Orthanc
    try:
        worklist_file = WorklistService.generate_worklist_file(worklist)
        worklist.worklist_file = worklist_file
        db.session.commit()
    except Exception as e:
        print(f"Warning: Could not generate worklist file: {e}")
    
    return jsonify({
        'success': True,
        'message': 'Worklist created successfully',
        'data': worklist.to_dict()
    }), 201


@api_bp.route('/worklists/<int:id>', methods=['PUT'])
@require_auth
def update_worklist(id):
    """
    Update a worklist entry
    ---
    tags:
      - Worklists
    parameters:
      - name: id
        in: path
        type: integer
        required: true
      - name: body
        in: body
        required: true
        schema:
          type: object
    responses:
      200:
        description: Worklist updated
      404:
        description: Worklist not found
    """
    worklist = Worklist.query.get_or_404(id)
    data = request.get_json()
    
    if 'scheduled_date' in data:
        worklist.scheduled_date = datetime.strptime(data['scheduled_date'], '%Y-%m-%d').date()
    if 'scheduled_time' in data:
        worklist.scheduled_time = datetime.strptime(data['scheduled_time'], '%H:%M').time() if data['scheduled_time'] else None
    if 'scheduled_station_ae_title' in data:
        worklist.scheduled_station_ae_title = data['scheduled_station_ae_title']
    if 'scheduled_station_name' in data:
        worklist.scheduled_station_name = data['scheduled_station_name']
    if 'referring_physician' in data:
        worklist.referring_physician = data['referring_physician']
    if 'status' in data:
        worklist.status = data['status']
    
    db.session.commit()
    
    # Regenerate worklist file if needed
    if worklist.status == 'SCHEDULED':
        try:
            worklist_file = WorklistService.generate_worklist_file(worklist)
            worklist.worklist_file = worklist_file
            db.session.commit()
        except Exception as e:
            print(f"Warning: Could not regenerate worklist file: {e}")
    
    return jsonify({
        'success': True,
        'message': 'Worklist updated successfully',
        'data': worklist.to_dict()
    })


@api_bp.route('/worklists/<int:id>', methods=['DELETE'])
@require_auth
def delete_worklist(id):
    """
    Delete a worklist entry
    ---
    tags:
      - Worklists
    parameters:
      - name: id
        in: path
        type: integer
        required: true
    responses:
      200:
        description: Worklist deleted
      404:
        description: Worklist not found
    """
    worklist = Worklist.query.get_or_404(id)
    
    # Remove worklist file if exists
    if worklist.worklist_file:
        try:
            WorklistService.delete_worklist_file(worklist.worklist_file)
        except Exception as e:
            print(f"Warning: Could not delete worklist file: {e}")
    
    db.session.delete(worklist)
    db.session.commit()
    
    return jsonify({
        'success': True,
        'message': 'Worklist deleted successfully'
    })


@api_bp.route('/worklists/<int:id>/status', methods=['PATCH'])
@require_auth
def update_worklist_status(id):
    """
    Update worklist status
    ---
    tags:
      - Worklists
    parameters:
      - name: id
        in: path
        type: integer
        required: true
      - name: body
        in: body
        required: true
        schema:
          type: object
          required:
            - status
          properties:
            status:
              type: string
              enum: [SCHEDULED, IN_PROGRESS, COMPLETED, CANCELLED]
    responses:
      200:
        description: Status updated
    """
    worklist = Worklist.query.get_or_404(id)
    data = request.get_json()
    
    if 'status' not in data:
        return jsonify({'success': False, 'message': 'status is required'}), 400
    
    valid_statuses = ['SCHEDULED', 'IN_PROGRESS', 'COMPLETED', 'CANCELLED']
    if data['status'] not in valid_statuses:
        return jsonify({'success': False, 'message': f'Invalid status. Must be one of: {valid_statuses}'}), 400
    
    worklist.status = data['status']
    db.session.commit()
    
    return jsonify({
        'success': True,
        'message': 'Status updated successfully',
        'data': worklist.to_dict()
    })


# ==================== HEALTH CHECK ====================

@api_bp.route('/health', methods=['GET'])
def health_check():
    """
    Health check endpoint
    ---
    tags:
      - System
    responses:
      200:
        description: Service is healthy
    """
    return jsonify({
        'success': True,
        'message': 'DokterTeknoRIS API is running',
        'version': '1.0.0'
    })


# ==================== MODALITY ENDPOINTS ====================

@api_bp.route('/modalities', methods=['GET'])
def get_modalities():
    """
    Get all modalities
    ---
    tags:
      - Modalities
    responses:
      200:
        description: List of modalities
    """
    modalities = Modality.query.filter_by(is_active=True).all()
    return jsonify({
        'success': True,
        'data': [m.to_dict() for m in modalities],
        'total': len(modalities)
    })


@api_bp.route('/modalities/<int:id>', methods=['GET'])
def get_modality(id):
    """
    Get a modality by ID
    ---
    tags:
      - Modalities
    parameters:
      - name: id
        in: path
        type: integer
        required: true
    responses:
      200:
        description: Modality data
      404:
        description: Modality not found
    """
    modality = Modality.query.get_or_404(id)
    return jsonify({
        'success': True,
        'data': modality.to_dict()
    })


@api_bp.route('/modalities', methods=['POST'])
@require_auth
def create_modality():
    """
    Create a new modality
    ---
    tags:
      - Modalities
    parameters:
      - name: body
        in: body
        required: true
        schema:
          type: object
          required:
            - ae_title
            - name
            - modality_type
          properties:
            ae_title:
              type: string
              maxLength: 16
            name:
              type: string
            description:
              type: string
            ip_address:
              type: string
            port:
              type: integer
            modality_type:
              type: string
            manufacturer:
              type: string
            model:
              type: string
            location:
              type: string
            can_query_worklist:
              type: boolean
    responses:
      201:
        description: Modality created
      400:
        description: Validation error
    """
    data = request.get_json()
    
    if not data.get('ae_title') or not data.get('name') or not data.get('modality_type'):
        return jsonify({
            'success': False,
            'message': 'ae_title, name, and modality_type are required'
        }), 400
    
    # Check if ae_title already exists
    existing = Modality.query.filter_by(ae_title=data['ae_title']).first()
    if existing:
        return jsonify({
            'success': False,
            'message': 'AE Title already exists'
        }), 400
    
    modality = Modality(
        ae_title=data['ae_title'].upper()[:16],
        name=data['name'],
        description=data.get('description'),
        ip_address=data.get('ip_address'),
        port=data.get('port', 104),
        modality_type=data['modality_type'],
        manufacturer=data.get('manufacturer'),
        model=data.get('model'),
        location=data.get('location'),
        can_query_worklist=data.get('can_query_worklist', True)
    )
    
    db.session.add(modality)
    db.session.commit()
    
    return jsonify({
        'success': True,
        'message': 'Modality created successfully',
        'data': modality.to_dict()
    }), 201


@api_bp.route('/modalities/<int:id>', methods=['PUT'])
@require_auth
def update_modality(id):
    """
    Update a modality
    ---
    tags:
      - Modalities
    parameters:
      - name: id
        in: path
        type: integer
        required: true
      - name: body
        in: body
        required: true
        schema:
          type: object
    responses:
      200:
        description: Modality updated
      404:
        description: Modality not found
    """
    modality = Modality.query.get_or_404(id)
    data = request.get_json()
    
    if 'name' in data:
        modality.name = data['name']
    if 'description' in data:
        modality.description = data['description']
    if 'ip_address' in data:
        modality.ip_address = data['ip_address']
    if 'port' in data:
        modality.port = data['port']
    if 'modality_type' in data:
        modality.modality_type = data['modality_type']
    if 'manufacturer' in data:
        modality.manufacturer = data['manufacturer']
    if 'model' in data:
        modality.model = data['model']
    if 'location' in data:
        modality.location = data['location']
    if 'is_active' in data:
        modality.is_active = data['is_active']
    if 'can_query_worklist' in data:
        modality.can_query_worklist = data['can_query_worklist']
    
    db.session.commit()
    
    return jsonify({
        'success': True,
        'message': 'Modality updated successfully',
        'data': modality.to_dict()
    })


# ==================== TOOLS ENDPOINTS ====================

@api_bp.route('/tools/image-to-dicom', methods=['POST'])
@require_auth
def convert_image_to_dicom():
    """
    Convert an image (JPG/PNG) to DICOM and upload to Orthanc
    ---
    tags:
      - Tools
    consumes:
      - multipart/form-data
    parameters:
      - name: file
        in: formData
        type: file
        required: true
        description: Image file (JPG, PNG)
      - name: patient_id
        in: formData
        type: string
        required: true
      - name: patient_name
        in: formData
        type: string
        required: true
      - name: accession_number
        in: formData
        type: string
        required: true
      - name: modality
        in: formData
        type: string
        required: true
      - name: birth_date
        in: formData
        type: string
        description: YYYY-MM-DD
      - name: sex
        in: formData
        type: string
        enum: [M, F, O]
      - name: study_description
        in: formData
        type: string
    responses:
      200:
        description: Conversion and upload successful
      400:
        description: Invalid input
      500:
        description: Server error
    """
    if 'file' not in request.files:
        return jsonify({'success': False, 'message': 'No file part'}), 400
        
    file = request.files['file']
    if file.filename == '':
        return jsonify({'success': False, 'message': 'No selected file'}), 400
        
    # Validate file type
    allowed_extensions = {'png', 'jpg', 'jpeg'}
    if '.' not in file.filename or \
       file.filename.rsplit('.', 1)[1].lower() not in allowed_extensions:
        return jsonify({'success': False, 'message': 'Invalid file type. Only PNG and JPG are allowed'}), 400

    # Get metadata from form
    metadata = {
        'patient_id': request.form.get('patient_id'),
        'patient_name': request.form.get('patient_name'),
        'accession_number': request.form.get('accession_number'),
        'modality': request.form.get('modality', 'SC'),
        'birth_date': request.form.get('birth_date', ''),
        'sex': request.form.get('sex', ''),
        'study_date': request.form.get('study_date', ''),
        'study_description': request.form.get('study_description', 'Image Import')
    }
    
    # Validate required metadata
    required = ['patient_id', 'patient_name', 'accession_number']
    missing = [f for f in required if not metadata[f]]
    if missing:
        return jsonify({'success': False, 'message': f'Missing required fields: {", ".join(missing)}'}), 400

    try:
        # Convert to DICOM
        ds = DicomConverterService.convert_image_to_dicom(file, metadata)
        
        # Upload to Orthanc
        result = DicomConverterService.upload_to_orthanc(ds)
        
        return jsonify({
            'success': True,
            'message': 'Image converted and uploaded to Orthanc successfully',
            'orthanc_response': result
        })
        
    except ValueError as e:
        return jsonify({'success': False, 'message': str(e)}), 400
    except Exception as e:
        # Log error in production
        print(f"Conversion error: {e}")
        return jsonify({'success': False, 'message': f'Error processing image: {str(e)}'}), 500


@api_bp.route('/modalities/<int:id>', methods=['DELETE'])
@require_auth
def delete_modality(id):
    """
    Delete a modality
    ---
    tags:
      - Modalities
    parameters:
      - name: id
        in: path
        type: integer
        required: true
    responses:
      200:
        description: Modality deleted
      404:
        description: Modality not found
    """
    modality = Modality.query.get_or_404(id)
    db.session.delete(modality)
    db.session.commit()
    
    return jsonify({
        'success': True,
        'message': 'Modality deleted successfully'
    })


@api_bp.route('/modalities/list', methods=['GET'])
def get_orthanc_modalities_list():
    """
    Get list of configured modalities from Orthanc
    ---
    tags:
      - Modalities
    responses:
      200:
        description: List of modality AE Titles from Orthanc
    """
    from app.services.orthanc_service import OrthancService
    
    try:
        modalities = OrthancService.get_modalities()
        return jsonify(modalities if modalities else [])
    except Exception as e:
        return jsonify({'error': str(e)}), 500


# ==================== SIMRS INTEGRATION ENDPOINT ====================

@api_bp.route('/worklists/simrs', methods=['POST'])
@limiter.limit("100 per minute")
@require_auth
def create_worklist_simrs():
    """
    Create worklist directly from SIMRS (Java) without database patient/study IDs.
    ---
    tags:
      - Worklists
      - SIMRS Integration
    parameters:
      - name: body
        in: body
        required: true
        schema:
          type: object
          required:
            - patient_id
            - patient_name
            - accession_number
            - modality
            - scheduled_date
          properties:
            patient_id:
              type: string
              description: No. Rekam Medis (No. RM)
            patient_name:
              type: string
              description: Nama pasien (UPPERCASE)
            birth_date:
              type: string
              format: date
              description: Tanggal lahir (YYYY-MM-DD)
            sex:
              type: string
              enum: [M, F]
            accession_number:
              type: string
              description: No. Order dari SIMRS
            modality:
              type: string
              description: Jenis modality (CT, MR, CR, US, dll)
            scheduled_date:
              type: string
              format: date
              description: Tanggal jadwal (YYYY-MM-DD)
            scheduled_time:
              type: string
              description: Waktu jadwal (HH:MM:SS)
            scheduled_station_ae_title:
              type: string
              description: AE Title tujuan (opsional)
            referring_physician:
              type: string
              description: Nama dokter pengirim
            procedure_description:
              type: string
              description: Deskripsi prosedur/indikasi
    responses:
      201:
        description: Worklist created successfully
      400:
        description: Validation error
    """
    data = request.get_json()
    try:
        result = _process_simrs_worklist(data)
        return jsonify({
            'success': True,
            'message': 'Worklist created successfully',
            'data': result
        }), 201
    except ValueError as e:
        return jsonify({
            'success': False,
            'message': str(e)
        }), 400
    except Exception as e:
        db.session.rollback()
        # Log error in production
        print(f"Error creating worklist: {str(e)}")
        return jsonify({
            'success': False,
            'message': str(e)
        }), 500

@api_bp.route('/worklists/batch', methods=['POST'])
@limiter.limit("100 per minute")
@require_auth
def create_worklist_batch():
    """
    Create multiple worklists in batch from SIMRS.
    ---
    tags:
      - Worklists
      - SIMRS Integration
    parameters:
      - name: body
        in: body
        required: true
        schema:
          type: array
          items:
            type: object
            properties:
              patient_id:
                type: string
              accession_number:
                type: string
              # ... items similar to single endpoint ...
    responses:
      200:
        description: Batch processing completed
    """
    data_list = request.get_json()
    
    if not isinstance(data_list, list):
        return jsonify({'success': False, 'message': 'Payload must be a list'}), 400
        
    results = []
    success_count = 0
    
    for item in data_list:
        result_item = {
            'accession_number': item.get('accession_number', 'UNKNOWN'),
            'status': 'error',
            'message': 'Unknown error'
        }
        
        try:
            # Process item
            data = _process_simrs_worklist(item)
            
            result_item['status'] = 'success'
            result_item['message'] = 'Created successfully'
            result_item['id'] = data.get('id')
            success_count += 1
            
        except ValueError as e:
            result_item['message'] = str(e)
        except Exception as e:
            db.session.rollback()
            result_item['message'] = str(e)
            
        results.append(result_item)
            
    return jsonify({
        'success': True,
        'message': f'Processed {len(data_list)} items. Success: {success_count}',
        'results': results
    })

def _process_simrs_worklist(data):
    """
    Internal helper to process single worklist data from SIMRS.
    Returns dictionary of created worklist data.
    Raises ValueError on validation error.
    
    Supports both SIMRS format and standard format:
    - SIMRS: no_permintaan, no_rkm_medis, nm_pasien, tgl_lahir, jk, tgl_permintaan, jam_permintaan
    - Standard: accession_number, patient_id, patient_name, birth_date, sex, scheduled_date, scheduled_time
    """
    # Normalize SIMRS field names to standard field names
    normalized_data = {}
    
    # Map SIMRS fields to standard fields
    field_mapping = {
        'no_permintaan': 'accession_number',
        'no_rkm_medis': 'patient_id',
        'nm_pasien': 'patient_name',
        'tgl_lahir': 'birth_date',
        'jk': 'sex',
        'tgl_permintaan': 'scheduled_date',
        'jam_permintaan': 'scheduled_time',
        'kd_dokter': 'referring_physician',
        'nm_dokter': 'referring_physician',  # Prefer nm_dokter over kd_dokter
        'nm_perawatan': 'procedure_description',
        'kd_jenis_prw': 'modality_code'
    }
    
    # Apply mapping
    for simrs_field, standard_field in field_mapping.items():
        if simrs_field in data:
            # Special handling for nm_dokter (prefer over kd_dokter)
            if simrs_field == 'nm_dokter':
                normalized_data['referring_physician'] = data[simrs_field]
            elif simrs_field == 'kd_dokter' and 'referring_physician' not in normalized_data:
                normalized_data[standard_field] = data[simrs_field]
            else:
                normalized_data[standard_field] = data[simrs_field]
    
    # Copy standard fields that don't need mapping
    for key in data:
        if key not in field_mapping and key not in normalized_data:
            normalized_data[key] = data[key]
    
    # Convert jk (L/P) to sex (M/F) if needed
    if 'sex' in normalized_data and normalized_data['sex'] in ['L', 'P']:
        normalized_data['sex'] = 'M' if normalized_data['sex'] == 'L' else 'F'
    
    # Extract modality from kd_jenis_prw if modality not provided
    if 'modality' not in normalized_data and 'modality_code' in normalized_data:
        # Extract first 2 characters as modality (e.g., US001 -> US)
        normalized_data['modality'] = normalized_data['modality_code'][:2].upper()
    
    # Use normalized data for processing
    data = normalized_data
    
    # Validate required fields
    required_fields = ['patient_id', 'patient_name', 'accession_number', 'modality', 'scheduled_date']
    missing_fields = [f for f in required_fields if not data.get(f)]
    
    if missing_fields:
        raise ValueError(f'Missing required fields: {", ".join(missing_fields)}')
    
    # 1. Handle Patient
    patient = Patient.query.filter_by(patient_id=data['patient_id']).first()
    if not patient:
        # Create new patient
        patient = Patient(
            patient_id=data['patient_id'],
            patient_name=data['patient_name'],
            sex=data.get('sex'),
            birth_date=datetime.strptime(data['birth_date'], '%Y-%m-%d').date() if data.get('birth_date') else None
        )
        db.session.add(patient)
        db.session.flush() # Get ID
    else:
        # Update info if provided
        if data.get('patient_name'):
            patient.patient_name = data['patient_name']
        if data.get('sex'):
            patient.sex = data['sex']
        if data.get('birth_date'):
            try:
                patient.birth_date = datetime.strptime(data['birth_date'], '%Y-%m-%d').date()
            except:
                pass
    
    # 2. Handle Study
    # Try to find study by procedure description if available
    study = None
    procedure_desc = data.get('procedure_description') or data['modality']
    
    if data.get('procedure_description'):
        # Flexible search
        study = Study.query.filter(Study.description.ilike(data['procedure_description'])).first()
        
    if not study:
        # Check default for modality
        study = Study.query.filter_by(modality=data['modality']).first()
        
    if not study:
        # Create auto study
        timestamp = datetime.now().strftime('%Y%m%d%H%M%S')
        study_code = f"AUTO-{data['modality']}-{timestamp}"
        study = Study(
            study_code=study_code,
            description=procedure_desc,
            modality=data['modality'],
            body_part='UNKNOWN',
            duration_minutes=30
        )
        db.session.add(study)
        db.session.flush()

    # 3. Create Worklist Record
    scheduled_date_obj = datetime.strptime(data['scheduled_date'], '%Y-%m-%d').date()
    scheduled_time_obj = None
    if data.get('scheduled_time'):
        try:
            # Handle HH:MM:SS or HH:MM
            time_str = data['scheduled_time']
            if len(time_str) == 5:
                scheduled_time_obj = datetime.strptime(time_str, '%H:%M').time()
            else:
                scheduled_time_obj = datetime.strptime(time_str, '%H:%M:%S').time()
        except:
            pass

    # Check existing worklist by accession number to avoid duplicate error
    existing_worklist = Worklist.query.filter_by(accession_number=data['accession_number']).first()
    if existing_worklist:
            # Update if exists
        worklist = existing_worklist
        worklist.patient_id = patient.id
        worklist.study_id = study.id
        worklist.scheduled_date = scheduled_date_obj
        worklist.scheduled_time = scheduled_time_obj
        worklist.scheduled_station_ae_title = data.get('scheduled_station_ae_title')
        worklist.referring_physician = data.get('referring_physician')
    else:
        worklist = Worklist(
            accession_number=data['accession_number'],
            patient_id=patient.id,
            study_id=study.id,
            scheduled_date=scheduled_date_obj,
            scheduled_time=scheduled_time_obj,
            scheduled_station_ae_title=data.get('scheduled_station_ae_title'),
            scheduled_station_name=data.get('modality'), # Use modality as station name fallback
            referring_physician=data.get('referring_physician'),
            
            # Procedure Info
            requested_procedure_id=data['accession_number'],
            requested_procedure_description=procedure_desc,
            scheduled_procedure_step_id=f"SPS{data['accession_number']}",
            scheduled_procedure_step_description=procedure_desc,
            
            status='SCHEDULED'
        )
        db.session.add(worklist)
    
    db.session.commit()

    # 4. Generate Worklist File
    from app.services.worklist_service import WorklistService
    
    # Use existing direct method as it handles file generation details nicely
    worklist_file = WorklistService.generate_worklist_file_direct(
        patient_id=data['patient_id'],
        patient_name=data['patient_name'],
        birth_date=data.get('birth_date'),
        sex=data.get('sex'),
        accession_number=data['accession_number'],
        modality=data['modality'],
        scheduled_date=data['scheduled_date'],
        scheduled_time=data.get('scheduled_time'),
        scheduled_station_ae_title=data.get('scheduled_station_ae_title'),
        referring_physician=data.get('referring_physician'),
        procedure_description=data.get('procedure_description')
    )
    
    # Update file path in DB
    worklist.worklist_file = worklist_file
    db.session.commit()
    
    return {
        'id': worklist.id,
        'accession_number': data['accession_number'],
        'patient_id': data['patient_id'],
        'patient_name': data['patient_name'],
        'modality': data['modality'],
        'scheduled_date': data['scheduled_date'],
        'worklist_file': worklist_file
    }


# ==================== DICOM MODALITY ENDPOINTS (Remote PACS) ====================

@api_bp.route('/dicom-modalities', methods=['GET'])
def get_dicom_modalities():
    """
    Get all DICOM modalities (remote PACS)
    ---
    tags:
      - DICOM Modalities
    parameters:
      - name: active_only
        in: query
        type: boolean
        description: Filter active modalities only
    responses:
      200:
        description: List of DICOM modalities
    """
    from app.services.dicom_modality_service import DicomModalityService
    
    active_only = request.args.get('active_only', 'false').lower() == 'true'
    modalities = DicomModalityService.get_all(active_only=active_only)
    
    return jsonify({
        'success': True,
        'data': [m.to_dict() for m in modalities],
        'total': len(modalities)
    })


@api_bp.route('/dicom-modalities/<int:id>', methods=['GET'])
def get_dicom_modality(id):
    """
    Get a DICOM modality by ID
    ---
    tags:
      - DICOM Modalities
    parameters:
      - name: id
        in: path
        type: integer
        required: true
    responses:
      200:
        description: DICOM modality data
      404:
        description: Modality not found
    """
    from app.services.dicom_modality_service import DicomModalityService
    
    modality = DicomModalityService.get_by_id(id)
    if not modality:
        return jsonify({
            'success': False,
            'message': 'Modality not found'
        }), 404
    
    return jsonify({
        'success': True,
        'data': modality.to_dict()
    })


@api_bp.route('/dicom-modalities', methods=['POST'])
@require_auth
def create_dicom_modality():
    """
    Create a new DICOM modality
    ---
    tags:
      - DICOM Modalities
    parameters:
      - name: body
        in: body
        required: true
        schema:
          type: object
          required:
            - aet
            - name
            - host
            - port
          properties:
            aet:
              type: string
              maxLength: 16
            name:
              type: string
            host:
              type: string
            port:
              type: integer
            description:
              type: string
            is_active:
              type: boolean
    responses:
      201:
        description: Modality created
      400:
        description: Validation error
    """
    from app.services.dicom_modality_service import DicomModalityService
    
    data = request.get_json()
    
    try:
        modality = DicomModalityService.create(data)
        return jsonify({
            'success': True,
            'message': 'DICOM modality created successfully',
            'data': modality.to_dict()
        }), 201
    except ValueError as e:
        return jsonify({
            'success': False,
            'message': str(e)
        }), 400
    except Exception as e:
        return jsonify({
            'success': False,
            'message': f'Error creating modality: {str(e)}'
        }), 500


@api_bp.route('/dicom-modalities/<int:id>', methods=['PUT'])
@require_auth
def update_dicom_modality(id):
    """
    Update a DICOM modality
    ---
    tags:
      - DICOM Modalities
    parameters:
      - name: id
        in: path
        type: integer
        required: true
      - name: body
        in: body
        required: true
        schema:
          type: object
    responses:
      200:
        description: Modality updated
      404:
        description: Modality not found
      400:
        description: Validation error
    """
    from app.services.dicom_modality_service import DicomModalityService
    
    data = request.get_json()
    
    try:
        modality = DicomModalityService.update(id, data)
        return jsonify({
            'success': True,
            'message': 'DICOM modality updated successfully',
            'data': modality.to_dict()
        })
    except ValueError as e:
        return jsonify({
            'success': False,
            'message': str(e)
        }), 400
    except Exception as e:
        return jsonify({
            'success': False,
            'message': f'Error updating modality: {str(e)}'
        }), 500


@api_bp.route('/dicom-modalities/<int:id>', methods=['DELETE'])
@require_auth
def delete_dicom_modality(id):
    """
    Delete a DICOM modality
    ---
    tags:
      - DICOM Modalities
    parameters:
      - name: id
        in: path
        type: integer
        required: true
    responses:
      200:
        description: Modality deleted
      404:
        description: Modality not found
    """
    from app.services.dicom_modality_service import DicomModalityService
    
    try:
        DicomModalityService.delete(id)
        return jsonify({
            'success': True,
            'message': 'DICOM modality deleted successfully'
        })
    except ValueError as e:
        return jsonify({
            'success': False,
            'message': str(e)
        }), 404
    except Exception as e:
        return jsonify({
            'success': False,
            'message': f'Error deleting modality: {str(e)}'
        }), 500


@api_bp.route('/dicom-modalities/<int:id>/test', methods=['POST'])
@require_auth
def test_dicom_modality(id):
    """
    Test connection to a DICOM modality using C-ECHO
    ---
    tags:
      - DICOM Modalities
    parameters:
      - name: id
        in: path
        type: integer
        required: true
    responses:
      200:
        description: Test result
    """
    from app.services.dicom_modality_service import DicomModalityService
    
    result = DicomModalityService.test_connection(id)
    status_code = 200 if result['success'] else 400
    
    return jsonify(result), status_code


@api_bp.route('/dicom-modalities/sync', methods=['POST'])
@require_auth
def sync_dicom_modalities():
    """
    Sync all DICOM modalities to Orthanc and orthanc.json
    ---
    tags:
      - DICOM Modalities
    responses:
      200:
        description: Sync completed
    """
    from app.services.dicom_modality_service import DicomModalityService
    
    try:
        success = DicomModalityService.sync_to_json()
        if success:
            return jsonify({
                'success': True,
                'message': 'DICOM modalities synced successfully'
            })
        else:
            return jsonify({
                'success': False,
                'message': 'Failed to sync modalities'
            }), 500
    except Exception as e:
        return jsonify({
            'success': False,
            'message': f'Error syncing modalities: {str(e)}'
        }), 500


@api_bp.route('/dicom-modalities/import', methods=['POST'])
@require_auth
def import_dicom_modalities():
    """
    Import DICOM modalities from orthanc.json to database
    ---
    tags:
      - DICOM Modalities
    responses:
      200:
        description: Import completed
    """
    from app.services.dicom_modality_service import DicomModalityService
    
    try:
        count = DicomModalityService.load_from_json()
        return jsonify({
            'success': True,
            'message': f'Imported {count} modalities from orthanc.json',
            'count': count
        })
    except Exception as e:
        return jsonify({
            'success': False,
            'message': f'Error importing modalities: {str(e)}'
        }), 500


# ==================== ORTHANC INTEGRATION ENDPOINTS ====================


@api_bp.route('/orthanc/system', methods=['GET'])
def get_orthanc_system():
    """
    Get Orthanc system information
    ---
    tags:
      - Orthanc
    responses:
      200:
        description: Orthanc system info
      500:
        description: Connection error
    """
    import requests
    from flask import current_app
    
    try:
        orthanc_url = current_app.config.get('ORTHANC_URL', 'http://localhost:8042')
        username = current_app.config.get('ORTHANC_USERNAME', 'orthanc')
        password = current_app.config.get('ORTHANC_PASSWORD', 'orthanc')
        
        response = requests.get(
            f"{orthanc_url}/system",
            auth=(username, password),
            timeout=5
        )
        
        if response.status_code == 200:
            return jsonify({
                'success': True,
                'data': response.json()
            })
        else:
            return jsonify({
                'success': False,
                'message': f'Orthanc returned status {response.status_code}'
            }), response.status_code
            
    except requests.exceptions.RequestException as e:
        return jsonify({
            'success': False,
            'message': f'Cannot connect to Orthanc: {str(e)}'
        }), 500






@api_bp.route('/orthanc/modalities', methods=['GET'])
def get_orthanc_modalities():
    """
    Get all modalities registered in Orthanc
    ---
    tags:
      - Orthanc
    responses:
      200:
        description: List of Orthanc modalities
    """
    import requests
    from flask import current_app
    
    try:
        orthanc_url = current_app.config.get('ORTHANC_URL', 'http://localhost:8042')
        username = current_app.config.get('ORTHANC_USERNAME', 'orthanc')
        password = current_app.config.get('ORTHANC_PASSWORD', 'orthanc')
        
        response = requests.get(
            f"{orthanc_url}/modalities",
            auth=(username, password),
            timeout=5
        )
        
        if response.status_code == 200:
            modalities = response.json()
            modality_details = {}
            
            # Get details for each modality
            for modality_name in modalities:
                detail_response = requests.get(
                    f"{orthanc_url}/modalities/{modality_name}",
                    auth=(username, password),
                    timeout=5
                )
                if detail_response.status_code == 200:
                    modality_details[modality_name] = detail_response.json()
            
            return jsonify({
                'success': True,
                'data': modality_details
            })
        else:
            return jsonify({
                'success': False,
                'message': f'Orthanc returned status {response.status_code}'
            }), response.status_code
            
    except requests.exceptions.RequestException as e:
        return jsonify({
            'success': False,
            'message': f'Cannot connect to Orthanc: {str(e)}'
        }), 500


@api_bp.route('/orthanc/modalities/<modality_name>', methods=['GET'])
def get_orthanc_modality(modality_name):
    """
    Get specific modality from Orthanc
    ---
    tags:
      - Orthanc
    parameters:
      - name: modality_name
        in: path
        type: string
        required: true
    responses:
      200:
        description: Modality details
      404:
        description: Modality not found
    """
    import requests
    from flask import current_app
    
    try:
        orthanc_url = current_app.config.get('ORTHANC_URL', 'http://localhost:8042')
        username = current_app.config.get('ORTHANC_USERNAME', 'orthanc')
        password = current_app.config.get('ORTHANC_PASSWORD', 'orthanc')
        
        response = requests.get(
            f"{orthanc_url}/modalities/{modality_name}",
            auth=(username, password),
            timeout=5
        )
        
        if response.status_code == 200:
            return jsonify({
                'success': True,
                'data': response.json()
            })
        elif response.status_code == 404:
            return jsonify({
                'success': False,
                'message': f'Modality {modality_name} not found in Orthanc'
            }), 404
        else:
            return jsonify({
                'success': False,
                'message': f'Orthanc returned status {response.status_code}'
            }), response.status_code
            
    except requests.exceptions.RequestException as e:
        return jsonify({
            'success': False,
            'message': f'Cannot connect to Orthanc: {str(e)}'
        }), 500


@api_bp.route('/orthanc/modalities', methods=['POST'])
@require_auth
def register_orthanc_modality():
    """
    Register a new modality in Orthanc
    ---
    tags:
      - Orthanc
    parameters:
      - name: body
        in: body
        required: true
        schema:
          type: object
          required:
            - name
            - aet
            - host
            - port
          properties:
            name:
              type: string
              description: Modality name (identifier)
            aet:
              type: string
              description: AE Title
            host:
              type: string
              description: Host/IP address
            port:
              type: integer
              description: DICOM port
    responses:
      201:
        description: Modality registered successfully
      400:
        description: Validation error
    """
    import requests
    from flask import current_app
    
    data = request.get_json()
    
    if not all(k in data for k in ['name', 'aet', 'host', 'port']):
        return jsonify({
            'success': False,
            'message': 'name, aet, host, and port are required'
        }), 400
    
    try:
        orthanc_url = current_app.config.get('ORTHANC_URL', 'http://localhost:8042')
        username = current_app.config.get('ORTHANC_USERNAME', 'orthanc')
        password = current_app.config.get('ORTHANC_PASSWORD', 'orthanc')
        
        # Orthanc modality configuration format
        modality_config = [
            data['aet'],  # AE Title
            data['host'],  # Host
            int(data['port'])  # Port
        ]
        
        response = requests.put(
            f"{orthanc_url}/modalities/{data['name']}",
            json=modality_config,
            auth=(username, password),
            timeout=10
        )
        
        if response.status_code in [200, 201]:
            return jsonify({
                'success': True,
                'message': f"Modality {data['name']} registered successfully in Orthanc",
                'data': {
                    'name': data['name'],
                    'aet': data['aet'],
                    'host': data['host'],
                    'port': data['port']
                }
            }), 201
        else:
            return jsonify({
                'success': False,
                'message': f'Orthanc returned status {response.status_code}: {response.text}'
            }), response.status_code
            
    except requests.exceptions.RequestException as e:
        return jsonify({
            'success': False,
            'message': f'Cannot connect to Orthanc: {str(e)}'
        }), 500


@api_bp.route('/orthanc/modalities/<modality_name>', methods=['DELETE'])
@require_auth
def delete_orthanc_modality(modality_name):
    """
    Delete a modality from Orthanc
    ---
    tags:
      - Orthanc
    parameters:
      - name: modality_name
        in: path
        type: string
        required: true
    responses:
      200:
        description: Modality deleted
      404:
        description: Modality not found
    """
    import requests
    from flask import current_app
    
    try:
        orthanc_url = current_app.config.get('ORTHANC_URL', 'http://localhost:8042')
        username = current_app.config.get('ORTHANC_USERNAME', 'orthanc')
        password = current_app.config.get('ORTHANC_PASSWORD', 'orthanc')
        
        response = requests.delete(
            f"{orthanc_url}/modalities/{modality_name}",
            auth=(username, password),
            timeout=5
        )
        
        if response.status_code == 200:
            return jsonify({
                'success': True,
                'message': f'Modality {modality_name} deleted from Orthanc'
            })
        elif response.status_code == 404:
            return jsonify({
                'success': False,
                'message': f'Modality {modality_name} not found'
            }), 404
        else:
            return jsonify({
                'success': False,
                'message': f'Orthanc returned status {response.status_code}'
            }), response.status_code
            
    except requests.exceptions.RequestException as e:
        return jsonify({
            'success': False,
            'message': f'Cannot connect to Orthanc: {str(e)}'
        }), 500


# ==================== RADIOLOGY REPORT ENDPOINTS ====================

@api_bp.route('/reports', methods=['GET'])
def get_reports():
    """
    Get all radiology reports with optional filters
    ---
    tags:
      - Reports
    parameters:
      - name: accession_number
        in: query
        type: string
        description: Filter by accession number
      - name: status
        in: query
        type: string
        enum: [DRAFT, PRELIMINARY, FINAL, AMENDED]
        description: Filter by report status
    responses:
      200:
        description: List of radiology reports
    """
    from app.models import RadiologyReport
    
    query = RadiologyReport.query
    
    if request.args.get('accession_number'):
        query = query.filter_by(accession_number=request.args.get('accession_number'))
    
    if request.args.get('status'):
        query = query.filter_by(status=request.args.get('status'))
    
    reports = query.order_by(RadiologyReport.created_at.desc()).all()
    
    return jsonify({
        'success': True,
        'data': [r.to_dict() for r in reports],
        'total': len(reports)
    })


@api_bp.route('/reports/<accession_number>', methods=['GET'])
def get_report_by_accession(accession_number):
    """
    Get report by accession number
    ---
    tags:
      - Reports
    parameters:
      - name: accession_number
        in: path
        type: string
        required: true
        description: Accession number of the study
    responses:
      200:
        description: Radiology report data
      404:
        description: Report not found
    """
    from app.models import RadiologyReport
    
    report = RadiologyReport.query.filter_by(accession_number=accession_number).first()
    
    if not report:
        return jsonify({
            'success': False,
            'message': f'Report with accession number {accession_number} not found'
        }), 404
    
    return jsonify({
        'success': True,
        'data': report.to_dict()
    })


@api_bp.route('/reports', methods=['POST'])
@require_auth
def create_report():
    """
    Create a new radiology report
    ---
    tags:
      - Reports
    parameters:
      - name: body
        in: body
        required: true
        schema:
          type: object
          required:
            - accession_number
          properties:
            accession_number:
              type: string
            study_instance_uid:
              type: string
            findings:
              type: string
            impression:
              type: string
            recommendation:
              type: string
            radiologist_name:
              type: string
            status:
              type: string
              enum: [DRAFT, PRELIMINARY, FINAL, AMENDED]
    responses:
      201:
        description: Report created successfully
      400:
        description: Validation error or report already exists
    """
    from app.models import RadiologyReport
    from flask_login import current_user
    
    data = request.get_json()
    
    if not data.get('accession_number'):
        return jsonify({'success': False, 'message': 'accession_number is required'}), 400
    
    existing = RadiologyReport.query.filter_by(accession_number=data['accession_number']).first()
    if existing:
        return jsonify({'success': False, 'message': 'Report already exists'}), 400
    
    report = RadiologyReport(
        accession_number=data['accession_number'],
        study_instance_uid=data.get('study_instance_uid'),
        findings=data.get('findings'),
        impression=data.get('impression'),
        recommendation=data.get('recommendation'),
        radiologist_id=current_user.id if current_user.is_authenticated else None,
        radiologist_name=current_user.full_name if current_user.is_authenticated else data.get('radiologist_name'),
        status=data.get('status', 'DRAFT')
    )
    
    if report.status == 'FINAL':
        report.reported_at = datetime.utcnow()
    
    db.session.add(report)
    db.session.commit()
    
    return jsonify({'success': True, 'message': 'Report created', 'data': report.to_dict()}), 201


@api_bp.route('/reports/<int:id>', methods=['PUT'])
@require_auth
def update_report(id):
    """
    Update a radiology report
    ---
    tags:
      - Reports
    parameters:
      - name: id
        in: path
        type: integer
        required: true
      - name: body
        in: body
        required: true
        schema:
          type: object
          properties:
            findings:
              type: string
            impression:
              type: string
            recommendation:
              type: string
            status:
              type: string
              enum: [DRAFT, PRELIMINARY, FINAL, AMENDED]
    responses:
      200:
        description: Report updated successfully
      404:
        description: Report not found
    """
    from app.models import RadiologyReport
    from flask_login import current_user
    
    report = RadiologyReport.query.get_or_404(id)
    data = request.get_json()
    
    if 'findings' in data:
        report.findings = data['findings']
    if 'impression' in data:
        report.impression = data['impression']
    if 'recommendation' in data:
        report.recommendation = data['recommendation']
    if 'status' in data:
        old_status = report.status
        report.status = data['status']
        if old_status != 'FINAL' and data['status'] == 'FINAL':
            report.reported_at = datetime.utcnow()
    
    if current_user.is_authenticated:
        report.radiologist_id = current_user.id
        report.radiologist_name = current_user.full_name
    
    db.session.commit()
    
    return jsonify({'success': True, 'message': 'Report updated', 'data': report.to_dict()})


# ==================== ORTHANC STUDIES ENDPOINTS ====================

@api_bp.route('/orthanc/studies', methods=['GET'])
def get_orthanc_studies():
    """
    Get all studies from Orthanc (max 50)
    ---
    tags:
      - Orthanc
    responses:
      200:
        description: List of studies from Orthanc
      500:
        description: Cannot connect to Orthanc
    """
    import requests
    from flask import current_app
    
    try:
        orthanc_url = current_app.config.get('ORTHANC_URL', 'http://localhost:8042')
        username = current_app.config.get('ORTHANC_USERNAME', 'orthanc')
        password = current_app.config.get('ORTHANC_PASSWORD', 'orthanc')
        
        response = requests.get(f"{orthanc_url}/studies", auth=(username, password), timeout=10)
        
        if response.status_code == 200:
            study_ids = response.json()
            studies = []
            
            for study_id in study_ids[:50]:  # Limit for performance
                detail_response = requests.get(f"{orthanc_url}/studies/{study_id}", auth=(username, password), timeout=5)
                if detail_response.status_code == 200:
                    study_data = detail_response.json()
                    studies.append({
                        'id': study_id,
                        'patient_name': study_data.get('PatientMainDicomTags', {}).get('PatientName', 'Unknown'),
                        'patient_id': study_data.get('PatientMainDicomTags', {}).get('PatientID', ''),
                        'study_date': study_data.get('MainDicomTags', {}).get('StudyDate', ''),
                        'study_description': study_data.get('MainDicomTags', {}).get('StudyDescription', ''),
                        'accession_number': study_data.get('MainDicomTags', {}).get('AccessionNumber', ''),
                        'modality': study_data.get('MainDicomTags', {}).get('ModalitiesInStudy', ''),
                        'series_count': len(study_data.get('Series', []))
                    })
            
            return jsonify({'success': True, 'data': studies, 'total': len(studies)})
        else:
            return jsonify({'success': False, 'message': f'Orthanc error {response.status_code}'}), response.status_code
            
    except requests.exceptions.RequestException as e:
        return jsonify({'success': False, 'message': f'Cannot connect to Orthanc: {str(e)}'}), 500


@api_bp.route('/orthanc/studies/<study_id>', methods=['GET'])
def get_orthanc_study(study_id):
    """
    Get specific study details from Orthanc
    ---
    tags:
      - Orthanc
    parameters:
      - name: study_id
        in: path
        type: string
        required: true
        description: Orthanc study ID
    responses:
      200:
        description: Study details from Orthanc
      404:
        description: Study not found
      500:
        description: Cannot connect to Orthanc
    """
    import requests
    from flask import current_app
    
    try:
        orthanc_url = current_app.config.get('ORTHANC_URL', 'http://localhost:8042')
        username = current_app.config.get('ORTHANC_USERNAME', 'orthanc')
        password = current_app.config.get('ORTHANC_PASSWORD', 'orthanc')
        
        response = requests.get(f"{orthanc_url}/studies/{study_id}", auth=(username, password), timeout=5)
        
        if response.status_code == 200:
            return jsonify({'success': True, 'data': response.json()})
        else:
            return jsonify({'success': False, 'message': 'Study not found'}), 404
            
    except requests.exceptions.RequestException as e:
        return jsonify({'success': False, 'message': f'Cannot connect to Orthanc: {str(e)}'}), 500

# ==================== ORTHANC SYNC ENDPOINTS ====================

@api_bp.route('/worklists/simrs/batch', methods=['POST'])
@require_auth
def create_worklists_batch():
    """
    Create multiple worklists from SIMRS (batch)
    ---
    tags:
      - Worklists
      - SIMRS Integration
    parameters:
      - name: body
        in: body
        required: true
        schema:
          type: object
          required:
            - worklists
          properties:
            worklists:
              type: array
              items:
                type: object
                required:
                  - no_permintaan
                  - no_rkm_medis
                  - nm_pasien
                  - tgl_permintaan
                properties:
                  no_permintaan:
                    type: string
                  no_rkm_medis:
                    type: string
                  nm_pasien:
                    type: string
                  tgl_lahir:
                    type: string
                  jk:
                    type: string
                  tgl_permintaan:
                    type: string
                  jam_permintaan:
                    type: string
                  kd_jenis_prw:
                    type: string
                  nm_perawatan:
                    type: string
                  nm_dokter:
                    type: string
    responses:
      201:
        description: Batch worklists created
      400:
        description: Validation error
    """
    data = request.get_json()
    
    if not data or 'worklists' not in data:
        return jsonify({
            'success': False,
            'message': 'worklists array is required'
        }), 400
    
    worklists_data = data['worklists']
    
    if not isinstance(worklists_data, list) or len(worklists_data) == 0:
        return jsonify({
            'success': False,
            'message': 'worklists must be a non-empty array'
        }), 400
    
    results = {
        'success': [],
        'failed': [],
        'total': len(worklists_data)
    }
    
    for idx, worklist_data in enumerate(worklists_data):
        try:
            result = WorklistService.create_from_simrs(worklist_data)
            
            if result[0] is None:  # Error
                results['failed'].append({
                    'index': idx,
                    'no_permintaan': worklist_data.get('no_permintaan', 'unknown'),
                    'error': result[1]
                })
            else:  # Success
                worklist, patient, study = result
                results['success'].append({
                    'index': idx,
                    'worklist_id': worklist.id,
                    'accession_number': worklist.accession_number,
                    'patient_id': patient.patient_id,
                    'modality': study.modality
                })
        except Exception as e:
            results['failed'].append({
                'index': idx,
                'no_permintaan': worklist_data.get('no_permintaan', 'unknown'),
                'error': str(e)
            })
    
    status_code = 201 if len(results['success']) > 0 else 400
    
    return jsonify({
        'success': len(results['failed']) == 0,
        'message': f"Created {len(results['success'])} of {results['total']} worklists",
        'results': results
    }), status_code


@api_bp.route('/studies/search', methods=['GET'])
def search_orthanc_studies():
    """
    Search Orthanc studies with filters
    ---
    tags:
      - Studies
      - Orthanc
    parameters:
      - name: accession_number
        in: query
        type: string
      - name: patient_id
        in: query
        type: string
      - name: study_date
        in: query
        type: string
        description: Study date in YYYYMMDD format
      - name: modality
        in: query
        type: string
      - name: match_status
        in: query
        type: string
        enum: [MATCHED, UNMATCHED, MANUAL]
    responses:
      200:
        description: List of studies
    """
    from app.models import OrthancStudy
    from app.services.orthanc_service import OrthancService
    
    # Build query
    query = OrthancStudy.query
    
    if request.args.get('accession_number'):
        query = query.filter(OrthancStudy.accession_number == request.args.get('accession_number'))
    
    if request.args.get('patient_id'):
        query = query.filter(OrthancStudy.patient_id == request.args.get('patient_id'))
    
    if request.args.get('study_date'):
        try:
            study_date = datetime.strptime(request.args.get('study_date'), '%Y%m%d').date()
            query = query.filter(OrthancStudy.study_date == study_date)
        except ValueError:
            pass
    
    if request.args.get('modality'):
        query = query.filter(OrthancStudy.modality == request.args.get('modality'))
    
    if request.args.get('match_status'):
        query = query.filter(OrthancStudy.match_status == request.args.get('match_status'))
    
    studies = query.order_by(OrthancStudy.received_at.desc()).limit(100).all()
    
    # Add viewer URL to each study
    studies_data = []
    for study in studies:
        study_dict = study.to_dict()
        if study.orthanc_id:
            study_dict['viewer_url'] = OrthancService.get_viewer_url(study.orthanc_id)
        studies_data.append(study_dict)
    
    return jsonify({
        'success': True,
        'data': studies_data,
        'total': len(studies_data)
    })


@api_bp.route('/studies/accession/<accession_number>', methods=['GET'])
def get_study_by_accession(accession_number):
    """
    Get study by accession number
    ---
    tags:
      - Studies
      - Orthanc
    parameters:
      - name: accession_number
        in: path
        type: string
        required: true
    responses:
      200:
        description: Study data with viewer URL
      404:
        description: Study not found
    """
    from app.models import OrthancStudy, StudyWorklistLink
    from app.services.orthanc_service import OrthancService
    
    # Search in database first
    study = OrthancStudy.query.filter_by(accession_number=accession_number).first()
    
    if study:
        study_dict = study.to_dict()
        
        # Add viewer URL
        if study.orthanc_id:
            study_dict['viewer_url'] = OrthancService.get_viewer_url(study.orthanc_id)
        
        # Add worklist link if exists
        link = StudyWorklistLink.query.filter_by(orthanc_study_id=study.id).first()
        if link:
            study_dict['worklist'] = link.worklist.to_dict()
            study_dict['link'] = link.to_dict()
        
        return jsonify({
            'success': True,
            'data': study_dict
        })
    
    # If not in database, search in Orthanc
    orthanc_study = OrthancService.get_study_by_accession(accession_number)
    
    if orthanc_study:
        tags = OrthancService.extract_dicom_tags(orthanc_study)
        tags['viewer_url'] = OrthancService.get_viewer_url(orthanc_study['ID'])
        tags['in_database'] = False
        
        return jsonify({
            'success': True,
            'data': tags
        })
    
    return jsonify({
        'success': False,
        'message': 'Study not found'
    }), 404


@api_bp.route('/studies/link', methods=['POST'])
@require_auth
def manual_link_study():
    """
    Manually link a study to a worklist
    ---
    tags:
      - Studies
      - Orthanc
    parameters:
      - name: body
        in: body
        required: true
        schema:
          type: object
          required:
            - study_id
            - worklist_id
          properties:
            study_id:
              type: integer
              description: OrthancStudy ID
            worklist_id:
              type: integer
              description: Worklist ID
            notes:
              type: string
              description: Optional notes
    responses:
      201:
        description: Link created
      400:
        description: Validation error
      404:
        description: Study or worklist not found
    """
    from app.models import User
    from app.services.study_matching_service import StudyMatchingService
    
    data = request.get_json()
    
    if not data.get('study_id') or not data.get('worklist_id'):
        return jsonify({
            'success': False,
            'message': 'study_id and worklist_id are required'
        }), 400
    
    # Get current user (from basic auth)
    auth = request.authorization
    user = User.query.filter_by(username=auth.username).first() if auth else None
    user_id = user.id if user else None
    
    link = StudyMatchingService.manual_link(
        study_id=data['study_id'],
        worklist_id=data['worklist_id'],
        user_id=user_id,
        notes=data.get('notes')
    )
    
    if not link:
        return jsonify({
            'success': False,
            'message': 'Study or worklist not found'
        }), 404
    
    return jsonify({
        'success': True,
        'message': 'Study linked to worklist successfully',
        'data': link.to_dict()
    }), 201


@api_bp.route('/orthanc/webhook', methods=['POST'])
def orthanc_webhook():
    """
    Webhook endpoint for Orthanc (called when new study arrives)
    ---
    tags:
      - Orthanc
      - Webhooks
    parameters:
      - name: body
        in: body
        required: true
        schema:
          type: object
          properties:
            event:
              type: string
            study_instance_uid:
              type: string
            orthanc_id:
              type: string
            accession_number:
              type: string
            patient_id:
              type: string
            patient_name:
              type: string
            study_date:
              type: string
            study_time:
              type: string
            modality:
              type: string
            study_description:
              type: string
    responses:
      200:
        description: Webhook processed
    """
    from app.services.orthanc_service import OrthancService
    from app.services.study_matching_service import StudyMatchingService
    import threading

    def process_study_async(app_context, orthanc_id, data):
        with app_context:
            try:
                # Get full study details from Orthanc
                study_details = OrthancService.get_study_details(orthanc_id)
                if not study_details:
                    print(f"DEBUG: Async - Cannot fetch study {orthanc_id} from Orthanc")
                    return
                
                # Extract DICOM tags
                study_metadata = OrthancService.extract_dicom_tags(study_details)
                print(f"DEBUG: Async - Extracted metadata: {study_metadata}")
                
                # Process and try to match
                result = StudyMatchingService.process_new_study(orthanc_id, study_metadata)
                print(f"DEBUG: Async - Study processing result: {result}")
            except Exception as e:
                print(f"ERROR in async study processing: {e}")
                import traceback
                traceback.print_exc()

    try:
        data = request.get_json()
        print(f"DEBUG: Orthanc Webhook received data: {data}")
        
        if not data:
            return jsonify({'success': False, 'message': 'No data provided'}), 400
        
        orthanc_id = data.get('orthanc_id')
        
        if not orthanc_id:
            return jsonify({'success': False, 'message': 'orthanc_id is required'}), 400
        
        # Start background thread to avoid deadlock with Orthanc
        from flask import current_app
        thread = threading.Thread(
            target=process_study_async,
            args=(current_app._get_current_object().app_context(), orthanc_id, data)
        )
        thread.start()
        
        return jsonify({
            'success': True,
            'message': 'Webhook received and processing in background'
        })
    except Exception as e:
        print(f"ERROR in orthanc_webhook: {e}")
        import traceback
        traceback.print_exc()
        return jsonify({'success': False, 'message': str(e)}), 500


@api_bp.route('/studies/unmatched', methods=['GET'])
def get_unmatched_studies():
    """
    Get list of unmatched studies
    ---
    tags:
      - Studies
      - Orthanc
    parameters:
      - name: limit
        in: query
        type: integer
        default: 50
      - name: search
        in: query
        type: string
        description: Search by patient ID, patient name, or accession number
    responses:
      200:
        description: List of unmatched studies
    """
    from app.models import OrthancStudy
    from app.services.orthanc_service import OrthancService
    
    limit = request.args.get('limit', 50, type=int)
    start_date_str = request.args.get('start_date')
    end_date_str = request.args.get('end_date')
    search_term = request.args.get('search')
    
    query = OrthancStudy.query.filter_by(match_status='UNMATCHED')
    
    if start_date_str:
        try:
            start_date = datetime.strptime(start_date_str, '%Y-%m-%d').date()
            query = query.filter(OrthancStudy.study_date >= start_date)
        except ValueError:
            pass
            
    if end_date_str:
        try:
            end_date = datetime.strptime(end_date_str, '%Y-%m-%d').date()
            query = query.filter(OrthancStudy.study_date <= end_date)
        except ValueError:
            pass
    
    # Search filter
    if search_term:
        search_pattern = f"%{search_term}%"
        query = query.filter(
            db.or_(
                OrthancStudy.patient_id.ilike(search_pattern),
                OrthancStudy.patient_name.ilike(search_pattern),
                OrthancStudy.accession_number.ilike(search_pattern)
            )
        )
            
    studies = query.order_by(
        OrthancStudy.received_at.desc()
    ).limit(limit).all()
    
    studies_data = []
    for study in studies:
        study_dict = study.to_dict()
        if study.orthanc_id:
            study_dict['viewer_url'] = OrthancService.get_viewer_url(study.orthanc_id)
        studies_data.append(study_dict)
    
    return jsonify({
        'success': True,
        'data': studies_data,
        'total': len(studies_data)
    })


@api_bp.route('/worklists/<int:id>/barcode', methods=['GET'])
def get_worklist_barcode(id):
    """
    Get barcode/QR code for a worklist
    ---
    tags:
      - Worklists
      - Barcode
    parameters:
      - name: id
        in: path
        type: integer
        required: true
      - name: format
        in: query
        type: string
        enum: [qr, barcode, both]
        default: qr
      - name: size
        in: query
        type: integer
        default: 200
        description: QR code size in pixels
    responses:
      200:
        description: Barcode image(s) in base64
      404:
        description: Worklist not found
    """
    from app.services.barcode_service import BarcodeService
    
    worklist = Worklist.query.get_or_404(id)
    
    format_type = request.args.get('format', 'qr')
    size = request.args.get('size', 200, type=int)
    print_mode = request.args.get('print', 'false').lower() == 'true'
    
    if print_mode:
        # Generate data for printing (using code128/linear barcode by default for labels usually)
        # But we can use QR if specified. Let's use what BarcodeService generates.
        barcode_image = BarcodeService.generate_worklist_barcode(worklist)
        barcode_data = BarcodeService.get_barcode_data(worklist)
        
        # Prepare template data
        data = barcode_data.copy()
        data['barcode_image'] = barcode_image
        
        return render_template('barcode_print.html', data=data)
    
    if format_type == 'qr':
        qr_code = BarcodeService.generate_worklist_qr(worklist, size)
        return jsonify({
            'success': True,
            'data': {
                'qr_code': qr_code,
                'barcode_data': BarcodeService.get_barcode_data(worklist)
            }
        })
    elif format_type == 'barcode':
        barcode = BarcodeService.generate_worklist_barcode(worklist)
        return jsonify({
            'success': True,
            'data': {
                'barcode': barcode,
                'accession_number': worklist.accession_number
            }
        })
    else:  # both
        result = BarcodeService.generate_both(worklist, size)
        return jsonify({
            'success': True,
            'data': result
        })


# ==================== DICOM ROUTER ENDPOINTS ====================

@api_bp.route('/router/studies', methods=['GET'])
@require_auth
def get_studies_for_router():
    """
    Get studies filtered by accession number prefix for DICOM router
    ---
    tags:
      - DICOM Router
    parameters:
      - name: prefix
        in: query
        type: string
        default: PR
        description: Accession number prefix filter
      - name: date_from
        in: query
        type: string
        description: Start date (YYYY-MM-DD)
      - name: date_to
        in: query
        type: string
        description: End date (YYYY-MM-DD)
    responses:
      200:
        description: List of studies
    """
    from app.services.orthanc_service import OrthancService
    
    prefix = request.args.get('prefix', '')
    date_from = request.args.get('date_from')
    date_to = request.args.get('date_to')
    
    studies = OrthancService.get_studies_with_filter(prefix, date_from, date_to)
    
    return jsonify({
        'success': True,
        'data': studies,
        'total': len(studies),
        'filter': {
            'filter_text': prefix,
            'date_from': date_from,
            'date_to': date_to
        }
    })


@api_bp.route('/router/send', methods=['POST'])
@require_auth
def send_studies_to_router():
    """
    Send studies to DICOM router
    ---
    tags:
      - DICOM Router
    parameters:
      - name: body
        in: body
        required: true
        schema:
          type: object
          required:
            - study_ids
            - router_aet
          properties:
            study_ids:
              type: array
              items:
                type: string
              description: List of Orthanc study IDs
            router_aet:
              type: string
              description: DICOM router AE Title
            accession_prefix:
              type: string
              description: Optional accession number prefix filter
    responses:
      200:
        description: Send result
    """
    from app.services.orthanc_service import OrthancService
    
    data = request.get_json()
    
    if not data or 'study_ids' not in data or 'router_aet' not in data:
        return jsonify({
            'success': False,
            'message': 'study_ids and router_aet are required'
        }), 400
    
    study_ids = data['study_ids']
    router_aet = data['router_aet']
    accession_prefix = data.get('accession_prefix')
    
    if not isinstance(study_ids, list) or len(study_ids) == 0:
        return jsonify({
            'success': False,
            'message': 'study_ids must be a non-empty array'
        }), 400
    
    result = OrthancService.send_studies_to_router(
        study_ids=study_ids,
        router_aet=router_aet,
        accession_prefix=accession_prefix
    )
    
    return jsonify(result)


@api_bp.route('/router/modalities', methods=['GET'])
def get_router_modalities():
    """
    Get list of configured DICOM modalities
    ---
    tags:
      - DICOM Router
    responses:
      200:
        description: List of modalities
    """
    from app.services.orthanc_service import OrthancService
    
    modalities = OrthancService.get_modalities()
    
    return jsonify({
        'success': True,
        'data': modalities,
        'total': len(modalities)
    })


# ==================== QUERY/RETRIEVE (TRANSFER) ENDPOINTS ====================

@api_bp.route('/orthanc/transfer/query', methods=['GET'])
def query_remote_modality():
    """
    Query remote modality (C-FIND)
    ---
    tags:
      - Transfer
    parameters:
      - name: modality
        in: query
        required: true
        type: string
      - name: patient_id
        in: query
        type: string
      - name: patient_name
        in: query
        type: string
      - name: accession_number
        in: query
        type: string
      - name: start_date
        in: query
        type: string
        description: Start date YYYYMMDD
      - name: end_date
        in: query
        type: string
        description: End date YYYYMMDD
      - name: study_date
        in: query
        type: string
        description: Single date YYYYMMDD (deprecated, use start_date/end_date)
    """
    from app.services.orthanc_service import OrthancService
    
    modality = request.args.get('modality')
    patient_id = request.args.get('patient_id', '')
    patient_name = request.args.get('patient_name', '')
    accession_number = request.args.get('accession_number', '')
    
    # Support both old single date and new date range
    study_date = request.args.get('study_date', '')
    start_date = request.args.get('start_date', '')
    end_date = request.args.get('end_date', '')
    
    if not modality:
        return jsonify({'success': False, 'message': 'Modality is required'}), 400

    query = {}
    if patient_id: query['PatientID'] = f"*{patient_id}*"
    if patient_name: query['PatientName'] = f"*{patient_name}*"
    if accession_number: query['AccessionNumber'] = accession_number
    
    # Handle date filtering
    if start_date and end_date:
        # Date range: YYYYMMDD-YYYYMMDD
        query['StudyDate'] = f"{start_date}-{end_date}"
    elif start_date:
        # From start_date onwards
        query['StudyDate'] = f"{start_date}-"
    elif end_date:
        # Up to end_date
        query['StudyDate'] = f"-{end_date}"
    elif study_date:
        # Single date (backward compatibility)
        query['StudyDate'] = study_date
    
    # Require at least one filter if not searching purely by date
    if not query:
        pass  # Optional: prevent full scan

    try:
        results = OrthancService.query_remote_modality(modality, query)
        return jsonify({
            'success': True,
            'data': results,
            'total': len(results)
        })
    except Exception as e:
        return jsonify({'success': False, 'message': str(e)}), 500

@api_bp.route('/orthanc/transfer/retrieve', methods=['POST'])
def retrieve_remote_study():
    """
    Retrieve study from remote modality (C-MOVE)
    ---
    tags:
      - Transfer
    """
    from app.services.orthanc_service import OrthancService
    
    data = request.get_json()
    modality = data.get('modality')
    study_uid = data.get('study_instance_uid')
    
    if not modality or not study_uid:
        return jsonify({'success': False, 'message': 'modality and study_instance_uid required'}), 400
        
    try:
        result = OrthancService.retrieve_remote_study(modality, study_uid)
        
        # Orthanc /move returns a job info usually
        if result and 'ID' in result:
            return jsonify({'success': True, 'message': 'Transfer started', 'job_id': result['ID']})
        elif result and 'Description' in result: 
             return jsonify({'success': False, 'message': f"Error: {result.get('Description')}"}, 500)
        else:
            return jsonify({'success': True, 'data': result})
    except Exception as e:
        return jsonify({'success': False, 'message': str(e)}), 500


@api_bp.route('/orthanc/transfer/test-connection', methods=['POST'])
def test_orthanc_connection():
    """
    Test DICOM connection to remote modality (C-ECHO)
    ---
    tags:
      - Transfer
    parameters:
      - name: body
        in: body
        required: true
        schema:
          type: object
          required:
            - modality
          properties:
            modality:
              type: string
              description: Modality AE Title to test
    responses:
      200:
        description: Connection test result
    """
    from app.services.orthanc_service import OrthancService
    
    data = request.get_json()
    modality = data.get('modality')
    
    if not modality:
        return jsonify({'success': False, 'message': 'Modality is required'}), 400
    
    try:
        # Call Orthanc echo endpoint
        response = OrthancService._make_request(
            f'/modalities/{modality}/echo',
            method='POST'
        )
        
        return jsonify({
            'success': response is not None,
            'message': 'Connection successful! DICOM C-ECHO OK.' if response is not None else 'Connection failed',
            'data': response
        })
    except Exception as e:
        error_msg = str(e)
        troubleshooting = []
        
        # Provide helpful troubleshooting tips based on error
        if 'Connection refused' in error_msg or 'connection to server' in error_msg.lower():
            troubleshooting = [
                'Check if remote PACS is running',
                'If using Docker, use gateway IP (172.17.0.1) instead of localhost',
                'Verify firewall settings allow DICOM traffic',
                'Check if port is correct (usually 4242 or 104)',
                'Verify AE Title matches remote PACS configuration'
            ]
        elif 'Unknown host' in error_msg or 'host.docker.internal' in error_msg:
            troubleshooting = [
                'Use Docker gateway IP: 172.17.0.1',
                'Check: ip addr show docker0 | grep inet',
                'Update orthanc.json with correct IP'
            ]
        elif 'timeout' in error_msg.lower():
            troubleshooting = [
                'Network timeout - check firewall',
                'Verify remote PACS is accessible',
                'Try increasing timeout settings'
            ]
        
        return jsonify({
            'success': False,
            'message': f'Connection failed: {error_msg}',
            'troubleshooting': troubleshooting
        }), 500


@api_bp.route('/orthanc/transfer/statistics', methods=['GET'])
def get_transfer_statistics():
    """
    Get statistics from local and optionally remote Orthanc
    ---
    tags:
      - Transfer
    parameters:
      - name: modality
        in: query
        type: string
        description: Optional remote modality to compare
    responses:
      200:
        description: Statistics retrieved
    """
    from app.services.orthanc_service import OrthancService
    
    modality = request.args.get('modality')
    
    # Get local statistics
    local_stats = OrthancService._make_request('/statistics')
    
    result = {
        'success': True,
        'local': local_stats,
        'message': 'Statistics retrieved'
    }
    
    # Note: Remote statistics not always available via DICOM
    # Would need REST API access to remote Orthanc
    
    return jsonify(result)


@api_bp.route('/orthanc/transfer/progress', methods=['GET'])
def get_transfer_progress():
    """
    Monitor ongoing transfer progress by checking Orthanc jobs
    ---
    tags:
      - Transfer
    responses:
      200:
        description: Active transfer jobs
    """
    from app.services.orthanc_service import OrthancService
    
    try:
        jobs = OrthancService._make_request('/jobs')
        
        if not jobs:
            return jsonify({
                'success': True,
                'transfers': [],
                'message': 'No active transfers'
            })
        
        active_transfers = []
        for job_id in jobs:
            job_info = OrthancService._make_request(f'/jobs/{job_id}')
            if job_info and job_info.get('Type') in ['DicomModalityStore', 'ResourceModification']:
                active_transfers.append({
                    'id': job_id,
                    'type': job_info.get('Type'),
                    'state': job_info.get('State'),
                    'progress': job_info.get('Progress', 0),
                    'content': job_info.get('Content', {}),
                    'creation_time': job_info.get('CreationTime'),
                    'completion_time': job_info.get('CompletionTime')
                })
        
        return jsonify({
            'success': True,
            'transfers': active_transfers,
            'total': len(active_transfers)
        })
    except Exception as e:
        return jsonify({
            'success': False,
            'message': str(e)
        }), 500


# ==================== AI ANALYSIS ENDPOINTS ====================

@api_bp.route('/ai/analyze/<study_instance_uid>', methods=['POST'])
@require_auth
def analyze_study(study_instance_uid):
    """
    Trigger AI analysis for a study
    ---
    tags:
      - AI Analysis
    parameters:
      - name: study_instance_uid
        in: path
        type: string
        required: true
    responses:
      200:
        description: Analysis started/completed
      404:
        description: Study not found
    """
    from app.services.ai_service import AIService
    
    try:
        analysis = AIService.analyze_study(study_instance_uid)
        return jsonify({
            'success': True,
            'message': 'AI Analysis completed successfully',
            'data': analysis.to_dict()
        })
    except ValueError as e:
        return jsonify({'success': False, 'message': str(e)}), 404
    except Exception as e:
        import traceback
        traceback.print_exc()
        return jsonify({'success': False, 'message': str(e)}), 500


@api_bp.route('/ai/results/<study_instance_uid>', methods=['GET'])
@require_auth
def get_analysis_results(study_instance_uid):
    """
    Get AI analysis results for a study
    ---
    tags:
      - AI Analysis
    parameters:
      - name: study_instance_uid
        in: path
        type: string
        required: true
    responses:
      200:
        description: Analysis results
      404:
        description: Analysis not found
    """
    from app.models import StudyAnalysis
    
    analysis = StudyAnalysis.query.filter_by(study_instance_uid=study_instance_uid).first()
    if not analysis:
        return jsonify({'success': False, 'message': 'Analysis not found'}), 404
        
    return jsonify({
        'success': True,
        'data': analysis.to_dict()
    })


@api_bp.route('/studies/<study_instance_uid>/instance-preview', methods=['GET'])
@require_auth
def get_study_preview(study_instance_uid):
    """
    Get preview image for the first instance of a study
    ---
    tags:
      - Studies
    parameters:
      - name: study_instance_uid
        in: path
        type: string
        required: true
    responses:
      200:
        description: Image file (PNG/JPEG)
      404:
        description: Study or instance not found
    """
    import requests
    from flask import Response
    from app.services.orthanc_service import OrthancService
    
    try:
        # 1. Find study in Orthanc
        find_payload = {
                'Level': 'Study',
                'Query': {'StudyInstanceUID': study_instance_uid}
        }
        lookup_resp = OrthancService._make_request('/tools/find', method='POST', data=find_payload)
        
        if not lookup_resp or len(lookup_resp) == 0:
             return jsonify({'success': False, 'message': 'Study not found in Orthanc'}), 404
        
        orthanc_study_id = lookup_resp[0]
        
        # 2. Get first instance
        study_meta = OrthancService.get_study_details(orthanc_study_id)
        if not study_meta or 'Series' not in study_meta or not study_meta['Series']:
             return jsonify({'success': False, 'message': 'No series found'}), 404
             
        first_series_id = study_meta['Series'][0]
        series_meta = OrthancService._make_request(f'/series/{first_series_id}')
        if not series_meta or 'Instances' not in series_meta or not series_meta['Instances']:
             return jsonify({'success': False, 'message': 'No instances found'}), 404
             
        first_instance_id = series_meta['Instances'][0]
        
        # 3. Stream preview image from Orthanc
        # /instances/{id}/preview (returns PNG) or /rendered
        config = OrthancService._get_orthanc_config()
        orthanc_url = config['url']
        auth = (config['username'], config['password'])
        
        preview_url = f"{orthanc_url}/instances/{first_instance_id}/preview"
        
        # stream=True to pass data through without loading all in memory
        req = requests.get(preview_url, auth=auth, stream=True)
        
        if req.status_code != 200:
             return jsonify({'success': False, 'message': 'Could not fetch preview'}), 404
             
        return Response(req.iter_content(chunk_size=1024), content_type=req.headers['Content-Type'])

    except Exception as e:
        return jsonify({'success': False, 'message': str(e)}), 500


@api_bp.route('/ai/verify', methods=['POST'])
@require_auth
def verify_ai_report():
    """
    Verify/Correct AI Report (Feedback Loop)
    ---
    tags:
      - AI Analysis
    parameters:
      - name: body
        in: body
        required: true
        schema:
          type: object
          required:
            - study_instance_uid
            - original_report
            - corrected_report
          properties:
            study_instance_uid:
              type: string
            original_report:
              type: string
            corrected_report:
              type: string
    responses:
      201:
        description: Verification saved
    """
    data = request.get_json()
    
    if not all(k in data for k in ('study_instance_uid', 'original_report', 'corrected_report')):
        return jsonify({'success': False, 'message': 'Missing required fields'}), 400
    
    from app.models import VerifiedReport
    from flask_login import current_user
    
    # Check if already verified? Maybe just add new entry for history
    report = VerifiedReport(
        study_instance_uid=data['study_instance_uid'],
        original_report=data['original_report'],
        corrected_report=data['corrected_report'],
        verified_by_id=current_user.id if hasattr(current_user, 'id') else None
    )
    
    db.session.add(report)
    db.session.commit()
    
    return jsonify({'success': True, 'message': 'Feedback saved successfully. AI will learn from this in the future.'}), 201

# ==================== DICOM ROUTER LOGS ====================

@api_bp.route('/dicom-router/logs', methods=['GET'])
def get_dicom_router_logs():
    """
    Get DICOM Router container logs
    ---
    tags:
      - DICOM Router
    parameters:
      - name: lines
        in: query
        type: integer
        default: 50
        description: Number of log lines to retrieve
    responses:
      200:
        description: DICOM Router container logs
      500:
        description: Cannot connect to Docker socket
    """
    import socket
    import struct

    lines = request.args.get('lines', 50, type=int)
    
    try:
        sock = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
        sock.connect("/var/run/docker.sock")
        request_str = f"GET /containers/dicom-router/logs?stdout=1&stderr=1&tail={lines} HTTP/1.1\r\nHost: localhost\r\nConnection: close\r\n\r\n"
        sock.sendall(request_str.encode())
        
        response = b""
        while True:
            data = sock.recv(4096)
            if not data: break
            response += data
        sock.close()
        
        header_end = response.find(b"\r\n\r\n")
        if header_end != -1:
            headers = response[:header_end].decode('utf-8', errors='ignore')
            body = response[header_end+4:]
            
            # Check for non-200 status
            first_line = headers.split('\r\n')[0]
            if " 200 " not in first_line:
                error_msg = body.decode('utf-8', errors='replace').strip()
                return jsonify({'success': False, 'message': f'Docker Error: {first_line} - {error_msg}'}), 500
            
            # Handle Chunked Transfer Encoding
            if "Transfer-Encoding: chunked" in headers or "transfer-encoding: chunked" in headers.lower():
                decoded_body = b""
                pos = 0
                while pos < len(body):
                    # Find the end of the size line
                    rn = body.find(b"\r\n", pos)
                    if rn == -1: break
                    
                    try:
                        size_hex = body[pos:rn]
                        chunk_size = int(size_hex, 16)
                    except ValueError:
                        break
                        
                    if chunk_size == 0: break
                    
                    start_data = rn + 2
                    end_data = start_data + chunk_size
                    
                    if end_data > len(body): break
                    
                    decoded_body += body[start_data:end_data]
                    pos = end_data + 2
                
                body = decoded_body

            logs = []
            i = 0
            while i < len(body):
                if i + 8 > len(body): break
                payload_size = struct.unpack('>I', body[i+4:i+8])[0]
                start = i + 8
                end = start + payload_size
                if end > len(body): break
                line = body[start:end].decode('utf-8', errors='replace').strip()
                if line:
                    logs.append(line)
                i = end
            
            # Return last N lines
            # If we requested 50 lines, Docker might return more or less frames depending on size
            # But since we filtered, we should probably return all we got or slice?
            # The original code asked for 'lines' via tail parameter.
            # Docker tail applies to frames. So we likely got 'lines' frames.
            # But the filter might reduce count.
            # Let's just return what we have.

            # We can just return 'lines' requested or trim.
            return jsonify({'success': True, 'logs': logs[-lines:], 'total': len(logs)})
            
        return jsonify({'success': True, 'logs': [], 'total': 0})

    except Exception as e:
        return jsonify({'success': False, 'message': f'Error reading logs: {str(e)}'}), 500

# ==================== AUTO-SYNC UNMATCHED STUDIES ====================

@api_bp.route('/studies/auto-sync', methods=['POST'])
def auto_sync_studies():
    """
    Auto-sync unmatched studies with worklists based on patient_id and date
    ---
    tags:
      - Studies
    responses:
      200:
        description: Sync completed with matched/skipped counts
      500:
        description: Internal server error
    """
    try:
        from app.models import OrthancStudy, Worklist
        from sqlalchemy import and_
        from datetime import datetime
        
        # Get all unmatched studies
        unmatched_studies = OrthancStudy.query.filter(
            (OrthancStudy.match_status == 'UNMATCHED') | (OrthancStudy.match_status.is_(None))
        ).all()
        
        matched_count = 0
        skipped_count = 0
        errors = []
        details = []
        
        for study in unmatched_studies:
            try:
                # Skip if no patient_id or study_date
                if not study.patient_id or not study.study_date:
                    skipped_count += 1
                    details.append({
                        'study_id': study.id,
                        'patient_id': study.patient_id,
                        'status': 'skipped',
                        'reason': 'Missing patient_id or study_date'
                    })
                    continue
                
                # study_date is already a Date object in the database
                study_date_obj = study.study_date
                
                # Find matching worklists
                matching_worklists = Worklist.query.join(Worklist.patient).filter(
                    and_(
                        Worklist.patient.has(patient_id=study.patient_id),
                        Worklist.scheduled_date == study_date_obj,
                        Worklist.sync_status != 'SYNCED'  # Not already linked
                    )
                ).all()
                
                if len(matching_worklists) == 0:
                    skipped_count += 1
                    details.append({
                        'study_id': study.id,
                        'patient_id': study.patient_id,
                        'status': 'skipped',
                        'reason': 'No matching worklist found'
                    })
                elif len(matching_worklists) > 1:
                    skipped_count += 1
                    details.append({
                        'study_id': study.id,
                        'patient_id': study.patient_id,
                        'status': 'skipped',
                        'reason': f'Multiple matches ({len(matching_worklists)}) - needs manual selection'
                    })
                else:
                    # Exactly 1 match - auto-link
                    worklist = matching_worklists[0]
                    from app.services.study_matching_service import StudyMatchingService
                    
                    StudyMatchingService.link_study_to_worklist(
                        orthanc_study=study,
                        worklist=worklist,
                        link_method='AUTO',
                        confidence_score=0.9
                    )
                    
                    matched_count += 1
                    details.append({
                        'study_id': study.id,
                        'patient_id': study.patient_id,
                        'worklist_id': worklist.id,
                        'accession_number': worklist.accession_number,
                        'status': 'matched'
                    })
                    
            except Exception as e:
                errors.append({
                    'study_id': study.id,
                    'error': str(e)
                })
        
        # Commit all changes
        if matched_count > 0:
            db.session.commit()
        
        return jsonify({
            'success': True,
            'matched': matched_count,
            'skipped': skipped_count,
            'errors': errors,
            'total_processed': len(unmatched_studies),
            'details': details[:20]  # Limit details to first 20
        })


    except Exception as e:
        db.session.rollback()
        return jsonify({
            'success': False,
            'message': f'Auto-sync failed: {str(e)}'
        }), 500



@api_bp.route('/studies/sync-from-orthanc', methods=['POST'])
@require_auth
def sync_from_orthanc():
    """
    Manually sync/fetch recent studies from Orthanc
    ---
    tags:
      - Studies
    responses:
      200:
        description: Sync results
    """
    from app.services.orthanc_service import OrthancService
    from app.services.study_matching_service import StudyMatchingService
    from app.models import OrthancStudy
    from datetime import datetime, timedelta
    
    # Defaults to last 2 days to catch missing webhooks if no date provided
    days = request.json.get('days', 2)
    start_date_str = request.json.get('start_date')
    end_date_str = request.json.get('end_date')
    
    today = datetime.now()
    dates_to_sync = []
    
    if start_date_str and end_date_str:
        try:
            start_date = datetime.strptime(start_date_str, '%Y-%m-%d')
            end_date = datetime.strptime(end_date_str, '%Y-%m-%d')
            
            delta = end_date - start_date
            for i in range(delta.days + 1):
                day = start_date + timedelta(days=i)
                dates_to_sync.append(day.strftime('%Y%m%d'))
                
        except ValueError as e:
            return jsonify({'success': False, 'message': f'Invalid date format: {str(e)}'}), 400
    else:
        # Default behavior: Last N days
        for i in range(days):
            date_query = (today - timedelta(days=i)).strftime('%Y%m%d')
            dates_to_sync.append(date_query)
    
    imported_count = 0
    updated_count = 0
    errors = []
    
    try:
        # We'll search day by day to use the filter effectively
        for date_query in dates_to_sync:
            # print(f"Syncing from Orthanc for date: {date_query}")
            
            studies = OrthancService.search_studies(study_date=date_query)
            
            for study_data in studies:
                try:
                    # Extract tags
                    tags = OrthancService.extract_dicom_tags(study_data)
                    study_instance_uid = tags.get('study_instance_uid')
                    
                    if not study_instance_uid:
                        continue
                        
                    # Check if exists
                    existing = OrthancStudy.query.filter_by(study_instance_uid=study_instance_uid).first()
                    
                    if not existing:
                        # Process as new
                        orthanc_id = study_data.get('ID')
                        StudyMatchingService.process_new_study(orthanc_id, tags)
                        imported_count += 1
                        
                except Exception as e:
                    errors.append(str(e))
                    
        return jsonify({
            'success': True,
            'message': f"Synced {imported_count} new studies from Orthanc.",
            'imported': imported_count,
            'errors': errors
        })
        
    except Exception as e:
        return jsonify({
            'success': False,
            'message': str(e)
        }), 500


# ==================== HOSPITAL SETTINGS ENDPOINTS ====================

@api_bp.route('/settings/hospital', methods=['GET'])
@require_auth
def get_hospital_settings():
    """
    Get hospital settings for watermark configuration.
    ---
    tags:
      - Settings
    responses:
      200:
        description: Hospital settings
    """
    from app.models import HospitalSettings
    
    settings = {
        'watermark_enabled': HospitalSettings.get('watermark_enabled', 'false') == 'true',
        'hospital_name': HospitalSettings.get('hospital_name', ''),
        'hospital_logo_filename': HospitalSettings.get('hospital_logo_filename'),
        'whatsapp_url': HospitalSettings.get('whatsapp_url', ''),
        'whatsapp_device_id': HospitalSettings.get('whatsapp_device_id', ''),
        'whatsapp_username': HospitalSettings.get('whatsapp_username', ''),
        'whatsapp_password': HospitalSettings.get('whatsapp_password', ''),
        'whatsapp_auto_notify': HospitalSettings.get('whatsapp_auto_notify', 'false') == 'true',
        'whatsapp_group_id': HospitalSettings.get('whatsapp_group_id', '')
    }
    
    return jsonify(settings)


@api_bp.route('/settings/hospital', methods=['POST'])
@require_auth
def update_hospital_settings():
    """
    Update hospital settings.
    ---
    tags:
      - Settings
    parameters:
      - name: body
        in: body
        required: true
        schema:
          type: object
          properties:
            watermark_enabled:
              type: boolean
            hospital_name:
              type: string
    responses:
      200:
        description: Settings updated successfully
    """
    from app.models import HospitalSettings
    
    data = request.json
    
    if 'watermark_enabled' in data:
        HospitalSettings.set('watermark_enabled', 'true' if data['watermark_enabled'] else 'false')
    
    if 'hospital_name' in data:
        HospitalSettings.set('hospital_name', data['hospital_name'])
    
    if 'whatsapp_url' in data:
        HospitalSettings.set('whatsapp_url', data['whatsapp_url'])
    
    if 'whatsapp_device_id' in data:
        HospitalSettings.set('whatsapp_device_id', data['whatsapp_device_id'])
    
    if 'whatsapp_username' in data:
        HospitalSettings.set('whatsapp_username', data['whatsapp_username'])
    
    if 'whatsapp_password' in data:
        HospitalSettings.set('whatsapp_password', data['whatsapp_password'])
    
    if 'whatsapp_auto_notify' in data:
        HospitalSettings.set('whatsapp_auto_notify', 'true' if data['whatsapp_auto_notify'] else 'false')
    
    if 'whatsapp_group_id' in data:
        HospitalSettings.set('whatsapp_group_id', data['whatsapp_group_id'])
    
    return jsonify({'success': True, 'message': 'Settings updated successfully'})


@api_bp.route('/settings/hospital/logo', methods=['POST'])
@require_auth
def upload_hospital_logo():
    """
    Upload hospital logo for watermark.
    ---
    tags:
      - Settings
    consumes:
      - multipart/form-data
    parameters:
      - name: logo
        in: formData
        type: file
        required: true
        description: Logo image file (PNG/JPEG)
    responses:
      200:
        description: Logo uploaded successfully
      400:
        description: No file provided or invalid file
    """
    from app.models import HospitalSettings
    import os
    from flask import current_app
    
    if 'logo' not in request.files:
        return jsonify({'error': 'No logo file provided'}), 400
    
    file = request.files['logo']
    if file.filename == '':
        return jsonify({'error': 'No selected file'}), 400
    
    # Validate file extension
    allowed_extensions = {'png', 'jpg', 'jpeg'}
    if not ('.' in file.filename and file.filename.rsplit('.', 1)[1].lower() in allowed_extensions):
        return jsonify({'error': 'Invalid file type. Only PNG and JPEG allowed'}), 400
    
    # Save to static/uploads
    filename = 'hospital_logo.png'
    upload_folder = os.path.join(current_app.root_path, 'static', 'uploads')
    os.makedirs(upload_folder, exist_ok=True)
    
    filepath = os.path.join(upload_folder, filename)
    file.save(filepath)
    
    # Update setting
    HospitalSettings.set('hospital_logo_filename', filename)
    
    return jsonify({
        'success': True,
        'message': 'Logo uploaded successfully',
        'filename': filename
    })


# ==================== INTERNAL WEBHOOKS ====================

@api_bp.route('/internal/orthanc/on-stored', methods=['POST'])
def orthanc_on_stored():
    """
    Internal webhook called by Orthanc Lua script when an instance is stored
    ---
    tags:
      - Webhooks
    parameters:
      - name: body
        in: body
        required: true
        schema:
          type: object
          required:
            - ID
          properties:
            ID:
              type: string
              description: Orthanc instance ID
    responses:
      200:
        description: Instance processing started
      400:
        description: No ID provided
    """
    from app.services.whatsapp_service import WhatsAppService
    import threading
    
    data = request.get_json()
    instance_id = data.get('ID')
    
    print(f"DEBUG: Internal webhook received instance ID: {instance_id}", flush=True)
    
    if not instance_id:
        print("DEBUG: No instance ID in request", flush=True)
        return jsonify({'success': False, 'message': 'No ID provided'}), 400
        
    def process_instance_async(app_context, instance_id):
        with app_context:
            try:
                # We offload this to a service.
                result = WhatsAppService.process_new_instance(instance_id)
                print(f"DEBUG: Async WhatsApp notification result: {result}", flush=True)
            except Exception as e:
                print(f"ERROR in async instance processing: {e}", flush=True)
                import traceback
                traceback.print_exc()

    # Start background thread to avoid deadlock with Orthanc
    from flask import current_app
    thread = threading.Thread(
        target=process_instance_async,
        args=(current_app._get_current_object().app_context(), instance_id)
    )
    thread.start()
    
    return jsonify({
        'success': True,
        'message': 'Instance received and processing in background'
    })

