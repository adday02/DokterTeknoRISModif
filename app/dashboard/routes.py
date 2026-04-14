"""Dashboard routes."""
from datetime import datetime
from functools import wraps
from flask import render_template, redirect, url_for, request, flash, abort, session, current_app
from flask_login import login_user, logout_user, login_required, current_user
from app.dashboard import dashboard_bp
from app.models import User
from app import db


from app.services.patient_service import PatientService
from app.services.watermark_service import WatermarkService
import requests

@dashboard_bp.app_context_processor
def inject_permissions():
    def has_permission(menu_code):
        if not current_user.is_authenticated:
            return False
            
        # Admin has access to everything
        if current_user.role == 'admin':
            return True
        
        # Check permissions list
        user_permissions = current_user.menu_permissions or []
        
        # Default dashboard access
        if menu_code == 'dashboard':
            return True
            
        return menu_code in user_permissions
        
    return dict(has_permission=has_permission)

def admin_required(f):
    @wraps(f)
    def decorated_function(*args, **kwargs):
        if not current_user.is_authenticated or current_user.role != 'admin':
            abort(403)
        return f(*args, **kwargs)
    return decorated_function

def permission_required(menu_code):
    def decorator(f):
        @wraps(f)
        def decorated_function(*args, **kwargs):
            if not current_user.is_authenticated:
                return redirect(url_for('dashboard.login'))
            
            # Admin always has access
            if current_user.role == 'admin':
                return f(*args, **kwargs)
                
            # Check user permissions
            user_permissions = current_user.menu_permissions or []
            if menu_code not in user_permissions:
                abort(403)
                
            return f(*args, **kwargs)
        return decorated_function
    return decorator

# --- Routes ---

@dashboard_bp.route('/login', methods=['GET', 'POST'])
def login():
    """Login page."""
    if current_user.is_authenticated:
        return redirect(url_for('dashboard.index'))
    
    if request.method == 'POST':
        current_app.logger.error(f"DEBUG LOGIN - Session: {dict(session)}")
        current_app.logger.error(f"DEBUG LOGIN - Cookies: {list(request.cookies.keys())}")
        current_app.logger.error(f"DEBUG LOGIN - Form keys: {list(request.form.keys())}")
        
        username = request.form.get('username')
        password = request.form.get('password')
        remember = request.form.get('remember', False)
        
        user = User.query.filter_by(username=username).first()
        
        if user and user.check_password(password):
            if not user.is_active:
                flash('Akun Anda tidak aktif. Hubungi administrator.', 'danger')
                return redirect(url_for('dashboard.login'))
            
            login_user(user, remember=bool(remember))
            user.last_login = datetime.utcnow()
            db.session.commit()
            
            next_page = request.args.get('next')
            return redirect(next_page or url_for('dashboard.index'))
        else:
            flash('Username atau password salah.', 'danger')
    
    return render_template('login.html')


@dashboard_bp.route('/logout')
@login_required
def logout():
    """Logout user."""
    logout_user()
    flash('Anda telah logout.', 'info')
    return redirect(url_for('dashboard.login'))


@dashboard_bp.route('/')
@login_required
def index():
    """Dashboard home page."""
    return render_template('dashboard/index.html')


@dashboard_bp.route('/worklists', methods=['GET', 'POST'])
@login_required
@permission_required('worklists')
def worklists():
    """Worklist management page."""
    return render_template('dashboard/worklists.html')


@dashboard_bp.route('/patients')
@login_required
@permission_required('patients')
def patients():
    """Patient management page."""
    return render_template('dashboard/patients.html')


@dashboard_bp.route('/studies')
@login_required
@permission_required('studies')
def studies():
    """Study management page."""
    return render_template('dashboard/studies.html')


@dashboard_bp.route('/modalities')
@login_required
@permission_required('modalities')
def modalities():
    """Modality management page."""
    return render_template('dashboard/modalities.html')


