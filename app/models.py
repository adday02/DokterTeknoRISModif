"""Database models for the RIS application."""
from datetime import datetime
from werkzeug.security import generate_password_hash, check_password_hash
from flask_login import UserMixin
from app import db


class User(UserMixin, db.Model):
    """User model for dashboard authentication."""
    __tablename__ = 'users'
    
    id = db.Column(db.Integer, primary_key=True)
    username = db.Column(db.String(64), unique=True, nullable=False, index=True)
    email = db.Column(db.String(120), unique=True, nullable=True)
    password_hash = db.Column(db.String(256), nullable=False)
    full_name = db.Column(db.String(100), nullable=True)
    role = db.Column(db.String(20), default='operator')  # admin, operator
    menu_permissions = db.Column(db.JSON, nullable=True)  # List of allowed menu codes
    is_active = db.Column(db.Boolean, default=True)
    created_at = db.Column(db.DateTime, default=datetime.utcnow)
    last_login = db.Column(db.DateTime, nullable=True)
    
    def set_password(self, password):
        """Set password hash."""
        self.password_hash = generate_password_hash(password)
    
    def check_password(self, password):
        """Check password against hash."""
        return check_password_hash(self.password_hash, password)
    
    def to_dict(self):
        """Convert model to dictionary."""
        return {
            'id': self.id,
            'username': self.username,
            'email': self.email,
            'full_name': self.full_name,
            'role': self.role,
            'is_active': self.is_active,
            'created_at': self.created_at.isoformat() if self.created_at else None,
            'last_login': self.last_login.isoformat() if self.last_login else None
        }
    
    def __repr__(self):
        return f'<User {self.username}>'


class Patient(db.Model):
    """Patient model for storing patient information."""
    __tablename__ = 'patients'
    
    id = db.Column(db.Integer, primary_key=True)
    patient_id = db.Column(db.String(64), unique=True, nullable=False, index=True)
    patient_name = db.Column(db.String(255), nullable=False)
    birth_date = db.Column(db.Date, nullable=True)
    sex = db.Column(db.String(1), nullable=True)  # M, F, O
    phone = db.Column(db.String(20), nullable=True)
    address = db.Column(db.Text, nullable=True)
    created_at = db.Column(db.DateTime, default=datetime.utcnow)
    updated_at = db.Column(db.DateTime, default=datetime.utcnow, onupdate=datetime.utcnow)
    
    # Relationships
    worklists = db.relationship('Worklist', backref='patient', lazy='dynamic')
    
    def to_dict(self):
        """Convert model to dictionary."""
        return {
            'id': self.id,
            'patient_id': self.patient_id,
            'patient_name': self.patient_name,
            'birth_date': self.birth_date.isoformat() if self.birth_date else None,
            'sex': self.sex,
            'phone': self.phone,
            'address': self.address,
            'created_at': self.created_at.isoformat() if self.created_at else None,
            'updated_at': self.updated_at.isoformat() if self.updated_at else None
        }
    
    def __repr__(self):
        return f'<Patient {self.patient_id}: {self.patient_name}>'


class Study(db.Model):
    """Study/Procedure model for storing study types."""
    __tablename__ = 'studies'
    
    id = db.Column(db.Integer, primary_key=True)
    study_code = db.Column(db.String(32), unique=True, nullable=False, index=True)
    description = db.Column(db.String(255), nullable=False)
    modality = db.Column(db.String(16), nullable=False)  # CT, MR, CR, DR, US, etc.
    body_part = db.Column(db.String(64), nullable=True)
    duration_minutes = db.Column(db.Integer, default=30)
    is_active = db.Column(db.Boolean, default=True)
    created_at = db.Column(db.DateTime, default=datetime.utcnow)
    
    # Relationships
    worklists = db.relationship('Worklist', backref='study', lazy='dynamic')
    
    def to_dict(self):
        """Convert model to dictionary."""
        return {
            'id': self.id,
            'study_code': self.study_code,
            'description': self.description,
            'modality': self.modality,
            'body_part': self.body_part,
            'duration_minutes': self.duration_minutes,
            'is_active': self.is_active,
            'created_at': self.created_at.isoformat() if self.created_at else None
        }
    
    def __repr__(self):
        return f'<Study {self.study_code}: {self.description}>'


