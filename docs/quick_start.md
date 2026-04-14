# Quick Start: DICOM Router Satu Sehat

## Setup Awal

### 1. Copy Environment File

```bash
cp .env.example .env
```

Kredensial Satu Sehat sudah ter-konfigurasi di `.env.example`:
- Organization ID: `100025754`
- Client ID: `FFbVc15s4acQNhMyJmeiG8Al1mi0OOyDLNPM91HrnKqsMHc3`
- Client Secret: `SsJDs7vm0p9abpWYN1i5GelB0RuSPiht0KShhU94SJ73TiNEKUnxoQLadNLKzByU`

### 2. Jalankan Aplikasi

```bash
# Aktifkan virtual environment
source venv/bin/activate

# Jalankan Flask
python run.py
```

### 3. Akses Dashboard

1. Buka browser: `http://localhost:5000`
2. Login dengan credentials Anda
3. Klik menu **"DICOM Router Satu Sehat"** di sidebar

## Cara Menggunakan

### Mendaftarkan DICOM Router ke Orthanc

1. **Verifikasi Konfigurasi**
   - AE Title: `SATUSEHAT` ✓
   - Host: `dicom-router.satusehat.kemkes.go.id` ✓
   - Port: `11112` ✓
   - Organization ID: `100025754` ✓

2. **Test Koneksi** (Opsional)
   - Klik tombol "Test Koneksi"
   - Tunggu notifikasi sukses/gagal

3. **Daftarkan ke Orthanc**
   - Nama modality: `SATUSEHAT_ROUTER` (atau sesuai keinginan)
   - Klik tombol "Daftarkan ke Orthanc"
   - Tunggu notifikasi "Modality berhasil didaftarkan"

4. **Verifikasi**
   - Klik "Cek Status Modality"
   - Atau buka Orthanc Explorer → Configuration → Modalities

### Mengirim DICOM ke Satu Sehat

Setelah modality terdaftar, ada 3 cara mengirim DICOM:

#### A. Dari Dashboard DokterTeknoRIS
1. Isi Study Instance UID dan Patient ID
2. Klik "Kirim Test DICOM"

#### B. Dari Orthanc Explorer
1. Buka study yang ingin dikirim
2. Klik "Send to DICOM modality"
3. Pilih "SATUSEHAT_ROUTER"
4. Klik Send

#### C. Otomatis dari Modality
Konfigurasi modality (CT/MR/CR) untuk auto-forward ke `SATUSEHAT_ROUTER`

## Troubleshooting

### Orthanc Status: Disconnected
- Pastikan Orthanc running di `http://localhost:8042`
- Cek username/password di `.env`

### Gagal Daftarkan Modality
- Pastikan Orthanc accessible
- Cek log error di console
- Verifikasi credentials Orthanc

### DICOM Gagal Terkirim
- Pastikan network bisa akses `dicom-router.satusehat.kemkes.go.id:11112`
- Cek firewall settings
- Verifikasi credentials Satu Sehat masih valid

## File yang Dimodifikasi

```
app/
├── dashboard/
│   └── routes.py                    # +15 lines (route + config)
├── api/
│   └── routes.py                    # +311 lines (Orthanc endpoints)
└── templates/
    ├── base.html                    # +7 lines (menu item)
    └── dashboard/
        └── dicom_router.html        # NEW FILE (complete page)

config.py                            # +12 lines (Satu Sehat config)
.env.example                         # +9 lines (credentials)
```

## API Endpoints Baru

```
GET    /api/v1/orthanc/system
GET    /api/v1/orthanc/modalities
GET    /api/v1/orthanc/modalities/{name}
POST   /api/v1/orthanc/modalities
DELETE /api/v1/orthanc/modalities/{name}
```

## Next Steps

1. **Test dengan Orthanc Real**
   - Pastikan Orthanc running
   - Daftarkan DICOM Router
   - Test kirim DICOM

2. **Monitoring**
   - Pantau status pengiriman
   - Cek log di Orthanc
   - Verifikasi data sampai ke Satu Sehat

3. **Production Deployment**
   - Update `.env` di server
   - Restart aplikasi
   - Test end-to-end

## Support

Jika ada masalah:
1. Cek log aplikasi Flask
2. Cek log Orthanc
3. Review dokumentasi di `walkthrough.md`
4. Hubungi tim support Satu Sehat untuk masalah API
