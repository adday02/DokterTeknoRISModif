# DokterTeknoRIS Deployment Guide

Panduan ini menjelaskan cara men-deploy aplikasi DokterTeknoRIS (Dashboard + Orthanc) di komputer server baru.

## Prerequisites

Pastikan server tujuan sudah terinstall:
1.  **Docker Engine** & **Docker Compose**
    - [Install Docker on Ubuntu](https://docs.docker.com/engine/install/ubuntu/)
    - [Install Docker on Windows](https://docs.docker.com/desktop/install/windows-install/)
2.  **Git** (untuk clone repository)

## Installation Steps

### 1. Clone repository ini ke server:
   ```bash
   git clone https://root@gitlab.doktertekno.com/root/dokterteknoris.git
   cd dokterteknoris
   ```
   *Saat diminta password, masukkan token/password Git Anda.*
*Atau copy folder project secara manual via flashdisk/network share.*

### 2. Konfigurasi Environment
Buat file `.env` (jika belum ada) berdasarkan contoh.
```bash
cp .env.example .env
```
Pastikan setting di `.env` sesuai kebutuhan, terutama jika port 8042 (Orthanc) atau 5000 (App) bentrok.

### 3. Setup Direktori
Pastikan folder untuk data persisten ada (akan auto-create oleh Docker, tapi baik untuk dipastikan):
```bash
mkdir -p worklists
mkdir -p orthanc/scripts
```
Pastikan file `orthanc/orthanc.json` dan `orthanc/scripts/webhook.lua` ada di tempatnya.

### 4. Jalankan Aplikasi
Jalankan service menggunakan Docker Compose:
```bash
docker-compose up -d --build
```
- `-d`: Detached mode (background)
- `--build`: Build ulang image Python

Tunggu beberapa saat hingga semua container running (`docker ps`):
- `dokterteknoris-app`
- `dokterteknoris-orthanc`
- `dokterteknoris-db`

### 5. Inisialisasi Database (Wajib)
Setelah container berjalan pertama kali, Anda perlu membuat tabel database dan user admin default.
Jalankan perintah berikut:

```bash
# Buat tabel
docker-compose exec app flask init-db

# Isi data awal (User Admin + Study default)
docker-compose exec app flask seed-db
```
**Default Login:**
- Username: `admin`
- Password: `admin123`

### 6. Verifikasi
Buka browser dan akses:
- **Dashboard**: `http://IP_SERVER:5000` (Login default: admin/admin atau sesuai DB)
- **Orthanc**: `http://IP_SERVER:8042` (Login: orthanc/orthanc)

## Java SIMRS Client Setup

Untuk menghubungkan aplikasi Java (SIMRS) di client ke server ini:

1.  Buka source code Java (`DlgCariPermintaanRadiologi.java`).
2.  Cari variabel konfigurasi API URL.
3.  Ubah `MWL_API_URL` mengarah ke IP Server baru.
    ```java
    // Contoh
    private String MWL_API_URL = "http://192.168.1.100:5000"; 
    ```
4.  Recompile/Build aplikasi Java.

## Troubleshooting

- **Akses Ditolak/Network Error**:
    - Cek Firewall server (pastikan port 5000 dan 8042 open).
    - Cek koneksi dari client ke server (`ping IP_SERVER`).

- **Orthanc tidak mengirim Webhook**:
    - Cek logs: `docker logs -f dokterteknoris-orthanc`
    - Pastikan script Lua terload: "Reading Lua script: /etc/orthanc/scripts/webhook.lua"

- **Update Code**:
    - `git pull`
    - `docker-compose up -d --build` (Wajib restart container setelah update code python/lua)

### 9. Auto Deployment
Untuk mempermudah update di masa depan, gunakan script `deploy.sh`.

1. Berikan izin eksekusi:
   ```bash
   chmod +x deploy.sh
   ```
2. Jalankan script untuk update:
   ```bash
   ./deploy.sh
   ```

Script ini akan:
- (Opsional) Pull update dari Git.
- Restart container dengan build terbaru.
- Otomatis inialisasi database jika belum pernah dijalankan (via file penanda `.db_initialized`).
- Membersihkan image bekas (cleanup).