class Worklist(db.Model):
    """Worklist model for DICOM Modality Worklist."""
    __tablename__ = 'worklists'
    
    id = db.Column(db.Integer, primary_key=True)
    accession_number = db.Column(db.String(64), unique=True, nullable=False, index=True)
    
    # Foreign keys
    patient_id = db.Column(db.Integer, db.ForeignKey('patients.id'), nullable=False)
    study_id = db.Column(db.Integer, db.ForeignKey('studies.id'), nullable=False)
    
    # Scheduled Procedure Step
    scheduled_date = db.Column(db.Date, nullable=False)
    scheduled_time = db.Column(db.Time, nullable=True)
    scheduled_station_ae_title = db.Column(db.String(16), nullable=True)
    scheduled_station_name = db.Column(db.String(64), nullable=True)
    
    # Procedure Information
    requested_procedure_id = db.Column(db.String(64), nullable=True)
    requested_procedure_description = db.Column(db.String(255), nullable=True)
    scheduled_procedure_step_id = db.Column(db.String(64), nullable=True)
    scheduled_procedure_step_description = db.Column(db.String(255), nullable=True)
    
    # Referring Physician
    referring_physician = db.Column(db.String(255), nullable=True)
    
    # Status
    status = db.Column(db.String(20), default='SCHEDULED')  # SCHEDULED, IN_PROGRESS, COMPLETED, CANCELLED
    
    # Worklist file
    worklist_file = db.Column(db.String(255), nullable=True)
    
    # SIMRS Synchronization
    sync_status = db.Column(db.String(20), default='PENDING')  # PENDING, SYNCED, FAILED
    sync_error = db.Column(db.Text, nullable=True)
    synced_at = db.Column(db.DateTime, nullable=True)
    
    # Barcode/QR Code Data
    barcode_data = db.Column(db.Text, nullable=True)  # JSON data for QR code
    
    # Timestamps
    created_at = db.Column(db.DateTime, default=datetime.utcnow)
    updated_at = db.Column(db.DateTime, default=datetime.utcnow, onupdate=datetime.utcnow)
    
    def to_dict(self):
        """Convert model to dictionary."""
        return {
            'id': self.id,
            'accession_number': self.accession_number,
            'patient': self.patient.to_dict() if self.patient else None,
            'study': self.study.to_dict() if self.study else None,
            'scheduled_date': self.scheduled_date.isoformat() if self.scheduled_date else None,
            'scheduled_time': self.scheduled_time.isoformat() if self.scheduled_time else None,
            'scheduled_station_ae_title': self.scheduled_station_ae_title,
            'scheduled_station_name': self.scheduled_station_name,
            'requested_procedure_id': self.requested_procedure_id,
            'requested_procedure_description': self.requested_procedure_description,
            'scheduled_procedure_step_id': self.scheduled_procedure_step_id,
            'scheduled_procedure_step_description': self.scheduled_procedure_step_description,
            'referring_physician': self.referring_physician,
            'status': self.status,
            'worklist_file': self.worklist_file,
            'sync_status': self.sync_status,
            'sync_error': self.sync_error,
            'synced_at': self.synced_at.isoformat() if self.synced_at else None,
            'barcode_data': self.barcode_data,
            'created_at': self.created_at.isoformat() if self.created_at else None,
            'updated_at': self.updated_at.isoformat() if self.updated_at else None
        }
    
    def __repr__(self):
        return f'<Worklist {self.accession_number}>'


class Modality(db.Model):
    """Modality model for DICOM modalities that can query worklist."""
    __tablename__ = 'modalities'
    
    id = db.Column(db.Integer, primary_key=True)
    ae_title = db.Column(db.String(16), unique=True, nullable=False, index=True)
    name = db.Column(db.String(100), nullable=False)
    description = db.Column(db.String(255), nullable=True)
    ip_address = db.Column(db.String(45), nullable=True)  # IPv4 or IPv6
    port = db.Column(db.Integer, default=104)
    modality_type = db.Column(db.String(16), nullable=False)  # CT, MR, CR, DR, US, etc.
    manufacturer = db.Column(db.String(100), nullable=True)
    model = db.Column(db.String(100), nullable=True)
    location = db.Column(db.String(100), nullable=True)
    is_active = db.Column(db.Boolean, default=True)
    can_query_worklist = db.Column(db.Boolean, default=True)
    created_at = db.Column(db.DateTime, default=datetime.utcnow)
    updated_at = db.Column(db.DateTime, default=datetime.utcnow, onupdate=datetime.utcnow)
    
    def to_dict(self):
        """Convert model to dictionary."""
        return {
            'id': self.id,
            'ae_title': self.ae_title,
            'name': self.name,
            'description': self.description,
            'ip_address': self.ip_address,
            'port': self.port,
            'modality_type': self.modality_type,
            'manufacturer': self.manufacturer,
            'model': self.model,
            'location': self.location,
            'is_active': self.is_active,
            'can_query_worklist': self.can_query_worklist,
            'created_at': self.created_at.isoformat() if self.created_at else None,
            'updated_at': self.updated_at.isoformat() if self.updated_at else None
        }
    
    def __repr__(self):
        return f'<Modality {self.ae_title}: {self.name}>'