@dashboard_bp.route('/dicom-router')
@login_required
@permission_required('settings')
def dicom_router():
    """DICOM Router page."""
    import requests as req
    from flask import current_app

    orthanc_url = current_app.config.get('ORTHANC_URL', 'http://localhost:8042')
    orthanc_user = current_app.config.get('ORTHANC_USERNAME', 'orthanc')
    orthanc_pass = current_app.config.get('ORTHANC_PASSWORD', 'orthanc')
    router_aet = current_app.config.get('DICOM_ROUTER_AET', 'DCMROUTER')
    router_host = current_app.config.get('DICOM_ROUTER_HOST', 'dicom-router')
    router_port = int(current_app.config.get('DICOM_ROUTER_PORT', 11112))

    # Auto-register DICOM Router ke Orthanc jika belum terdaftar
    try:
        req.put(
            f"{orthanc_url}/modalities/{router_aet}",
            auth=(orthanc_user, orthanc_pass),
            json=[router_aet, router_host, router_port],
            timeout=5
        )
    except Exception:
        pass

    config = {
        'org_id': current_app.config.get('SATUSEHAT_ORG_ID'),
        'dicom_host': router_host,
        'dicom_port': router_port,
        'dicom_aet': router_aet,
    }

    return render_template('dashboard/dicom_router.html', satusehat_config=config)


@dashboard_bp.route('/viewer')
@login_required
@permission_required('studies')
def viewer():
    """PACS Viewer page."""
    from app.services.orthanc_service import OrthancService
    
    # Get parameters
    patient_id = request.args.get('patient_id')
    name = request.args.get('name')
    date_from = request.args.get('date_from')
    date_to = request.args.get('date_to')
    
    # If no filter is active, default to today
    if not (patient_id or name or date_from or date_to):
        today = datetime.now().strftime('%Y-%m-%d')
        date_from = today
        date_to = today
    
    # Convert dates to DICOM format (YYYYMMDD) if needed
    # OrthancService.get_studies_with_filter handles YYYY-MM-DD to comparable
    # But let's check how get_studies_with_filter works. 
    # It fetches ALL studies and filters in Python. This might be slow if many studies exist.
    # For better performance, we should use search_studies if specific filters are present.
    
    studies = []
    
    if patient_id or name or (date_from and date_to and date_from == date_to):
        # Use targeted search (faster)
        # Note: search_studies expects date in YYYYMMDD
        dicom_date = date_from.replace('-', '') if date_from else None
        
        # We need to adapt search_studies to support fuzzy name search or handling ranges
        # For now, let's use the list filtering method as implemented in existing service
        # as it seems to be the pattern used.
        pass
        
    # Re-using get_studies_with_filter which fetches all and filters
    # Ideally should be optimized but sticking to existing pattern for now
    studies = OrthancService.get_studies_with_filter(
        filter_text=name, # Using name as filter_text (logic check needed)
        date_from=date_from,
        date_to=date_to
    )
    
    # Additional client-side filtering might be needed if filter_text in get_studies_with_filter
    # checks accession_number. Let's look at the implementation of get_studies_with_filter 
    # in the previous turn. It checks accession_number. 
    # We probably want to write a new specific search method for the viewer 
    # or handle the logic here.
    
    # Let's write a custom filtering here using search_studies for better performance if possible,
    # or just use get_studies_with_filter effectively.
    # Actually, let's stick to a robust approach:
    
    # If we have specific criteria that Orthanc supports natively (PatientID, StudyDate), use search_studies
    # If we have partial name search, we might need to search generic or filter.
    
    # For this implementation, let's use a new helper in the route for now to mix capabilities
    # or rely on `OrthancService.search_studies` which calls `/tools/find`.
    
    search_criteria = {}
    if patient_id:
        search_criteria['patient_id'] = patient_id
    if date_from and date_to and date_from == date_to:
        search_criteria['study_date'] = date_from.replace('-', '')
    
    # If we have criteria for optimized search
    if search_criteria:
        raw_studies = OrthancService.search_studies(**search_criteria)
        # Convert to our uniform dict format
        studies = []
        for s in raw_studies:
            tags = OrthancService.extract_dicom_tags(s)
            tags['orthanc_id'] = s['ID']
            studies.append(tags)
            
        # Post-filter by name if needed
        if name:
            studies = [s for s in studies if name.lower() in s['patient_name'].lower()]
            
    else:
        # Fallback to fetching recent or filtered list
        # We'll use get_studies_with_filter but it strictly checks AccessionNumber for filter_text
        # We might need to manually fetch and filter
        
        # Actually, let's simplify: Default to Today.
        # If user searches name, sadly we can't efficiently search partially in standard DICOM Q/R easily 
        # without Wildcards support which depends on backend.
        # Let's search by Date Range (fetching all IDs is heavy).
        # Best effort: Use /tools/find which supports some wildcards usually.
        
        if date_from or date_to:
            # We can't effectively range query easily with basic /tools/find unless we iterate dates
            # or fetch all (heavy).
            # For this version, let's rely on get_studies_with_filter which iterates all studies.
            # It's not scalable but fits existing code pattern.
            pass
            
        # Let's just use the existing get_studies_with_filter but pass name as filter_text? 
        # No, that searches accession.
        # I will implement a local filter logic here.
        all_ids = OrthancService.get_studies()
        studies = []
        for sid in all_ids:
            # optimize: get minimal tags? /studies/{id} is fast
            details = OrthancService.get_study_details(sid)
            if not details: continue
            
            tags = OrthancService.extract_dicom_tags(details)
            tags['orthanc_id'] = sid
            
            # Filter Date
            s_date = tags['study_date'] # YYYYMMDD
            s_date_fmt = f"{s_date[:4]}-{s_date[4:6]}-{s_date[6:8]}" if len(s_date) == 8 else ""
            
            if date_from and s_date_fmt < date_from: continue
            if date_to and s_date_fmt > date_to: continue
            
            # Filter Patient ID
            if patient_id and patient_id.lower() not in tags['patient_id'].lower(): continue
            
            # Filter Name
            if name and name.lower() not in tags['patient_name'].lower(): continue
            
            studies.append(tags)
            
            # Limit results for specific queries without date to avoid explosion?
            if len(studies) >= 100: break
    
    # Sort by date desc
    studies.sort(key=lambda x: x['study_date'] + x['study_time'], reverse=True)
            
    return render_template(
        'dashboard/viewer.html',
        studies=studies,
        filters={'patient_id': patient_id, 'name': name, 'date_from': date_from, 'date_to': date_to}
    )


