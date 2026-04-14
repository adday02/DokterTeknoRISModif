# DICOM Watermark Feature - Implementation Walkthrough

## Overview
Implemented automatic watermarking system for DICOM images that adds hospital logo and name to the bottom of images while preserving original files.

## Key Features
- ✅ **Toggle On/Off** via admin settings page
- ✅ **Database-backed configuration** for hospital name and logo
- ✅ **Preserves original DICOM** - creates new series for watermarked versions
- ✅ **Watermark positioned below image** (extends height, not overlay)
- ✅ **Automatic processing** when DICOM images arrive at Orthanc

---

## Implementation Summary

### 1. Database & Models

#### Created `hospital_settings` Table
**Migration**: [`migrations/versions/add_hospital_settings.py`](file:///home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS/migrations/versions/add_hospital_settings.py)

```sql
CREATE TABLE hospital_settings (
    id SERIAL PRIMARY KEY,
    setting_key VARCHAR(100) UNIQUE NOT NULL,
    setting_value TEXT,
    created_at TIMESTAMP,
    updated_at TIMESTAMP
);

-- Default values
INSERT INTO hospital_settings (setting_key, setting_value) VALUES
    ('watermark_enabled', 'false'),
    ('hospital_name', 'Rumah Sakit Griya Saras'),
    ('hospital_logo_filename', 'hospital_logo.png');
```

#### Added `HospitalSettings` Model
**File**: [`app/models.py`](file:///home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS/app/models.py#L535-L574)

Static methods for easy access:
- `HospitalSettings.get(key, default)` - Get setting value
- `HospitalSettings.set(key, value)` - Update setting value

---

### 2. Backend API

#### Added 3 New Endpoints
**File**: [`app/api/routes.py`](file:///home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS/app/api/routes.py#L3309-L3424)

1. **GET `/api/v1/settings/hospital`**
   - Returns current watermark settings
   - Response: `{watermark_enabled, hospital_name, hospital_logo_filename}`

2. **POST `/api/v1/settings/hospital`**
   - Updates watermark settings
   - Body: `{watermark_enabled: boolean, hospital_name: string}`

3. **POST `/api/v1/settings/hospital/logo`**
   - Uploads hospital logo (PNG/JPEG)
   - Saves to `/app/static/uploads/hospital_logo.png`
   - Validates file type

---

### 3. Frontend UI

#### Created Settings Page
**File**: [`app/templates/dashboard/settings.html`](file:///home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS/app/templates/dashboard/settings.html)

**Features**:
- Toggle switch for enable/disable watermark
- Text input for hospital name
- File upload with live preview for logo
- Info box explaining how watermarking works
- Dark theme matching existing dashboard

#### Added Route
**File**: [`app/dashboard/routes.py`](file:///home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS/app/dashboard/routes.py#L385-L388)

```python
@dashboard_bp.route('/settings')
@login_required
def settings():
    return render_template('dashboard/settings.html')
```

#### Added Navigation Menu
**File**: [`app/templates/base.html`](file:///home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS/app/templates/base.html#L238-L244)

Menu item added in Admin section (only visible to admins).

---

### 4. Orthanc Integration

#### Python Watermark Script
**File**: [`orthanc/scripts/watermark.py`](file:///home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS/orthanc/scripts/watermark.py)

**Key Functions**:
- `get_hospital_settings()` - Fetches config from API
- `add_watermark_footer()` - Adds logo + text below image
- `process_dicom()` - Main processing logic

**Processing Flow**:
1. Check if watermark enabled via API
2. Download DICOM from Orthanc
3. Parse with pydicom
4. Skip if already watermarked (checks SeriesDescription)
5. Extract pixel data
6. Add footer with logo and hospital name
7. Create **new DICOM** with new SeriesInstanceUID
8. Upload back to Orthanc as separate series

#### Lua Trigger Script
**File**: [`orthanc/scripts/watermark.lua`](file:///home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS/orthanc/scripts/watermark.lua)

```lua
function OnStoredInstance(instanceId, tags, metadata, origin)
    if origin["RequestOrigin"] == "DicomProtocol" then
        -- Call Python script asynchronously
        os.execute("python3 /etc/orthanc/scripts/watermark.py ...")
    end
end
```

**Why Lua + Python?**
- Lua runs inside Orthanc (fast trigger)
- Python handles complex image processing
- Async execution prevents blocking Orthanc

#### Updated Orthanc Config
**File**: [`orthanc/orthanc.json`](file:///home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS/orthanc/orthanc.json#L51-L54)

```json
"LuaScripts": [
    "/etc/orthanc/scripts/webhook.lua",
    "/etc/orthanc/scripts/watermark.lua"
]
```

---

## Result in Orthanc

When a DICOM study is received:

```
Study: CT Abdomen (2026-01-10)
├── Series 1: CT Abdomen (10 images) ← ORIGINAL
└── Series 2: CT Abdomen - WATERMARKED (10 images) ← WITH WATERMARK
```

**Watermark Appearance**:
```
┌─────────────────────────────┐
│                             │
│    Original DICOM Image     │
│                             │
├─────────────────────────────┤ ← Extended footer
│ [LOGO]  RS Griya Saras      │
└─────────────────────────────┘
```

---

## Files Modified/Created

### Database
- ✅ [`migrations/versions/add_hospital_settings.py`](file:///home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS/migrations/versions/add_hospital_settings.py) - Migration
- ✅ [`app/models.py`](file:///home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS/app/models.py#L535-L574) - HospitalSettings model

### Backend
- ✅ [`app/api/routes.py`](file:///home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS/app/api/routes.py#L3309-L3424) - 3 API endpoints
- ✅ [`app/dashboard/routes.py`](file:///home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS/app/dashboard/routes.py#L385-L388) - Settings route

### Frontend
- ✅ [`app/templates/dashboard/settings.html`](file:///home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS/app/templates/dashboard/settings.html) - Settings page
- ✅ [`app/templates/base.html`](file:///home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS/app/templates/base.html#L238-L244) - Navigation menu

### Orthanc
- ✅ [`orthanc/scripts/watermark.py`](file:///home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS/orthanc/scripts/watermark.py) - Python watermark script
- ✅ [`orthanc/scripts/watermark.lua`](file:///home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS/orthanc/scripts/watermark.lua) - Lua trigger
- ✅ [`orthanc/orthanc.json`](file:///home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS/orthanc/orthanc.json#L51-L54) - Config update

### Assets
- ✅ [`app/static/uploads/hospital_logo.png`](file:///home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS/app/static/uploads/hospital_logo.png) - Default logo

---

## Testing Instructions

### 1. Access Settings Page
1. Login as admin
2. Navigate to **Pengaturan Sistem** in sidebar
3. Verify page loads correctly

### 2. Configure Watermark
1. Toggle "Aktifkan Watermark" to ON
2. Enter hospital name (e.g., "RS Griya Saras")
3. Upload logo (PNG/JPEG)
4. Click "Simpan Pengaturan"
5. Verify success notification

### 3. Test DICOM Processing
1. Send a test DICOM image to Orthanc (via modality or upload)
2. Wait 5-10 seconds for processing
3. Open study in Orthanc viewer
4. Verify TWO series appear:
   - Original series (unchanged)
   - Watermarked series (with footer)

### 4. Verify Watermark Content
1. Open watermarked series
2. Check footer contains:
   - Hospital logo (left side)
   - Hospital name (right of logo)
   - Black background
   - White text with outline

### 5. Test Toggle Off
1. Go back to settings
2. Toggle watermark OFF
3. Send another DICOM
4. Verify NO watermarked series created

---

## Troubleshooting

### Watermark Not Appearing

**Check 1: Settings Enabled?**
```bash
docker exec dokterteknoris-app python3 -c "
from app.models import HospitalSettings
print('Enabled:', HospitalSettings.get('watermark_enabled'))
print('Name:', HospitalSettings.get('hospital_name'))
"
```

**Check 2: Orthanc Logs**
```bash
docker logs dokterteknoris-orthanc | grep -i watermark
```

**Check 3: Python Script Logs**
```bash
docker exec dokterteknoris-orthanc cat /tmp/watermark_*.log
```

**Check 4: Logo Exists?**
```bash
docker exec dokterteknoris-app ls -lh /app/static/uploads/hospital_logo.png
```

### Script Errors

**Missing Dependencies**:
```bash
docker exec dokterteknoris-orthanc pip3 install pillow pydicom numpy requests
```

**Permission Issues**:
```bash
chmod +x orthanc/scripts/watermark.py
docker restart dokterteknoris-orthanc
```

---

## Performance Notes

- **Processing Time**: ~2-5 seconds per image
- **Storage Impact**: Doubles storage (original + watermarked)
- **Network Impact**: Minimal (async processing)

**Recommendation**: For large studies (100+ images), watermarking may take several minutes. Consider adding progress indicator in future updates.

---

## Future Enhancements

1. **Selective Watermarking**: Only watermark specific modalities (e.g., X-Ray only)
2. **Custom Positioning**: Allow user to choose watermark position
3. **Batch Processing**: Retroactively watermark existing studies
4. **Progress Indicator**: Show watermarking status in UI
5. **Quality Settings**: Configurable footer size and logo scale
