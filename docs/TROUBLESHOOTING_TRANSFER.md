# Troubleshooting: Menu Transfer Tidak Bisa Mengambil dari PACS Lain

## Masalah
Menu Transfer tidak bisa query/retrieve data dari server PACS lain (remote modality).

> **Catatan**: Untuk transfer data antar server Orthanc (migrasi data), lihat [ORTHANC_TRANSFER_GUIDE.md](ORTHANC_TRANSFER_GUIDE.md)


## Checklist Diagnosis

### 1. Pastikan Admin User Sudah Dibuat

**Jalankan script:**
```bash
cd /path/to/DokterTeknoRIS
./create_admin.sh
```

Atau manual:
```bash
docker compose exec app flask create-admin
```

Login dengan:
- Username: `admin`
- Password: `admin123`

---

### 2. Konfigurasi DICOM Modalities di Orthanc

Transfer menu membutuhkan konfigurasi remote PACS di Orthanc.

**Cara 1: Via Web Interface**

1. Buka http://localhost:8042
2. Login: `orthanc` / `orthanc`
3. Klik **Configuration** → **Modalities**
4. Tambahkan remote PACS dengan format:
   ```json
   {
     "REMOTE_PACS": ["AET_REMOTE", "IP_ADDRESS", PORT]
   }
   ```

**Cara 2: Via orthanc.json**

Edit file `orthanc/orthanc.json`:

```json
{
  "DicomModalities": {
    "ORTHANC_LAMA": ["ORTHANC", "100.82.224.3", 4242],
    "PACS_RS": ["PACS_RS", "192.168.1.100", 4242]
  }
}
```

Restart Orthanc:
```bash
docker compose restart orthanc
```

---

### 3. Test Koneksi ke Remote PACS

**Via Orthanc Web UI:**

1. Buka http://localhost:8042
2. Klik **Query/Retrieve**
3. Pilih modality remote
4. Coba query dengan Patient ID atau tanggal

**Via Command Line:**

```bash
# Test C-ECHO (ping DICOM)
docker compose exec orthanc /usr/local/bin/findscu \
  -aec ORTHANC_LAMA \
  -aet ORTHANC \
  100.82.224.3 4242

# Test C-FIND (query)
docker compose exec orthanc /usr/local/bin/findscu \
  -aec ORTHANC_LAMA \
  -aet ORTHANC \
  -k QueryRetrieveLevel=STUDY \
  -k PatientID="*" \
  100.82.224.3 4242
```

---

### 4. Periksa Konfigurasi di DokterTeknoRIS

**Cek apakah DICOM Modalities sudah terdaftar:**

1. Login ke web dashboard
2. Buka menu **Modalities** (atau **Konfigurasi PACS**)
3. Pastikan ada modality dengan:
   - **AE Title**: Sesuai dengan remote PACS
   - **IP & Port**: Benar
   - **Active**: Dicentang

**Atau via API:**

```bash
curl http://localhost:5000/api/v1/dicom-modalities?active_only=true
```

Response yang benar:
```json
{
  "success": true,
  "data": [
    {
      "aet": "ORTHANC_LAMA",
      "name": "PACS Lama",
      "host": "100.82.224.3",
      "port": 4242,
      "active": true
    }
  ]
}
```

---

### 5. Test Transfer Menu

1. Buka menu **Transfer**
2. Pilih **Source Modality** (PACS)
3. Isi kriteria pencarian:
   - Patient ID, atau
   - Tanggal (7 hari terakhir sudah di-set default)
4. Klik **Cari Data**

**Error yang mungkin muncul:**

| Error | Penyebab | Solusi |
|-------|----------|--------|
| "Belum ada PACS terkonfigurasi" | Tidak ada modality di database | Tambahkan di menu Modalities |
| "Gagal memuat list PACS" | API error | Cek log: `docker compose logs app` |
| "Data tidak ditemukan" | Query tidak ada hasil | Coba kriteria lain atau cek koneksi |
| "Terjadi kesalahan koneksi" | Network/firewall issue | Cek firewall, ping IP remote PACS |

---

### 6. Debug dengan Browser Console

Buka browser console (F12) saat di halaman Transfer:

```javascript
// Cek apakah modalities ter-load
console.log(document.getElementById('modality').options);

// Test API query manual
fetch('/api/v1/orthanc/transfer/query?modality=ORTHANC_LAMA&patient_id=*')
  .then(r => r.json())
  .then(d => console.log(d));
```

---

### 7. Periksa Log Aplikasi

```bash
# Log aplikasi Flask
docker compose logs -f app

# Log Orthanc
docker compose logs -f orthanc

# Cari error spesifik
docker compose logs app | grep -i "transfer\|query\|retrieve"
```

---

## Quick Fix Steps

**Jika menu Transfer masih kosong atau error:**

```bash
# 1. Pastikan admin user ada
./create_admin.sh

# 2. Tambahkan remote PACS via Orthanc web
# Buka http://localhost:8042 → Configuration → Modalities

# 3. Restart semua container
docker compose restart

# 4. Test lagi di menu Transfer
```

---

## Contoh Konfigurasi Lengkap

**File: orthanc/orthanc.json**

```json
{
  "Name": "DokterTeknoRIS-Orthanc",
  "DicomAet": "ORTHANC",
  "DicomPort": 4242,
  
  "DicomModalities": {
    "ORTHANC_LAMA": ["ORTHANC", "100.82.224.3", 4242],
    "PACS_RUMAHSAKIT": ["PACS_RS", "192.168.1.100", 4242]
  },
  
  "RemoteAccessAllowed": true,
  "AuthenticationEnabled": true,
  "RegisteredUsers": {
    "orthanc": "orthanc"
  }
}
```

**Restart setelah edit:**
```bash
docker compose restart orthanc
```

---

## Verifikasi Akhir

Setelah konfigurasi:

- [ ] Admin user bisa login (admin/admin123)
- [ ] Menu Transfer bisa dibuka
- [ ] Dropdown "Source Modality" ada pilihan PACS
- [ ] Bisa klik "Cari Data" tanpa error
- [ ] Hasil query muncul (jika ada data di remote PACS)
- [ ] Tombol "Ambil" berfungsi untuk transfer

---

## Bantuan Lebih Lanjut

Jika masih bermasalah, kirimkan:

1. Screenshot error di browser
2. Log dari: `docker compose logs app | tail -100`
3. Konfigurasi modality yang sudah ditambahkan
4. Output dari: `curl http://localhost:5000/api/v1/dicom-modalities`