@dashboard_bp.route('/viewer/study/<study_id>')
@login_required
@permission_required('studies')
def view_study(study_id):
    """View specific study in PACS viewer."""
    from flask import current_app
    from app.services.orthanc_service import OrthancService
    
    # Get configuration
    orthanc_url = current_app.config.get('ORTHANC_URL', 'http://localhost:8042')
    public_url = current_app.config.get('ORTHANC_PUBLIC_URL') or orthanc_url
    
    # Get study details for header
    details = OrthancService.get_study_details(study_id)
    study = {}
    if details:
        study = OrthancService.extract_dicom_tags(details)
    
    # Construct viewer URL
    # Using OHIF Viewer (detected as installed plugin) is often more robust
    # Standard OHIF URL in Orthanc: /ohif/viewer?StudyInstanceUIDs=... 
    # (Note: 'StudyInstanceUIDs' plural is common, sometimes singular 'url')
    # Let's try the standard OHIF plugin format
    
    study_uid = study.get('study_instance_uid')
    if study_uid:
        viewer_url = f"{public_url}/ohif/viewer?StudyInstanceUIDs={study_uid}"
    else:
        # Fallback to Stone if UID extraction fails (unlikely)
        viewer_url = f"{public_url}/stone-webviewer/index.html?study={study_id}"
    
    return render_template(
        'dashboard/view_study.html', 
        study_id=study_id, 
        viewer_url=viewer_url,
        study=study
    )


@dashboard_bp.route('/send-to-router')
@login_required
@permission_required('convert_image')
def send_to_router():
    """Send to DICOM Router page."""
    from flask import current_app
    from app.services.orthanc_service import OrthancService
    
    # Get configured modalities
    modalities = OrthancService.get_modalities()
    
    # Get DICOM router config
    router_config = {
        'aet': current_app.config.get('DICOM_ROUTER_AET', 'DCMROUTER'),
        'host': current_app.config.get('DICOM_ROUTER_HOST', 'localhost'),
        'port': current_app.config.get('DICOM_ROUTER_PORT', 11112),
    }
    
    return render_template(
        'dashboard/send_to_router.html',
        modalities=modalities,
        router_config=router_config
    )


