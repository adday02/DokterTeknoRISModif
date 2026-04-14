# Implementation Plan: Orthanc-SIMRS Image Synchronization

Comprehensive implementation plan for synchronizing radiology images between Orthanc PACS and SIMRS using accession numbers from radiology requests.

## User Review Required

> [!IMPORTANT]
> **Auto-Matching Strategy Priority**
> The system will attempt matching in this order:
> 1. **Accession Number** (most accurate - if operator inputs correctly)
> 2. **Patient ID + Exam Date** (fallback for modalities without worklist support)
> 3. **Manual Linking** (for unmatched studies via dashboard)

> [!WARNING]
> **Database Schema Changes**
> This implementation requires new database tables (`orthanc_studies` and `study_worklist_links`). A database migration will be created and must be applied before deployment.

> [!IMPORTANT]
> **Orthanc Configuration Required**
> The Orthanc server must be configured with a Lua script to send webhooks when new images arrive. This requires access to Orthanc's configuration file and restart.

---

## Proposed Changes

### Component 1: Database Models (Python)

New models to track Orthanc studies and their relationships with worklists.

#### [NEW] [orthanc_study.py](file:///home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS/app/models/orthanc_study.py)

New model for storing Orthanc study metadata:
- `study_instance_uid` (primary identifier from DICOM)
- `accession_number` (from DICOM tags)
- `patient_id` (No. Rekam Medis from DICOM)
- `patient_name`, `study_date`, `study_time`
- `modality`, `study_description`
- `number_of_series`, `number_of_instances`
- `orthanc_id` (Orthanc internal ID)
- `match_status` (MATCHED, UNMATCHED, MANUAL)
- `match_strategy` (ACCESSION_NUMBER, PATIENT_DATE, MANUAL)
- Timestamps for tracking

#### [NEW] [study_worklist_link.py](file:///home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS/app/models/study_worklist_link.py)

Association table linking Orthanc studies to worklists:
- `orthanc_study_id` (foreign key)
- `worklist_id` (foreign key)
- `linked_by` (user who created the link)
- `link_method` (AUTO, MANUAL)
- `confidence_score` (for auto-matching)

#### [MODIFY] [models.py](file:///home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS/app/models.py)

Update `Worklist` model:
- Add `sync_status` field (PENDING, SYNCED, FAILED)
- Add `sync_error` field for error messages
- Add `barcode_data` field for QR code content
- Add relationship to `OrthancStudy` via link table

---

### Component 2: Services Layer (Python)

Business logic for Orthanc integration, auto-matching, and barcode generation.

#### [NEW] [orthanc_service.py](file:///home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS/app/services/orthanc_service.py)

Service for interacting with Orthanc REST API:
- `get_studies()` - List all studies in Orthanc
- `get_study_details(study_id)` - Get detailed study metadata
- `search_studies(accession_number=None, patient_id=None, study_date=None)` - Search with filters
- `get_study_by_accession(accession_number)` - Direct accession lookup
- `get_viewer_url(study_id)` - Generate Stone Viewer URL

#### [NEW] [study_matching_service.py](file:///home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS/app/services/study_matching_service.py)

Auto-matching logic with multiple strategies:
- `match_study(orthanc_study)` - Main matching orchestrator
- `match_by_accession(accession_number)` - Strategy 1: Direct accession match
- `match_by_patient_date(patient_id, study_date)` - Strategy 2: Patient + date match
- `calculate_confidence_score(worklist, study)` - Scoring algorithm
- `create_unmatched_study(study_metadata)` - Store for manual review
- `manual_link(study_id, worklist_id, user_id)` - Manual linking

#### [NEW] [barcode_service.py](file:///home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS/app/services/barcode_service.py)

QR code and barcode generation:
- `generate_qr_code(accession_number, patient_id)` - Generate QR code image
- `generate_barcode_128(accession_number)` - Generate Code128 barcode
- `get_barcode_data(worklist)` - Format data for barcode
- Returns base64-encoded images for embedding in HTML/PDF

#### [MODIFY] [worklist_service.py](file:///home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS/app/services/worklist_service.py)

Add synchronization methods:
- `create_from_simrs(simrs_data)` - Create worklist from SIMRS request
- `update_sync_status(worklist_id, status, error=None)` - Update sync status
- Generate barcode data when creating worklist

---

### Component 3: API Endpoints (Python)

REST API endpoints for SIMRS integration and study management.

#### [MODIFY] [routes.py](file:///home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS/app/api/routes.py)

**New Endpoints:**

1. **POST /api/v1/worklists/simrs** (Enhanced)
   - Accept radiology request from SIMRS
   - Use `no_permintaan` as accession number
   - Create Patient, Study, Worklist records
   - Generate DICOM worklist file
   - Return accession number and barcode data

2. **GET /api/v1/studies/search**
   - Query params: `accession_number`, `patient_id`, `study_date`, `match_status`
   - Search Orthanc studies with multiple filters
   - Return study list with match status and viewer URLs

