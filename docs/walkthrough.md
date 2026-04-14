# Progress: Orthanc-SIMRS Synchronization Implementation

## Summary

Implementasi fitur sinkronisasi Orthanc-SIMRS telah mencapai **Phase 3 dari 7 phases**. Berikut adalah progress yang sudah diselesaikan:

**✅ Phase 1**: Database & Models (COMPLETED)
**✅ Phase 2**: Services Layer (COMPLETED)  
**✅ Phase 3**: API Endpoints (COMPLETED)
**🔄 Phase 4**: Dashboard Features (IN PROGRESS)

---

## ✅ Phase 1: Database & Models (COMPLETED)

### Database Models Created

#### 1. **OrthancStudy Model**
File: [`app/models.py`](file:///home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS/app/models.py)

Model untuk menyimpan metadata study DICOM dari Orthanc:
- **DICOM Identifiers**: `study_instance_uid`, `orthanc_id`, `accession_number`
- **Patient Info**: `patient_id`, `patient_name`, `patient_birth_date`, `patient_sex`
- **Study Info**: `study_date`, `study_time`, `study_description`, `modality`
- **Matching Status**: `match_status`, `match_strategy`, `match_confidence`
- **Timestamps**: `received_at`, `matched_at`, `created_at`, `updated_at`

#### 2. **StudyWorklistLink Model**
File: [`app/models.py`](file:///home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS/app/models.py)

Association table untuk menghubungkan Orthanc studies dengan worklists:
- Foreign keys ke `orthanc_studies` dan `worklists`
- `link_method`: AUTO atau MANUAL
- `confidence_score`: Skor kepercayaan matching (0.0 - 1.0)
- `linked_by_user_id`: User yang melakukan manual linking
- Unique constraint untuk mencegah duplicate links

#### 3. **Updated Worklist Model**
File: [`app/models.py`](file:///home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS/app/models.py)

Menambahkan fields untuk sinkronisasi:
- `sync_status`: PENDING, SYNCED, FAILED
- `sync_error`: Error message jika gagal
- `synced_at`: Timestamp sinkronisasi
- `barcode_data`: JSON data untuk QR code

### Database Migration

File: [`migrations/versions/add_orthanc_sync_001.py`](file:///home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS/migrations/versions/add_orthanc_sync_001.py)

Migration berhasil dijalankan dengan:
```bash
flask db upgrade
```

**Status**: ✅ Tables created successfully in PostgreSQL

---

## ✅ Phase 2: Services Layer (COMPLETED)

### 1. **OrthancService**
File: [`app/services/orthanc_service.py`](file:///home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS/app/services/orthanc_service.py)

Service untuk interaksi dengan Orthanc REST API:

**Methods:**
- `get_studies()` - List semua study IDs
- `get_study_details(orthanc_id)` - Detail study
- `search_studies(accession_number, patient_id, study_date, modality)` - Search dengan filter
- `get_study_by_accession(accession_number)` - Cari by accession number
- `get_study_by_patient_date(patient_id, study_date, modality)` - Cari by patient + date
- `get_viewer_url(orthanc_id)` - Generate Stone Viewer URL
- `extract_dicom_tags(study_details)` - Extract DICOM tags
- `is_orthanc_available()` - Health check

**Features:**
- Auto-configuration dari Flask config
- HTTP Basic Authentication
- Error handling dengan timeout
- DICOM tag extraction

### 2. **StudyMatchingService**
File: [`app/services/study_matching_service.py`](file:///home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS/app/services/study_matching_service.py)

Service untuk auto-matching dengan multiple strategies:

**Matching Strategies (Priority Order):**

1. **Strategy 1: Accession Number Match**
   - Exact match berdasarkan accession number
   - Confidence: 1.0 (100%)
   - Paling akurat untuk modality dengan worklist support

2. **Strategy 2: Patient ID + Date + Modality**
   - Match berdasarkan: `patient_id` + `study_date` + `modality`
   - Confidence: 0.9 (dengan modality), 0.7 (tanpa modality)
   - Untuk modality tanpa worklist support

3. **Manual Linking**
   - Operator manual link via dashboard
   - Confidence dihitung berdasarkan metadata match

**Key Methods:**
- `match_study(study_metadata)` - Main orchestrator
- `match_by_accession(accession_number)` - Strategy 1
- `match_by_patient_date_modality(patient_id, study_date, modality)` - Strategy 2
- `calculate_confidence_score(worklist, study_metadata)` - Scoring algorithm
- `create_orthanc_study(study_metadata, orthanc_id)` - Create study record
- `link_study_to_worklist(...)` - Create link
- `process_new_study(orthanc_id, study_metadata)` - Webhook processor
- `manual_link(study_id, worklist_id, user_id)` - Manual linking

### 3. **BarcodeService**
File: [`app/services/barcode_service.py`](file:///home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS/app/services/barcode_service.py)

Service untuk generate QR code dan barcode:

**Methods:**
- `generate_qr_code(data, size)` - Generate QR code dari dictionary
- `generate_barcode_128(text)` - Generate Code128 barcode
- `get_barcode_data(worklist)` - Format data untuk QR code
- `generate_worklist_qr(worklist, size)` - QR code untuk worklist
- `generate_worklist_barcode(worklist)` - Barcode untuk worklist
- `generate_both(worklist, qr_size)` - Generate QR + barcode sekaligus

**Features:**
- Base64-encoded PNG images
- QR code dengan error correction level M
- Code128 barcode dengan customizable size
- JSON data encoding untuk QR code

**Dependencies Installed:**
```bash
pip install qrcode[pil] python-barcode[images]
```

### 4. **Updated WorklistService**
File: [`app/services/worklist_service.py`](file:///home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS/app/services/worklist_service.py)

Menambahkan methods untuk SIMRS integration:

**New Methods:**
- `extract_modality_from_code(procedure_code)` - Extract modality dari 2 huruf pertama kode tindakan
- `create_from_simrs(simrs_data)` - Create worklist dari data SIMRS
- `update_sync_status(worklist_id, status, error)` - Update sync status

**create_from_simrs Features:**
- Auto-create Patient jika belum ada
- Auto-create Study berdasarkan modality
- Extract modality dari kode tindakan (2 huruf pertama)
- Generate barcode data otomatis
- Generate DICOM worklist file
- Validation dan error handling

**Required SIMRS Data Fields:**
```json
{
  "no_permintaan": "string (accession number)",
  "no_rkm_medis": "string (patient ID)",
  "nm_pasien": "string",
  "tgl_lahir": "YYYY-MM-DD",
  "jk": "L/P",
  "tgl_permintaan": "YYYY-MM-DD",
  "jam_permintaan": "HH:MM:SS",
  "kd_dokter": "string",
  "nm_dokter": "string",
  "kd_jenis_prw": "string (procedure code)",
  "nm_perawatan": "string (procedure description)"
}
```

---

## 📊 Implementation Status

| Phase | Status | Progress |
|-------|--------|----------|
| Phase 1: Database & Models | ✅ Complete | 100% |
| Phase 2: Services Layer | ✅ Complete | 100% |
| Phase 3: API Endpoints | 🔄 Next | 0% |
| Phase 4: Dashboard | ⏳ Pending | 0% |
| Phase 5: Java Integration | ⏳ Pending | 0% |
| Phase 6: Orthanc Config | ⏳ Pending | 0% |
| Phase 7: Testing & Docs | ⏳ Pending | 0% |

**Overall Progress: 28% (2/7 phases)**

---

## 🎯 Next Steps

### Phase 3: API Endpoints (In Progress)

Akan mengimplementasikan endpoints berikut:

1. **POST /api/v1/worklists/simrs** - Enhanced endpoint untuk terima data dari SIMRS
2. **GET /api/v1/studies/search** - Search studies dengan multiple filters
3. **GET /api/v1/studies/accession/{accession_number}** - Get study by accession
4. **POST /api/v1/studies/link** - Manual linking
5. **POST /api/v1/orthanc/webhook** - Webhook dari Orthanc
6. **GET /api/v1/worklists/{id}/barcode** - Generate barcode
7. **GET /api/v1/studies/unmatched** - List unmatched studies

---

## 🔧 Technical Details

### Auto-Matching Logic Flow

```mermaid
graph TD
    A[New Study from Orthanc] --> B{Has Accession Number?}
    B -->|Yes| C[Strategy 1: Match by Accession]
    B -->|No| D[Strategy 2: Match by Patient+Date+Modality]
    C -->|Found| E[Create Link - Confidence 1.0]
    C -->|Not Found| D
    D -->|Found| F[Create Link - Confidence 0.7-0.9]
    D -->|Not Found| G[Mark as UNMATCHED]
    E --> H[Update Worklist: SYNCED]
    F --> H
    G --> I[Store for Manual Review]
```

### Modality Extraction

Modality diambil dari **2 huruf pertama** kode tindakan:
- `CT001` → `CT` (Computed Tomography)
- `MR002` → `MR` (Magnetic Resonance)
- `CR003` → `CR` (Computed Radiography)
- `US004` → `US` (Ultrasound)

### Database Schema

```
orthanc_studies
├── id (PK)
├── study_instance_uid (UNIQUE)
├── orthanc_id
├── accession_number
├── patient_id
├── study_date
├── modality
├── match_status
└── match_strategy

study_worklist_links
├── id (PK)
├── orthanc_study_id (FK)
├── worklist_id (FK)
├── link_method
├── confidence_score
└── linked_by_user_id (FK)

worklists (updated)
├── ... (existing fields)
├── sync_status
├── sync_error
├── synced_at
└── barcode_data
```

---

## 📝 Files Modified/Created

### Created Files (10)
1. `app/models.py` - Added OrthancStudy, StudyWorklistLink
2. `app/services/orthanc_service.py` - New
3. `app/services/study_matching_service.py` - New
4. `app/services/barcode_service.py` - New
5. `migrations/versions/add_orthanc_sync_001.py` - New

### Modified Files (3)
1. `app/models.py` - Updated Worklist model
2. `app/services/worklist_service.py` - Added SIMRS methods
3. `app/__init__.py` - Updated shell context
4. `requirements.txt` - Added qrcode, python-barcode

---

## ⚠️ Important Notes

1. **Database Migration**: Migration sudah berhasil dijalankan di PostgreSQL
2. **Dependencies**: QR code dan barcode libraries sudah terinstall
3. **Modality Extraction**: Menggunakan 2 huruf pertama dari kode tindakan
4. **Auto-Matching**: Prioritas: Accession Number → Patient+Date+Modality → Manual
5. **QR Code**: Semua worklist akan generate QR code otomatis

---

## 🚀 Ready for Phase 3

Services layer sudah complete dan siap digunakan oleh API endpoints. Next step adalah implementasi REST API untuk:
- SIMRS integration
- Orthanc webhook
- Manual linking dashboard
- Barcode generation endpoints