class RadiologyReport(db.Model):
    """Radiology report/expertise model."""
    
    __tablename__ = 'radiology_reports'
    
    id = db.Column(db.Integer, primary_key=True)
    accession_number = db.Column(db.String(50), unique=True, nullable=False, index=True)
    worklist_id = db.Column(db.Integer, db.ForeignKey('worklists.id'), nullable=True)
    study_instance_uid = db.Column(db.String(255), nullable=True, index=True)
    
    # Report content
    findings = db.Column(db.Text, nullable=True)  # Temuan/findings
    impression = db.Column(db.Text, nullable=True)  # Kesimpulan/impression
    recommendation = db.Column(db.Text, nullable=True)  # Rekomendasi
    
    # Radiologist info
    radiologist_id = db.Column(db.Integer, db.ForeignKey('users.id'), nullable=True)
    radiologist_name = db.Column(db.String(255), nullable=True)
    
    # Status workflow
    status = db.Column(db.String(20), default='DRAFT')  # DRAFT, PRELIMINARY, FINAL, AMENDED
    
    # Timestamps
    created_at = db.Column(db.DateTime, default=datetime.utcnow)
    updated_at = db.Column(db.DateTime, default=datetime.utcnow, onupdate=datetime.utcnow)
    reported_at = db.Column(db.DateTime, nullable=True)  # When status changed to FINAL
    
    # Relationships
    worklist = db.relationship('Worklist', backref='report', lazy=True)
    radiologist = db.relationship('User', backref='reports', lazy=True, foreign_keys=[radiologist_id])
    
    def to_dict(self):
        """Convert to dictionary."""
        return {
            'id': self.id,
            'accession_number': self.accession_number,
            'study_instance_uid': self.study_instance_uid,
            'findings': self.findings,
            'impression': self.impression,
            'recommendation': self.recommendation,
            'radiologist_name': self.radiologist_name,
            'status': self.status,
            'created_at': self.created_at.isoformat() if self.created_at else None,
            'updated_at': self.updated_at.isoformat() if self.updated_at else None,
            'reported_at': self.reported_at.isoformat() if self.reported_at else None,
        }
    
    def __repr__(self):
        return f'<RadiologyReport {self.accession_number}>'

class OrthancStudy(db.Model):
    """Model for storing Orthanc study metadata and matching status."""
    
    __tablename__ = 'orthanc_studies'
    
    id = db.Column(db.Integer, primary_key=True)
    
    # DICOM Identifiers
    study_instance_uid = db.Column(db.String(255), unique=True, nullable=False, index=True)
    orthanc_id = db.Column(db.String(255), nullable=True, index=True)  # Orthanc internal ID
    accession_number = db.Column(db.String(64), nullable=True, index=True)
    
    # Patient Information (from DICOM tags)
    patient_id = db.Column(db.String(64), nullable=True, index=True)  # No. Rekam Medis
    patient_name = db.Column(db.String(255), nullable=True)
    patient_birth_date = db.Column(db.Date, nullable=True)
    patient_sex = db.Column(db.String(1), nullable=True)
    
    # Study Information
    study_date = db.Column(db.Date, nullable=True, index=True)
    study_time = db.Column(db.Time, nullable=True)
    study_description = db.Column(db.String(255), nullable=True)
    modality = db.Column(db.String(16), nullable=True, index=True)
    
    # Study Statistics
    number_of_series = db.Column(db.Integer, default=0)
    number_of_instances = db.Column(db.Integer, default=0)
    
    # Referring Physician
    referring_physician = db.Column(db.String(255), nullable=True)
    
    # Matching Status
    match_status = db.Column(
        db.String(20), 
        default='UNMATCHED',
        index=True
    )  # MATCHED, UNMATCHED, MANUAL
    
    match_strategy = db.Column(db.String(30), nullable=True)  # ACCESSION_NUMBER, PATIENT_DATE, MANUAL
    match_confidence = db.Column(db.Float, default=0.0)  # 0.0 to 1.0
    
    # Timestamps
    received_at = db.Column(db.DateTime, default=datetime.utcnow, index=True)
    matched_at = db.Column(db.DateTime, nullable=True)
    created_at = db.Column(db.DateTime, default=datetime.utcnow)
    updated_at = db.Column(db.DateTime, default=datetime.utcnow, onupdate=datetime.utcnow)
    
    # Relationships
    worklist_links = db.relationship(
        'StudyWorklistLink',
        backref='orthanc_study',
        lazy='dynamic',
        cascade='all, delete-orphan'
    )
    
    def to_dict(self):
        """Convert to dictionary."""
        return {
            'id': self.id,
            'study_instance_uid': self.study_instance_uid,
            'orthanc_id': self.orthanc_id,
            'accession_number': self.accession_number,
            'patient_id': self.patient_id,
            'patient_name': self.patient_name,
            'patient_birth_date': self.patient_birth_date.isoformat() if self.patient_birth_date else None,
            'patient_sex': self.patient_sex,
            'study_date': self.study_date.isoformat() if self.study_date else None,
            'study_time': self.study_time.isoformat() if self.study_time else None,
            'study_description': self.study_description,
            'modality': self.modality,
            'number_of_series': self.number_of_series,
            'number_of_instances': self.number_of_instances,
            'referring_physician': self.referring_physician,
            'match_status': self.match_status,
            'match_strategy': self.match_strategy,
            'match_confidence': self.match_confidence,
            'received_at': self.received_at.isoformat() if self.received_at else None,
            'matched_at': self.matched_at.isoformat() if self.matched_at else None,
            'created_at': self.created_at.isoformat() if self.created_at else None,
            'updated_at': self.updated_at.isoformat() if self.updated_at else None,
        }
    
    def __repr__(self):
        return f'<OrthancStudy {self.study_instance_uid}>'