3. **GET /api/v1/studies/accession/{accession_number}**
   - Get study details by accession number
   - Include worklist link if matched
   - Return viewer URL for opening in SIMRS

4. **POST /api/v1/studies/link**
   - Manual linking of study to worklist
   - Body: `{study_instance_uid, worklist_id, user_id}`
   - Validate and create link
   - Update match status

5. **POST /api/v1/orthanc/webhook**
   - Webhook endpoint called by Orthanc Lua script
   - Triggered when new study arrives
   - Extract DICOM metadata
   - Trigger auto-matching logic
   - Store study in database

6. **GET /api/v1/worklists/{id}/barcode**
   - Generate and return QR code/barcode image
   - Format: `?format=qr` or `?format=barcode128`
   - Return base64-encoded image

7. **GET /api/v1/studies/unmatched**
   - List all unmatched studies
   - For manual review dashboard
   - Include patient info and study metadata

---

### Component 4: Dashboard Features (Python/HTML)

Web interface for manual linking and study management.

#### [NEW] [unmatched_studies.html](file:///home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS/app/templates/dashboard/unmatched_studies.html)

Dashboard page for reviewing unmatched studies:
- Table showing unmatched studies with:
  - Patient ID, Name, Study Date
  - Modality, Study Description
  - Accession Number (if present)
  - Actions: "Link to Worklist", "View Images"
- Search/filter by patient ID, date range
- Modal for selecting worklist to link

#### [MODIFY] [worklist.html](file:///home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS/app/templates/dashboard/worklist.html)

Enhance worklist view:
- Add "Sync Status" column (icon indicators)
- Add "View Images" button (if study linked)
- Add "Print Barcode" button
- Show QR code in modal when clicked

#### [MODIFY] [routes.py](file:///home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS/app/dashboard/routes.py)

Add dashboard routes:
- `/dashboard/unmatched-studies` - Unmatched studies page
- `/dashboard/worklist/{id}/barcode` - Display barcode/QR code
- `/dashboard/studies/link` - Manual linking form handler

---

### Component 5: Java SIMRS Integration

Integration code for `DlgCariPermintaanRadiologi` form.

#### [NEW] [RISApiClient.java](file:///home/salimmulyana/development/java/klinikgriyasaras2026/src/bridging/RISApiClient.java)

REST client utility for calling DokterTeknoRIS API:
- `sendWorklistToRIS(permintaanData)` - Send single worklist
- `sendBatchWorklists(List<permintaanData>)` - Send multiple worklists
- `getStudyByAccession(accessionNumber)` - Check if images available
- `getViewerUrl(accessionNumber)` - Get viewer URL
- `getBarcodeImage(accessionNumber)` - Get QR code image
- HTTP client using Spring RestTemplate or Apache HttpClient
- Basic authentication with RIS credentials
- Error handling and retry logic

#### [MODIFY] [DlgCariPermintaanRadiologi.java](file:///home/salimmulyana/development/java/klinikgriyasaras2026/src/permintaan/DlgCariPermintaanRadiologi.java)

Add UI components and functionality:

**New Buttons:**
- `BtnKirimRIS` - Send selected permintaan to RIS (single)
- `BtnKirimBatchRIS` - Send multiple selected permintaan (batch)
- `BtnLihatGambar` - Open viewer for selected permintaan
- `BtnPrintBarcode` - Print barcode label

**New Table Columns:**
- `sync_status` - Icon showing sync status (pending/synced/failed)
- `has_images` - Icon showing if images available

**Implementation:**
- Add RISApiClient instance
- Implement button click handlers
- Add status update after sync
- Add error message dialogs
- Implement barcode printing (using JasperReports or direct print)
- Add viewer opening (Desktop.browse() to RIS viewer URL)

**Data Mapping:**
- `no_permintaan` → `accession_number`
- `no_rkm_medis` → `patient_id`
- `nm_pasien` → `patient_name`
- `tgl_permintaan` → `scheduled_date`
- `jam_permintaan` → `scheduled_time`
- `nm_dokter` → `referring_physician`
- `nm_perawatan` → `procedure_description`

---

### Component 6: Orthanc Configuration

Configure Orthanc to send webhooks when images arrive.

#### [NEW] [orthanc-webhook.lua](file:///home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS/orthanc/orthanc-webhook.lua)

Lua script for Orthanc:
```lua
function OnStoredInstance(instanceId, tags, metadata, origin)
    -- Extract study information
    local studyId = tags['StudyInstanceUID']
    
    -- Send webhook to RIS
    local payload = {
        event = 'study_stored',
        study_instance_uid = tags['StudyInstanceUID'],
        accession_number = tags['AccessionNumber'],
        patient_id = tags['PatientID'],
        patient_name = tags['PatientName'],
        study_date = tags['StudyDate'],
        study_time = tags['StudyTime'],
        modality = tags['Modality'],
        study_description = tags['StudyDescription'],
        orthanc_id = studyId
    }
    
    HttpPost('http://ris-server:5000/api/v1/orthanc/webhook', payload)
end
```