@dashboard_bp.route('/unmatched-studies')
@login_required
@permission_required('worklists')
def unmatched_studies():
    """Unmatched studies page."""
    return render_template('dashboard/unmatched_studies.html')


@dashboard_bp.route('/transfer')
@login_required
@permission_required('settings')
def transfer():
    """Transfer data page."""
    return render_template('dashboard/transfer.html')


@dashboard_bp.route('/config/dicom-modalities')
@login_required
@permission_required('settings')
def dicom_modalities_config():
    """PACS Configuration page."""
    return render_template('dashboard/dicom_modalities.html')


@dashboard_bp.route('/convert-image')
@login_required
@permission_required('convert_image')
def convert_image():
    """Convert Image page."""
    return render_template('dashboard/convert_image.html')


@dashboard_bp.route('/profile', methods=['GET', 'POST'])
@login_required
def profile():
    """User profile page."""
    if request.method == 'POST':
        full_name = request.form.get('full_name')
        username = request.form.get('username')
        current_password = request.form.get('current_password')
        new_password = request.form.get('new_password')
        confirm_password = request.form.get('confirm_password')
        
        # Verify current password
        if not current_user.check_password(current_password):
            flash('Password saat ini salah. Perubahan tidak disimpan.', 'danger')
            return redirect(url_for('dashboard.profile'))
        
        # Update basic info
        current_user.full_name = full_name
        current_user.username = username
        
        # Update password if provided
        if new_password:
            if new_password != confirm_password:
                flash('Konfirmasi password baru tidak cocok.', 'danger')
                return redirect(url_for('dashboard.profile'))
            
            current_user.set_password(new_password)
            flash('Profil dan password berhasil diperbarui.', 'success')
        else:
            flash('Profil berhasil diperbarui.', 'success')
            
        try:
            db.session.commit()
        except Exception as e:
            db.session.rollback()
            flash(f'Terjadi kesalahan saat menyimpan: {str(e)}', 'danger')
            
        return redirect(url_for('dashboard.profile'))
        
    return render_template('dashboard/profile.html')


@dashboard_bp.route('/users')
@login_required
@admin_required
def users():
    """List all users."""
    users_list = User.query.order_by(User.username).all()
    return render_template('dashboard/users/index.html', users=users_list)


@dashboard_bp.route('/users/add', methods=['GET', 'POST'])
@login_required
@admin_required
def user_add():
    """Add a new user."""
    if request.method == 'POST':
        username = request.form.get('username')
        password = request.form.get('password')
        full_name = request.form.get('full_name')
        role = request.form.get('role')
        is_active = request.form.get('is_active') == 'on'
        
        # Get permissions list
        permissions = request.form.getlist('permissions')
        
        if User.query.filter_by(username=username).first():
            flash('Username sudah digunakan.', 'danger')
            return redirect(url_for('dashboard.user_add'))
        
        new_user = User(
            username=username,
            full_name=full_name,
            role=role,
            is_active=is_active,
            menu_permissions=permissions  # Store as list, SQLAlchemy handles JSON
        )
        new_user.set_password(password)
        
        try:
            db.session.add(new_user)
            db.session.commit()
            flash('User berhasil ditambahkan.', 'success')
            return redirect(url_for('dashboard.users'))
        except Exception as e:
            db.session.rollback()
            flash(f'Error: {str(e)}', 'danger')
            
    return render_template('dashboard/users/form.html', title="Tambah User", user=None)