class StudyWorklistLink(db.Model):
    """Association table linking Orthanc studies to worklists."""
    
    __tablename__ = 'study_worklist_links'
    
    id = db.Column(db.Integer, primary_key=True)
    
    # Foreign Keys
    orthanc_study_id = db.Column(
        db.Integer,
        db.ForeignKey('orthanc_studies.id', ondelete='CASCADE'),
        nullable=False,
        index=True
    )
    worklist_id = db.Column(
        db.Integer,
        db.ForeignKey('worklists.id', ondelete='CASCADE'),
        nullable=False,
        index=True
    )
    
    # Link Metadata
    link_method = db.Column(db.String(20), default='AUTO')  # AUTO, MANUAL
    confidence_score = db.Column(db.Float, default=1.0)  # 0.0 to 1.0
    
    # User who created the link (for manual links)
    linked_by_user_id = db.Column(
        db.Integer,
        db.ForeignKey('users.id', ondelete='SET NULL'),
        nullable=True
    )
    
    # Notes for manual links
    notes = db.Column(db.Text, nullable=True)
    
    # Timestamps
    created_at = db.Column(db.DateTime, default=datetime.utcnow)
    
    # Relationships
    linked_by_user = db.relationship('User', backref='study_links', lazy=True)
    worklist = db.relationship('Worklist', backref='study_links', lazy=True)
    
    # Unique constraint: one study can only be linked to one worklist
    __table_args__ = (
        db.UniqueConstraint('orthanc_study_id', 'worklist_id', name='unique_study_worklist'),
    )
    
    def to_dict(self):
        """Convert to dictionary."""
        return {
            'id': self.id,
            'orthanc_study_id': self.orthanc_study_id,
            'worklist_id': self.worklist_id,
            'link_method': self.link_method,
            'confidence_score': self.confidence_score,
            'linked_by_user_id': self.linked_by_user_id,
            'linked_by_username': self.linked_by_user.username if self.linked_by_user else None,
            'notes': self.notes,
            'created_at': self.created_at.isoformat() if self.created_at else None,
        }
    
    def __repr__(self):
        return f'<StudyWorklistLink study={self.orthanc_study_id} worklist={self.worklist_id}>'


class DicomModality(db.Model):
    """DICOM Modality model for remote PACS that can be queried/retrieved from."""
    
    __tablename__ = 'dicom_modalities'
    
    id = db.Column(db.Integer, primary_key=True)
    aet = db.Column(db.String(16), unique=True, nullable=False, index=True)
    name = db.Column(db.String(100), nullable=False)
    host = db.Column(db.String(255), nullable=False)  # IP address or hostname
    port = db.Column(db.Integer, nullable=False, default=104)
    description = db.Column(db.String(255), nullable=True)
    is_active = db.Column(db.Boolean, default=True)
    created_at = db.Column(db.DateTime, default=datetime.utcnow)
    updated_at = db.Column(db.DateTime, default=datetime.utcnow, onupdate=datetime.utcnow)
    
    def to_dict(self):
        """Convert model to dictionary."""
        return {
            'id': self.id,
            'aet': self.aet,
            'name': self.name,
            'host': self.host,
            'port': self.port,
            'description': self.description,
            'is_active': self.is_active,
            'created_at': self.created_at.isoformat() if self.created_at else None,
            'updated_at': self.updated_at.isoformat() if self.updated_at else None
        }
    
    def __repr__(self):
        return f'<DicomModality {self.aet}: {self.name}>'


