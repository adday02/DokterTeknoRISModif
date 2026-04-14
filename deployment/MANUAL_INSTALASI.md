# Panduan Instalasi DokterTeknoRIS

Dokumen ini menjelaskan cara melakukan instalasi aplikasi DokterTeknoRIS di server baru.

## Persyaratan Sistem

Sebelum memulai, pastikan server memenuhi persyaratan berikut:
1.  **Sistem Operasi**: Linux (Ubuntu 20.04/22.04 LTS disarankan)
2.  **Docker**: Versi terbaru (Docker Engine + Docker Compose Plugin)
3.  **Koneksi Internet**: Diperlukan untuk mengunduh Docker image.

## Komponen Docker Image

Aplikasi ini menggunakan container berikut:
1.  **App Server**: `python:3.11-slim` (Custom build dari source code)
2.  **Database**: `postgres:15-alpine`
3.  **Orthanc PACS**: `jodogne/orthanc-plugins:latest`

## Langkah Instalasi

### 1. Salin Aplikasi

Salin seluruh folder project `DokterTeknoRIS` ke server tujuan (misalnya ke `/opt/dokterteknoris` atau home directory user).

```bash
# Contoh jika menggunakan SCP dari komputer lokal
scp -r DokterTeknoRIS user@server_ip:/home/user/
```

### 2. Masuk ke Direktori Deployment

Buka terminal di server dan masuk ke folder `deployment` yang ada di dalam project.

```bash
cd DokterTeknoRIS/deployment
```

### 3. Jalankan Script Instalasi

Jalankan script `install.sh` untuk memulai proses setup otomatis.

```bash
chmod +x install.sh
./install.sh
```

Script ini akan:
- Memeriksa apakah Docker sudah terinstall.
- Membuat file konfigurasi `.env` dari template `.env.prod`.
- Membuat folder penyimpanan data yang diperlukan.
- Membangun dan menjalankan container Docker.

### 4. Konfigurasi (PENTING)

Setelah instalasi awal berhasil atau sebelum menjalankan di production, **WAJIB** mengubah kredensial default.

Edit file `.env` di dalam folder `deployment`:

```bash
nano .env
```

Ubah nilai-nilai berikut:
- `SECRET_KEY`: Ganti dengan string acak yang panjang.
- `POSTGRES_PASSWORD`: Ganti password database.
- `DATABASE_URL`: Sesuaikan password database di URL ini juga (`postgresql://postgres:PASSWORD_BARU@db...`).
- `ORTHANC_USERNAME` / `ORTHANC_PASSWORD`: Isi jika ingin mengaktifkan autentikasi Orthanc.

Setelah mengubah konfigurasi, restart aplikasi:

```bash
docker compose -f docker-compose.prod.yml up -d
```

## Manajemen Aplikasi

Semua perintah dijalankan dari dalam folder `deployment`.

- **Melihat Status Container**:
  ```bash
  docker compose -f docker-compose.prod.yml ps
  ```

- **Melihat Log Aplikasi**:
  ```bash
  docker compose -f docker-compose.prod.yml logs -f
  ```

- **Mematikan Aplikasi**:
  ```bash
  docker compose -f docker-compose.prod.yml down
  ```

- **Update Aplikasi**:
  Jika ada update source code (misal via git pull di folder root), jalankan build ulang:
  ```bash
  docker compose -f docker-compose.prod.yml up -d --build
  ```