@dashboard_bp.route('/users/edit/<int:user_id>', methods=['GET', 'POST'])
@login_required
@admin_required
def user_edit(user_id):
    """Edit existing user."""
    user = User.query.get_or_404(user_id)
    
    if request.method == 'POST':
        username = request.form.get('username')
        password = request.form.get('password')
        full_name = request.form.get('full_name')
        role = request.form.get('role')
        is_active = request.form.get('is_active') == 'on'
        permissions = request.form.getlist('permissions')
        
        # Check username uniqueness if changed
        if username != user.username and User.query.filter_by(username=username).first():
            flash('Username sudah digunakan.', 'danger')
            return redirect(url_for('dashboard.user_edit', user_id=user.id))
        
        user.username = username
        user.full_name = full_name
        user.role = role
        user.is_active = is_active
        user.menu_permissions = permissions
        
        if password:
            user.set_password(password)
            
        try:
            db.session.commit()
            flash('User berhasil diperbarui.', 'success')
            return redirect(url_for('dashboard.users'))
        except Exception as e:
            db.session.rollback()
            flash(f'Error: {str(e)}', 'danger')
            
    return render_template('dashboard/users/form.html', title="Edit User", user=user)

@dashboard_bp.route('/users/delete/<int:user_id>', methods=['POST'])
@login_required
@admin_required
def user_delete(user_id):
    """Delete a user."""
    user = User.query.get_or_404(user_id)
    
    if user.id == current_user.id:
        flash('Anda tidak dapat menghapus akun sendiri.', 'danger')
        return redirect(url_for('dashboard.users'))
        
    try:
        db.session.delete(user)
        db.session.commit()
        flash('User berhasil dihapus.', 'success')
    except Exception as e:
        db.session.rollback()
        flash(f'Error: {str(e)}', 'danger')
        
    return redirect(url_for('dashboard.users'))


@dashboard_bp.route('/patients/correction')
@login_required
@permission_required('patients')
def patient_correction():
    """Patient ID correction page."""
    from app.services.patient_service import PatientService
    
    patients = PatientService.get_patients_with_invalid_ids()
    return render_template('dashboard/patients/correction.html', patients=patients)

@dashboard_bp.route('/patients/correction/fix/<int:patient_id>', methods=['POST'])
@login_required
@permission_required('patients')
def patient_fix_id(patient_id):
    """Fix patient ID."""
    from app.services.patient_service import PatientService
    
    result = PatientService.fix_patient_id(patient_id)
    
    if result['success']:
        flash(result['message'], 'success')
    else:
        flash(result['message'], 'danger')
        
    return redirect(url_for('dashboard.patient_correction'))

@dashboard_bp.route('/patients/correction/batch', methods=['POST'])
@login_required
@permission_required('patients')
def patient_batch_fix():
    """Batch fix for Patient IDs (remove dashes)."""
    from app.services.patient_service import PatientService
    
    patient_ids = request.form.getlist('patient_ids')
    
    if not patient_ids:
        flash('Tidak ada pasien yang dipilih.', 'warning')
        return redirect(url_for('dashboard.patient_correction'))
        
    success_count = 0
    fail_count = 0
    errors = []
    
    for patient_id in patient_ids:
        try:
            p_id = int(patient_id)
            result = PatientService.fix_patient_id(p_id)
            if result['success']:
                success_count += 1
            else:
                fail_count += 1
                errors.append(f"ID {patient_id}: {result.get('message', 'Unknown error')}")
        except Exception as e:
            fail_count += 1
            errors.append(f"ID {patient_id}: {str(e)}")
            
    if success_count > 0:
        flash(f'Berhasil memperbaiki {success_count} pasien.', 'success')
        
    if fail_count > 0:
        flash(f'Gagal memperbaiki {fail_count} pasien.', 'danger')
        
    return redirect(url_for('dashboard.patient_correction'))

@dashboard_bp.route('/patients/correction/acsn')
@login_required
@permission_required('patients')
def acsn_correction():
    """Missing Accession Number correction page."""
    from app.services.patient_service import PatientService
    
    studies = PatientService.get_studies_with_missing_acsn()
    return render_template('dashboard/patients/acsn_correction.html', studies=studies)

