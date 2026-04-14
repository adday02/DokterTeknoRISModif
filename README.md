# DokterTeknoRIS

Radiology Information System (RIS) dengan fitur Modality Worklist untuk integrasi dengan Orthanc DICOM Server.

## 📋 Fitur

- **Dashboard Login**: Sistem autentikasi untuk akses dashboard
- **Worklist Management**: Buat dan kelola jadwal pemeriksaan radiologi
- **Patient Management**: Kelola data pasien
- **Study Types**: Kelola jenis pemeriksaan/modalitas
- **Modality Management**: Kelola perangkat DICOM yang dapat query worklist
- **DICOM Worklist**: Generate file worklist DICOM untuk Orthanc
- **REST API**: API lengkap dengan dokumentasi Swagger & autentikasi

## 🛠️ Tech Stack

- **Backend**: Flask, Flask-SQLAlchemy, Flask-Login, Flask-Migrate
- **Database**: PostgreSQL
- **DICOM**: pydicom, pynetdicom
- **PACS**: Orthanc (with DICOMweb & Stone Web Viewer)
- **Frontend**: Tailwind CSS, JavaScript
- **Integration**: Satu Sehat API, DICOM Router

## ⚡ Quick Start

```bash
# Clone & Deploy
git clone <repository-url> DokterTeknoRIS
cd DokterTeknoRIS
chmod +x deploy.sh
./deploy.sh

# Access aplikasi
# Web: http://localhost:5000 (admin/admin123)
# Orthanc: http://localhost:8042 (orthanc/orthanc)
```

> **Login Default Web Dashboard:**  
> Username: `admin` | Password: `admin123`


## 📚 Documentation

Dokumentasi lengkap tersedia di folder [`docs/`](docs/):

- **[Quick Start Guide](docs/quick_start.md)** - Panduan cepat setup dan usage
- **[API Documentation](docs/API_DOCUMENTATION.md)** - REST API endpoints & Swagger
- **[Feature Roadmap](docs/feature_roadmap.md)** - 23 fitur yang bisa ditambahkan
- **[PACS Viewer Guide](docs/walkthrough.md)** - Implementasi PACS Viewer
- [AI Features Explained](docs/ai_features_explained.md) - AI untuk radiologi
- [**Generative AI Guide**](docs/user_guide_genai.md) - Panduan penggunaan LLaVA/VQA
- [Satu Sehat Integration](docs/satusehat_test_results.md) - DICOM Router setup

