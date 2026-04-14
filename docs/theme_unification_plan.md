# GUI Configuration for PACS Transfer Modalities

## Problem Description

Currently, to configure remote PACS modalities for the Transfer (Query/Retrieve) feature, users must manually edit the `orthanc.json` file and restart the Orthanc service. This is error-prone and requires technical knowledge. 

This implementation will create a GUI interface in the dashboard that allows administrators to:
- Add, edit, and delete remote PACS modalities
- Configure AE Title, IP address, and port
- Automatically sync changes to `orthanc.json`
- Reload Orthanc configuration without manual intervention

## User Review Required

> [!IMPORTANT]
> **Orthanc Configuration Reload Strategy**
> 
> After modifying the `DicomModalities` section in `orthanc.json`, we need to reload Orthanc's configuration. There are two approaches:
> 
> 1. **API-based reload** (Recommended): Use Orthanc's REST API to add/remove modalities dynamically without restarting
> 2. **File-based with restart**: Update `orthanc.json` and restart the Orthanc Docker container
> 
> I recommend **Option 1** (API-based) as it's faster and doesn't interrupt service. However, changes won't persist across Orthanc restarts unless we also update `orthanc.json`.
> 
> **Proposed Solution**: Use both approaches - update via API for immediate effect, and also update `orthanc.json` for persistence.

> [!NOTE]
> **Database Model Design**
> 
> I'll create a new model `DicomModality` separate from the existing `Modality` model because:
> - Existing `Modality` is for local modalities that query worklists FROM this system
> - New `DicomModality` is for remote PACS that we query/retrieve FROM
> 
> If you prefer to extend the existing `Modality` model instead, please let me know.

## Proposed Changes

### Backend - Database Model

#### [NEW] [migrations/versions/xxx_add_dicom_modality.py](file:///home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS/migrations/versions/xxx_add_dicom_modality.py)

Create a new migration to add the `DicomModality` model for storing remote PACS configurations.

---

### Backend - Models

#### [MODIFY] [models.py](file:///home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS/app/models.py)

Add new `DicomModality` model class with fields:
- `id`: Primary key
- `aet`: AE Title (unique, required)
- `name`: Display name
- `host`: IP address or hostname
- `port`: DICOM port (default 104)
- `description`: Optional description
- `is_active`: Enable/disable flag
- `created_at`, `updated_at`: Timestamps

---

### Backend - Services

#### [NEW] [services/dicom_modality_service.py](file:///home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS/app/services/dicom_modality_service.py)

Create service class `DicomModalityService` with methods:
- `get_all()`: Get all configured modalities
- `get_by_id(id)`: Get specific modality
- `create(data)`: Create new modality and sync to Orthanc
- `update(id, data)`: Update modality and sync to Orthanc
- `delete(id)`: Delete modality and sync to Orthanc
- `sync_to_orthanc(modality)`: Add/update modality in Orthanc via API
- `remove_from_orthanc(aet)`: Remove modality from Orthanc via API
- `sync_to_json()`: Update orthanc.json file with all modalities
- `load_from_json()`: Import existing modalities from orthanc.json to database

---

### Backend - API Routes

#### [MODIFY] [api/routes.py](file:///home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS/app/api/routes.py)

Add new API endpoints under `/api/v1/dicom-modalities`:
- `GET /api/v1/dicom-modalities`: List all modalities
- `GET /api/v1/dicom-modalities/<id>`: Get specific modality
- `POST /api/v1/dicom-modalities`: Create new modality
- `PUT /api/v1/dicom-modalities/<id>`: Update modality
- `DELETE /api/v1/dicom-modalities/<id>`: Delete modality
- `POST /api/v1/dicom-modalities/sync`: Sync all modalities to Orthanc

---

### Frontend - Dashboard Routes

#### [MODIFY] [dashboard/routes.py](file:///home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS/app/dashboard/routes.py)

Add new route:
- `@dashboard_bp.route('/dicom-modalities')`: Render modality configuration page

---

### Frontend - Templates

#### [NEW] [templates/dashboard/dicom_modalities.html](file:///home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS/app/templates/dashboard/dicom_modalities.html)

Create modality management page with:
- Table listing all configured modalities (AET, Name, Host, Port, Status)
- "Add Modality" button
- Edit/Delete actions for each modality
- Modal form for add/edit operations with fields:
  - AE Title (required, max 16 chars)
  - Name (required)
  - Host/IP (required, with validation)
  - Port (required, default 104)
  - Description (optional)
  - Active status (checkbox)
- Delete confirmation dialog
- Success/error toast notifications
- Loading states

---

### Frontend - Navigation

#### [MODIFY] [templates/base.html](file:///home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS/app/templates/base.html)

Add navigation menu item for "Konfigurasi PACS" or "DICOM Modalities" in the sidebar under Settings/Configuration section.

#### [MODIFY] [transfer.html](file:///home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS/app/templates/dashboard/transfer.html)

---

### Theme Unification
#### [MODIFY] [base.html](file:///home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS/app/templates/base.html)
- Ensure global styles support dark mode components.

#### [MODIFY] [index.html](file:///home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS/app/templates/dashboard/index.html)
#### [MODIFY] [worklists.html](file:///home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS/app/templates/dashboard/worklists.html)
#### [MODIFY] [patients.html](file:///home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS/app/templates/dashboard/patients.html)
#### [MODIFY] [studies.html](file:///home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS/app/templates/dashboard/studies.html)
#### [MODIFY] [modalities.html](file:///home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS/app/templates/dashboard/modalities.html)
#### [MODIFY] [dicom_router.html](file:///home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS/app/templates/dashboard/dicom_router.html)
#### [MODIFY] [send_to_router.html](file:///home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS/app/templates/dashboard/send_to_router.html)
#### [MODIFY] [unmatched_studies.html](file:///home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS/app/templates/dashboard/unmatched_studies.html)
- Replace `bg-white` with `bg-slate-800` or `card-dark`.
- Update text colors to `text-slate-200` (primary) and `text-slate-400` (secondary).

---

### Configuration

#### [MODIFY] [orthanc/orthanc.json](file:///home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS/orthanc/orthanc.json)

No immediate changes needed, but the service will programmatically update the `DicomModalities` section.

## Verification Plan

### Automated Tests

```bash
# Run Flask application
cd /home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS
source venv/bin/activate
python run.py
```

### Manual Verification

1. **Access Configuration Page**
   - Navigate to the new DICOM Modalities configuration page
   - Verify page loads correctly with empty or existing modalities

2. **Create Modality**
   - Click "Add Modality" button
   - Fill in form with test data (AET: "TESTPACS", Host: "192.168.1.100", Port: 104)
   - Submit and verify success message
   - Verify modality appears in the list
   - Check that modality is added to Orthanc via API
   - Verify `orthanc.json` is updated

3. **Edit Modality**
   - Click edit on existing modality
   - Modify fields (e.g., change port to 11112)
   - Submit and verify changes are saved
   - Verify Orthanc configuration is updated

4. **Delete Modality**
   - Click delete on a modality
   - Confirm deletion
   - Verify modality is removed from list
   - Verify modality is removed from Orthanc
   - Verify `orthanc.json` is updated

5. **Test Transfer Functionality**
   - Navigate to Transfer page
   - Verify configured modalities appear in dropdown
   - Attempt to query a configured modality
   - Verify query works correctly

6. **Test Persistence**
   - Restart Orthanc container: `docker-compose restart orthanc`
   - Verify modalities are still configured after restart
   - Verify Transfer page still shows configured modalities

7. **Import Existing Configuration**
   - If there are existing modalities in `orthanc.json`, verify they are imported to the database on first run