@dashboard_bp.route('/patients/correction/acsn/fix/<int:study_id>', methods=['POST'])
@login_required
@permission_required('patients')
def acsn_fix(study_id):
    """Fix missing Accession Number by copying Patient ID."""
    from app.services.patient_service import PatientService
    
    result = PatientService.copy_patient_id_to_acsn(study_id)
    
    if result['success']:
        flash(result['message'], 'success')
    else:
        flash(result['message'], 'danger')
        
    return redirect(url_for('dashboard.acsn_correction'))

@dashboard_bp.route('/patients/correction/acsn/batch', methods=['POST'])
@login_required
@permission_required('patients')
def acsn_batch_fix():
    """Batch fix for missing Accession Numbers."""
    from app.services.patient_service import PatientService
    
    study_ids = request.form.getlist('study_ids')
    
    if not study_ids:
        flash('Tidak ada studi yang dipilih.', 'warning')
        return redirect(url_for('dashboard.acsn_correction'))
        
    success_count = 0
    fail_count = 0
    errors = []
    
    for study_id in study_ids:
        # Convert to int as IDs are integers in DB
        try:
            s_id = int(study_id)
            result = PatientService.copy_patient_id_to_acsn(s_id)
            if result['success']:
                success_count += 1
            else:
                fail_count += 1
                errors.append(f"ID {study_id}: {result.get('message', 'Unknown error')}")
        except Exception as e:
            fail_count += 1
            errors.append(f"ID {study_id}: {str(e)}")
            
    if success_count > 0:
        flash(f'Berhasil memperbaiki {success_count} studi.', 'success')
        
    if fail_count > 0:
        flash(f'Gagal memperbaiki {fail_count} studi.', 'danger')
        # Optional: log errors or show specific errors if few
        
    return redirect(url_for('dashboard.acsn_correction'))

    return redirect(url_for('dashboard.acsn_correction'))


@dashboard_bp.route('/settings/backups', methods=['POST'])
@login_required
@permission_required('settings')
def create_backup():
    """Trigger manual database backup."""
    from app.services.backup_service import BackupService
    result = BackupService.create_backup()
    if result['success']:
        flash(f"Backup berhasil dibuat: {result['filename']} ({result['size_mb']} MB)", 'success')
    else:
        flash(f"Gagal membuat backup: {result['message']}", 'danger')
    return redirect(url_for('dashboard.settings'))

@dashboard_bp.route('/settings/backups/delete/<filename>', methods=['POST'])
@login_required
@permission_required('settings')
def delete_backup(filename):
    """Delete a backup file."""
    from app.services.backup_service import BackupService
    result = BackupService.delete_backup(filename)
    if result['success']:
        flash('Backup berhasil dihapus.', 'success')
    else:
        flash(f"Gagal menghapus backup: {result['message']}", 'danger')
    return redirect(url_for('dashboard.settings'))

@dashboard_bp.route('/settings/backups/download/<filename>')
@login_required
@permission_required('settings')
def download_backup(filename):
    """Download a backup file."""
    from flask import send_file
    from app.services.backup_service import BackupService
    path = BackupService.get_backup_path(filename)
    if path:
        return send_file(path, as_attachment=True)
    else:
        flash('File tidak ditemukan.', 'danger')
        return redirect(url_for('dashboard.settings'))


@dashboard_bp.route('/studies/watermark/manual/<study_id>', methods=['POST'])
@login_required
@permission_required('studies')
def manual_watermark(study_id):
    """Trigger manual watermark for a study."""
    try:
        result = WatermarkService.process_study(study_id)
        if result['success']:
            msg = f"Watermark applied. Processed {result['processed']} images."
            if result['skipped']:
                msg += f" (Skipped {result['skipped']})"
            if result['errors']:
                msg += f" with {len(result['errors'])} errors."
            flash(msg, 'success')
        else:
            flash(f"Failed: {result['message']}", 'danger')
    except Exception as e:
        flash(f"Error executing watermark: {str(e)}", 'danger')
        
    return redirect(url_for('dashboard.view_study', study_id=study_id))

@dashboard_bp.route('/settings')
@login_required
def settings():
    """Hospital settings page for watermark configuration and backups."""
    from app.services.backup_service import BackupService
    
    backups = BackupService.get_backups()
    
    return render_template('dashboard/settings.html', title="Pengaturan Sistem", backups=backups)


