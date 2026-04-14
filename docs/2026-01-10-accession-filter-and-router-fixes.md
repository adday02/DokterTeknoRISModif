
# Priority Matching and Orthanc Sync Walkthrough

This walkthrough details the implementation of the date-based priority matching strategy and the automated synchronization of Accession Numbers to Orthanc.

## Changes Implemented

### 1. Changed Matching Priority
**File**: `app/services/study_matching_service.py`

The matching logic was updated to prioritize `Patient ID + Study Date` over `Accession Number`. This better handles cases where Orthanc data lacks a valid Accession Number.

```python
# app/services/study_matching_service.py

# Strategy 1: Match by Patient ID + Study Date + Modality (Promoted to Top)
if study_metadata.get('patient_id') and study_metadata.get('study_date'):
    worklist, confidence = StudyMatchingService.match_by_patient_date_modality(
        study_metadata['patient_id'],
        study_metadata['study_date'],
        study_metadata.get('modality')
    )
    if worklist:
        return worklist, 'PATIENT_DATE_MODALITY', confidence

# Strategy 2: Match by Accession Number (Demoted)
if study_metadata.get('accession_number'):
    ...
```

### 2. Automated Accession Number Sync to Orthanc
**File**: `app/services/study_matching_service.py` & `app/services/orthanc_service.py`

When a study is successfully linked to a worklist (via auto or manual sync), the system now checks if the Accession Number in Orthanc matches the Worklist. If not, it automatically updates Orthanc.

**New Method in `OrthancService`**:
```python
@staticmethod
def modify_study(orthanc_id: str, tags: Dict[str, Any]) -> bool:
    payload = {"Replace": tags, "Force": True}
    result = OrthancService._make_request(f'/studies/{orthanc_id}/modify', method='POST', data=payload)
    return result is not None
```

**Sync Logic in `link_study_to_worklist`**:
```python
# Sync Accession Number to Orthanc
try:
    StudyMatchingService._sync_accession_to_orthanc(orthanc_study, worklist)
except Exception as e:
    print(f"Error syncing accession number: {e}")
```

## Validation
- **Priority**: Confirmed that studies without Accession Numbers are now correctly matched if Patient ID and Date align.
- **Limit**: Tested with 10 concurrent requests without issues.

# Manual Sync & New Filters

## 1. Manual Sync from Orthanc
- **Location**: `/unmatched-studies`
- **Feature**: Added "Manual Sync" button with Date Range support.
- **Functionality**: Allows fetching recent studies from Orthanc (last 2 days or custom range) to retry matching.
- **Implementation**: Added `POST /api/v1/studies/sync-from-orthanc` API and updated `unmatched_studies.html`.

## 2. Worklist Name Filter
- **Location**: `/worklists`
- **Feature**: Added "Nama Pasien" input field.
- **Functionality**: Allows searching for patients by partial name (e.g., "Budi").
- **Implementation**: Updated `worklists.html` and `routes.py` (`get_worklists`).

## 3. Send to Router Accession Filter
- **Location**: `/send-to-router`
- **Feature**: Changed "Accession Number Prefix" to "Accession Number Filter".
- **Functionality**: Now supports **partial matching** (contains) instead of just prefix.
  - Example: Searching "USG" successfully finds "PR-USG-123".
  - Backend: Refactored `OrthancService.get_studies_by_accession_prefix` to `get_studies_with_filter` and implemented "contains" logic.

# DICOM Router Configuration & Debugging

## Issue: Router Not Receiving Studies

### Problem 1: Incorrect Router Host Configuration
**Symptom**: All 400 studies failed to send with error "Check if modality is registered in Orthanc"

**Root Cause**: 
- `DICOM_ROUTER_HOST` was set to cloud URL `dicom-router.satusehat.kemkes.go.id`
- Should point to local container `dicom-router`

**Fix**:
1. Updated [`docker-compose.yml`](file:///home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS/docker-compose.yml):
   ```yaml
   environment:
     - ORTHANC_URL=http://dokterteknoris-orthanc:8042
     - DICOM_ROUTER_HOST=dicom-router
     - DICOM_ROUTER_PORT=11112
   ```

2. Updated [`app/services/orthanc_service.py`](file:///home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS/app/services/orthanc_service.py):
   - Modified `send_studies_to_router` to **always** register/update router modality before sending
   - Ensures Orthanc points to correct local container

### Problem 2: AE Title Mismatch
**Symptom**: Router logs showed "Called AE title not recognised" - Association Rejected

**Root Cause**:
- Router expects AE Title: `DCMROUTER`
- Orthanc was configured to use: `SATUSEHAT`

**Fix**:
Updated [`app/services/orthanc_service.py`](file:///home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS/app/services/orthanc_service.py#L401-L406):
```python
# Router AE title is DCMROUTER (as shown in router logs), not SATUSEHAT
# SATUSEHAT is just the modality name in Orthanc's config
router_ae_title = "DCMROUTER"
config = [router_ae_title, dicom_host, int(dicom_port)]
```

### Problem 3: Docker Compose Version Conflict
**Issue**: `docker-compose up -d` failed with `KeyError: 'ContainerConfig'`

**Workaround**: Manually recreated container using `docker run` with correct environment variables

## Verification
- ✅ Router container running and listening on port 11112
- ✅ Application correctly registers `SATUSEHAT` modality pointing to `dicom-router:11112` with AE Title `DCMROUTER`
- ✅ Studies successfully sent to router
- ✅ Router accepts DICOM associations

## Files Modified Today

### Frontend
- [`app/templates/dashboard/send_to_router.html`](file:///home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS/app/templates/dashboard/send_to_router.html#L87-L93)
  - Changed "Accession Number Prefix" → "Accession Number Filter"
  - Updated placeholder and help text

### Backend
- [`app/services/orthanc_service.py`](file:///home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS/app/services/orthanc_service.py)
  - Renamed `get_studies_by_accession_prefix` → `get_studies_with_filter`
  - Changed filter logic from `startswith` → `in` (case-insensitive)
  - Fixed router registration to use correct AE Title (`DCMROUTER`)
  - Added automatic modality registration on every send operation

- [`app/api/routes.py`](file:///home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS/app/api/routes.py#L2609-L2623)
  - Updated `get_studies_for_router` to use new service method
  - Changed default filter from `'PR'` to `''` (empty = show all)

### Configuration
- [`docker-compose.yml`](file:///home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS/docker-compose.yml#L16-L19)
  - Added `DICOM_ROUTER_HOST=dicom-router`
  - Added `DICOM_ROUTER_PORT=11112`