class StudyAnalysis(db.Model):
    """Model for storing AI analysis results for a study."""
    __tablename__ = 'study_analysis'

    id = db.Column(db.Integer, primary_key=True)
    study_instance_uid = db.Column(db.String(255), db.ForeignKey('orthanc_studies.study_instance_uid'), nullable=False, index=True)
    
    # Analysis Result
    status = db.Column(db.String(20), default='PENDING')  # PENDING, COMPLETED, FAILED
    findings = db.Column(db.JSON, nullable=True)  # JSON storage for findings
    confidence_score = db.Column(db.Float, default=0.0)
    
    # AI Model Info
    model_name = db.Column(db.String(100), default='DokterTeknoRIS-AI-v1')
    model_version = db.Column(db.String(50), default='1.0.0')
    
    # Timestamps
    created_at = db.Column(db.DateTime, default=datetime.utcnow)
    completed_at = db.Column(db.DateTime, nullable=True)
    
    # Relationships
    study = db.relationship('OrthancStudy', backref=db.backref('ai_analysis', uselist=False), lazy=True)

    def to_dict(self):
        return {
            'id': self.id,
            'study_instance_uid': self.study_instance_uid,
            'status': self.status,
            'findings': self.findings,
            'confidence_score': self.confidence_score,
            'model_name': self.model_name,
            'completed_at': self.completed_at.isoformat() if self.completed_at else None,
            'created_at': self.created_at.isoformat() if self.created_at else None
        }

    def __repr__(self):
        return f'<StudyAnalysis {self.study_instance_uid}>'


class VerifiedReport(db.Model):
    """Model for storing Verified AI Reports (Ground Truth) for Active Learning."""
    __tablename__ = 'verified_reports'
    
    id = db.Column(db.Integer, primary_key=True)
    study_instance_uid = db.Column(db.String(255), db.ForeignKey('orthanc_studies.study_instance_uid'), nullable=False, index=True)
    
    # Report Data
    original_report = db.Column(db.Text, nullable=False)  # What AI generated
    corrected_report = db.Column(db.Text, nullable=False) # What Doctor corrected
    
    # Metadata
    verified_by_id = db.Column(db.Integer, db.ForeignKey('users.id'), nullable=True)
    created_at = db.Column(db.DateTime, default=datetime.utcnow)
    
    # Relationships
    study = db.relationship('OrthancStudy', backref=db.backref('verified_report', uselist=False), lazy=True)
    verifier = db.relationship('User', backref='verified_reports', lazy=True)
    
    def to_dict(self):
        return {
            'id': self.id,
            'study_instance_uid': self.study_instance_uid,
            'original_report': self.original_report,
            'corrected_report': self.corrected_report,
            'verified_by': self.verifier.username if self.verifier else 'Unknown',
            'created_at': self.created_at.isoformat()
        }


class HospitalSettings(db.Model):
    """Hospital settings model for watermark configuration."""
    __tablename__ = 'hospital_settings'
    
    id = db.Column(db.Integer, primary_key=True)
    setting_key = db.Column(db.String(100), unique=True, nullable=False, index=True)
    setting_value = db.Column(db.Text)
    created_at = db.Column(db.DateTime, default=datetime.utcnow)
    updated_at = db.Column(db.DateTime, default=datetime.utcnow, onupdate=datetime.utcnow)
    
    @staticmethod
    def get(key, default=None):
        """Get setting value by key."""
        setting = HospitalSettings.query.filter_by(setting_key=key).first()
        return setting.setting_value if setting else default
    
    @staticmethod
    def set(key, value):
        """Set setting value by key."""
        setting = HospitalSettings.query.filter_by(setting_key=key).first()
        if setting:
            setting.setting_value = value
            setting.updated_at = datetime.utcnow()
        else:
            setting = HospitalSettings(setting_key=key, setting_value=value)
            db.session.add(setting)
        db.session.commit()
    
    def to_dict(self):
        """Convert to dictionary."""
        return {
            'id': self.id,
            'setting_key': self.setting_key,
            'setting_value': self.setting_value,
            'created_at': self.created_at.isoformat(),
            'updated_at': self.updated_at.isoformat()
        }
    
    def __repr__(self):
        return f'<HospitalSettings {self.setting_key}={self.setting_value}>'