**Quick Links:**
- 📖 [Full Documentation Index](docs/README.md)
- 🔗 [Swagger API](http://localhost:5000/api/docs)
- 🖼️ [Orthanc Viewer](http://localhost:8042/ui/app/)

---

## 🚀 QUICK DEPLOYMENT

### Prasyarat
- Docker & Docker Compose installed
- Git (optional)

### Deployment Otomatis (Recommended)

```bash
# Clone repository
git clone <repository-url> DokterTeknoRIS
cd DokterTeknoRIS

# Jalankan script deployment
chmod +x deploy.sh
./deploy.sh
```

**Script akan otomatis:**
1. ✅ Membuat file `.env` dengan wizard interaktif
2. ✅ Meminta kredensial yang diperlukan (atau gunakan default)
3. ✅ Build dan start semua Docker containers
4. ✅ Inisialisasi database
5. ✅ Setup auto-restart on boot

**Kredensial yang akan ditanyakan:**
- Database Password (default: `password_db_dummy`)
- Orthanc Username/Password (default: `orthanc/orthanc`)
- Satu Sehat credentials (optional)

> [!TIP]
> Tekan ENTER untuk menggunakan nilai default. Untuk production, gunakan password yang kuat!

### Login Default Aplikasi Web

Setelah deployment selesai, akses aplikasi di **http://localhost:5000**

**Login credentials:**
- **Username**: `admin`
- **Password**: `admin123`

> [!IMPORTANT]
> Segera ganti password admin setelah login pertama kali!

### Akses Layanan

- 🌐 **Web Dashboard**: http://localhost:5000 (admin/admin123)
- 🏥 **Orthanc PACS**: http://localhost:8042 (orthanc/orthanc)
- 📡 **DICOM Router**: http://localhost:8080
- 📚 **API Docs**: http://localhost:5000/api/docs

### Dokumentasi Lengkap

- 📖 [Deployment Guide](docs/DEPLOYMENT_GUIDE.md) - Panduan deployment lengkap
- 💡 [Deployment Examples](docs/DEPLOYMENT_EXAMPLE.md) - Contoh skenario deployment
- 🔧 [Development Guide](docs/DEVELOPMENT_GUIDE.md) - Panduan pengembangan

---

## 📖 MANUAL PENGGUNAAN

### Login Dashboard

1. Buka http://localhost:5000
2. Login dengan kredensial default:
   - **Username**: `admin`
   - **Password**: `admin123`
3. Ganti password setelah login pertama (disarankan)

### Mengelola Pasien

1. Klik menu **Pasien** di sidebar
2. Klik **Tambah Pasien** untuk menambah data baru
3. Isi form:
   - **ID Pasien**: Nomor rekam medis (unik)
   - **Nama Lengkap**: Nama pasien
   - **Tanggal Lahir**: Format YYYY-MM-DD
   - **Jenis Kelamin**: L/P
   - **Telepon & Alamat**: Opsional

### Mengelola Jenis Pemeriksaan

1. Klik menu **Jenis Pemeriksaan**
2. Klik **Tambah Pemeriksaan**
3. Isi form:
   - **Kode**: Kode unik pemeriksaan (CT-HEAD-001)
   - **Deskripsi**: Nama pemeriksaan
   - **Modalitas**: CT, MR, CR, US, dll
   - **Durasi**: Estimasi waktu (menit)

### Mengelola Modality

1. Klik menu **Modality** di sidebar
2. Klik **Tambah Modality**
3. Isi form:
   - **AE Title**: Identifier DICOM (maks 16 karakter)
   - **Nama**: Nama perangkat
   - **Tipe**: CT, MR, CR, US, dll
   - **IP Address & Port**: Alamat jaringan
   - **Query Worklist**: Aktifkan jika modality dapat query worklist

### Membuat Worklist (Jadwal Pemeriksaan)

1. Klik menu **Worklist**
2. Klik **Tambah Jadwal**
3. Pilih:
   - **Pasien**: Pilih dari daftar
   - **Pemeriksaan**: Pilih jenis pemeriksaan
   - **Tanggal & Waktu**: Jadwal pelaksanaan
   - **AE Title Stasiun**: Modality yang dituju (opsional)
   - **Dokter Pengirim**: Nama dokter (opsional)
4. Klik **Simpan**
5. File worklist (.wl) otomatis dibuat di folder `/worklists`

### Mengakses dari Modality DICOM

Dari modality (CT, MR, dll), lakukan C-FIND query ke Orthanc:
- **Host**: IP server
- **Port**: 4242
- **AE Title**: ORTHANC

---

## 💻 PANDUAN PENGEMBANGAN

Untuk panduan teknis lengkap mengenai setup, arsitektur, database, dan cara kontribusi, silakan baca dokumentasi terpisah:

👉 **[PANDUAN PENGEMBANGAN LENGKAP (docs/DEVELOPMENT_GUIDE.md)](docs/DEVELOPMENT_GUIDE.md)**

Panduan tersebut mencakup:
- Arsitektur Sistem (dengan diagram)
- Setup Environment Lokal
- Struktur Database & User Permissions
- Integrasi Orthanc
- Troubleshooting

---

## 🔐 API Authentication

API menggunakan Basic Auth atau Bearer Token:

```bash
# Basic Auth
curl -u admin:admin123 http://localhost:5000/api/v1/patients

# Bearer Token
curl -H "Authorization: Bearer admin-token-secret-key-12345" \
     http://localhost:5000/api/v1/patients
```

Default credentials:
- **admin** / admin123
- **operator** / operator123

---

## 📝 License

MIT License