#### [MODIFY] [orthanc.json](file:///home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS/orthanc/orthanc.json)

Update Orthanc configuration:
- Enable Lua scripting
- Reference webhook script
- Ensure DICOM tags are properly indexed

---

## Verification Plan

### Automated Tests

**Python Unit Tests:**
```bash
# Test auto-matching logic
pytest tests/test_study_matching_service.py

# Test Orthanc API integration
pytest tests/test_orthanc_service.py

# Test barcode generation
pytest tests/test_barcode_service.py

# Test API endpoints
pytest tests/test_api_studies.py
```

**Java Unit Tests:**
```bash
# Test RIS API client
# Manual testing via NetBeans or IDE
```

### Manual Verification

**Workflow 1: Modality WITH Worklist Support**
1. Create permintaan in SIMRS
2. Click "Kirim ke RIS" button
3. Verify worklist created in RIS dashboard
4. Query worklist from modality
5. Acquire images with accession number
6. Verify auto-match in RIS (status = MATCHED)
7. Click "Lihat Gambar" in SIMRS
8. Verify Stone Viewer opens with correct images

**Workflow 2: Modality WITHOUT Worklist Support**
1. Create permintaan in SIMRS
2. Click "Kirim ke RIS" + "Print Barcode"
3. Operator manually inputs Patient ID at modality
4. Acquire images (no accession number)
5. Verify auto-match by Patient ID + Date
6. Check unmatched studies dashboard if match fails
7. Manually link if needed
8. Verify images accessible from SIMRS

**Workflow 3: Batch Sync**
1. Select multiple permintaan in SIMRS table
2. Click "Kirim Batch ke RIS"
3. Verify all worklists created
4. Check sync status for each row

**Workflow 4: Barcode/QR Code**
1. Generate barcode for permintaan
2. Verify QR code contains correct data
3. Test scanning with mobile device
4. Verify data format is readable

### Integration Testing

1. **End-to-End Test:**
   - SIMRS → RIS → Orthanc → RIS → SIMRS
   - Full workflow from permintaan to viewing images

2. **Error Handling:**
   - Test network failures
   - Test invalid data
   - Test duplicate accession numbers
   - Test missing patient data

3. **Performance:**
   - Test batch sync with 50+ worklists
   - Test auto-matching with 100+ studies
   - Measure webhook response time

---

## Implementation Order

1. **Phase 1: Database & Models** (Day 1)
   - Create new models
   - Generate migration
   - Update existing models

2. **Phase 2: Services Layer** (Day 2-3)
   - Orthanc service
   - Study matching service
   - Barcode service

3. **Phase 3: API Endpoints** (Day 3-4)
   - Implement all new endpoints
   - Update SIMRS worklist endpoint
   - Test with Postman/curl

4. **Phase 4: Dashboard** (Day 4-5)
   - Unmatched studies page
   - Worklist enhancements
   - Barcode display

5. **Phase 5: Java Integration** (Day 5-6)
   - RIS API client
   - UI modifications
   - Button handlers

6. **Phase 6: Orthanc Config** (Day 6)
   - Lua script
   - Configuration update
   - Webhook testing

7. **Phase 7: Testing & Deployment** (Day 7)
   - Integration testing
   - User acceptance testing
   - Documentation
   - Deployment

---

## Configuration Requirements

### Environment Variables (.env)

```bash
# Orthanc Configuration
ORTHANC_URL=http://localhost:8042
ORTHANC_USERNAME=orthanc
ORTHANC_PASSWORD=orthanc

# RIS API Configuration (for SIMRS)
RIS_API_URL=http://ris-server:5000
RIS_API_USERNAME=simrs
RIS_API_PASSWORD=simrs123

# Barcode Configuration
BARCODE_FORMAT=qr  # or barcode128
BARCODE_SIZE=200   # pixels
```

### Database Configuration (SIMRS)

Add to `database.xml`:
```xml
<URLRIS>http://192.168.88.196:5000</URLRIS>
<USERRIS>simrs</USERRIS>
<PASSRIS>simrs123</PASSRIS>
```

---

## Risk Mitigation

| Risk | Impact | Mitigation |
|------|--------|------------|
| Auto-match fails for modality without worklist | Medium | Fallback to Patient ID + Date matching, manual linking dashboard |
| Duplicate accession numbers | High | Validation in API, unique constraint in database |
| Network failure during sync | Medium | Retry logic, queue system for failed syncs |
| Orthanc webhook fails | Medium | Periodic polling as backup, manual sync button |
| Operator inputs wrong Patient ID | High | Barcode/QR code to reduce manual entry, validation checks |

---

## Success Criteria

- ✅ 95%+ auto-match rate for modalities with worklist support
- ✅ 80%+ auto-match rate for modalities without worklist support
- ✅ < 5 seconds to sync single worklist
- ✅ < 30 seconds to sync batch of 20 worklists
- ✅ < 2 seconds to open viewer from SIMRS
- ✅ Zero data loss during sync
- ✅ Clear error messages for operators
- ✅ Audit trail for all manual links
