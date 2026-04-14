# Quick Start - Testing DICOM Watermark Feature

## Prerequisites
- ✅ All services running (`dokterteknoris-app`, `dokterteknoris-orthanc`, `dokterteknoris-db`)
- ✅ Admin account credentials

---

## Step 1: Access Settings Page

1. Open browser: `http://localhost:5000`
2. Login with admin credentials
3. Click **"Pengaturan Sistem"** in the sidebar (Admin section)

**Expected Result**: Settings page loads with watermark configuration form

---

## Step 2: Configure Watermark

### Enable Watermark
1. Toggle **"Aktifkan Watermark"** to ON (blue)

### Set Hospital Name
1. Enter hospital name in **"Nama Rumah Sakit"** field
   - Example: `Rumah Sakit Griya Saras`

### Upload Logo (Optional)
1. Click **"Pilih File"** button
2. Select PNG or JPEG logo file
3. Preview should appear immediately

### Save Settings
1. Click **"Simpan Pengaturan"** button
2. Wait for success notification: "Pengaturan berhasil disimpan!"

---

## Step 3: Test with DICOM Image

### Option A: Upload via Orthanc Web UI
1. Open `http://localhost:8042` (username: `orthanc`, password: `orthanc`)
2. Click **"Upload"** button
3. Select a DICOM file (.dcm)
4. Click **"Start the upload"**

### Option B: Send via DICOM Protocol
```bash
# Using dcmtk tools
storescu -aec ORTHANC localhost 4242 /path/to/dicom/file.dcm
```

### Option C: Use Existing Study
If you already have studies in Orthanc, just wait for the next incoming DICOM.

---

## Step 4: Verify Watermark

### Wait for Processing
- Processing takes **5-10 seconds** per image
- Larger studies may take longer

### Check in Orthanc Viewer
1. Go to `http://localhost:8042`
2. Find your study
3. You should see **TWO series**:
   ```
   Study: [Study Description]
   ├── Series 1: [Original Name] (10 images)
   └── Series 2: [Original Name] - WATERMARKED (10 images)
   ```

### Open Watermarked Series
1. Click on the **"WATERMARKED"** series
2. Open any image
3. Verify footer at bottom with:
   - Hospital logo (left)
   - Hospital name (right)
   - Black background

---

## Step 5: Verify Original Preserved

1. Open the **original series** (without "WATERMARKED" suffix)
2. Verify images are **unchanged** (no watermark)
3. This confirms original files are preserved

---

## Troubleshooting

### Watermark Not Appearing?

**Check 1: Is watermark enabled?**
```bash
docker exec dokterteknoris-app python3 << 'EOF'
from app import create_app
from app.models import HospitalSettings

app = create_app()
with app.app_context():
    print("Enabled:", HospitalSettings.get('watermark_enabled'))
    print("Hospital Name:", HospitalSettings.get('hospital_name'))
    print("Logo:", HospitalSettings.get('hospital_logo_filename'))
EOF
```

**Check 2: Orthanc logs**
```bash
docker logs dokterteknoris-orthanc 2>&1 | tail -50
```

Look for:
- `[Watermark] Triggered for instance: ...`
- Lua script errors

**Check 3: Python script logs**
```bash
docker exec dokterteknoris-orthanc ls -lh /tmp/watermark_*.log
docker exec dokterteknoris-orthanc cat /tmp/watermark_*.log | tail -20
```

**Check 4: Python dependencies**
```bash
docker exec dokterteknoris-orthanc python3 -c "import PIL, pydicom, numpy; print('OK')"
```

If error, install:
```bash
docker exec dokterteknoris-orthanc pip3 install pillow pydicom numpy requests
docker restart dokterteknoris-orthanc
```

---

## Test Checklist

- [ ] Settings page accessible
- [ ] Can toggle watermark on/off
- [ ] Can update hospital name
- [ ] Can upload logo with preview
- [ ] Settings save successfully
- [ ] DICOM upload triggers watermark
- [ ] Two series created (original + watermarked)
- [ ] Watermarked series has footer
- [ ] Footer contains logo and hospital name
- [ ] Original series unchanged
- [ ] Toggle off stops watermarking

---

## Quick Commands

**Restart services:**
```bash
cd /home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS
docker restart dokterteknoris-orthanc dokterteknoris-app
```

**Check service status:**
```bash
docker ps | grep dokterteknoris
```

**View app logs:**
```bash
docker logs -f dokterteknoris-app
```

**View Orthanc logs:**
```bash
docker logs -f dokterteknoris-orthanc
```

**Access database:**
```bash
docker exec -it dokterteknoris-db psql -U postgres -d dokterteknoris
```

---

## Expected Behavior

### When Watermark is ON:
- Every DICOM image received creates 2 series
- Original preserved in Series 1
- Watermarked version in Series 2 (marked "WATERMARKED")
- Footer added below image (not overlay)

### When Watermark is OFF:
- Only original series created
- No watermarked version
- No processing overhead

---

## Performance Notes

- **Single Image**: ~2-5 seconds
- **10 Images**: ~20-50 seconds
- **100 Images**: ~3-8 minutes

Processing is asynchronous, so Orthanc remains responsive.

---

## Support

For issues, check:
1. Documentation: `/docs/2026-01-10-dicom-watermark-implementation.md`
2. Logs: `docker logs dokterteknoris-orthanc`
3. Settings: `http://localhost:5000/settings`
