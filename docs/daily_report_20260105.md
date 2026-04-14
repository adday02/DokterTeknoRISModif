# Laporan Pengerjaan - 5 Januari 2026

Berikut adalah rangkuman pekerjaan yang telah diselesaikan hari ini untuk proyek **DokterTeknoRIS**.

## 1. Fitur Baru: Edit Profil Admin
Menambahkan kemampuan bagi pengguna (khususnya admin) untuk mengubah informasi akun mereka sendiri melalui dashboard.

*   **Menu Baru**: Menambahkan ikon "Gear/Setting" di sidebar sebelah profil user.
*   **Halaman Edit Profil**:
    *   Form ganti **Nama Lengkap**.
    *   Form ganti **Username**.
    *   Form ganti **Password** (Opsional).
*   **Keamanan**: Mewajibkan input "Password Saat Ini" untuk menyimpan perubahan.

## 2. Perbaikan Deployment (Deploy Script & Docker)
Memperbaiki masalah saat men-deploy aplikasi ke komputer/server lain yang memiliki struktur folder sedikit berbeda.

*   **Docker Compose (`docker-compose.yml`)**:
    *   Mengubah build context dari `..` (parent) menjadi `.` (current directory) agar kompatibel di berbagai struktur folder.
    *   Memperbaiki path volume worklist dari `../worklists` menjadi `./worklists`.
*   **Auto-Deploy Script (`deploy.sh`)**:
    *   Menambahkan mekanisme **Force Remove** (`docker rm -f`) untuk container lama sebelum membuat container baru. Hal ini mencegah error "Conflict name already in use" yang sering terjadi saat redeploy.
    *   Menambahkan logging debug untuk memantau proses penghapusan container.

## 3. Konfigurasi Server (Troubleshooting)
Panduan untuk mengatasi masalah umum saat setup di server baru:

*   **Koneksi Database Error**: Jika muncul error `OperationalError ... connection refused` ke `localhost`, solusinya adalah mengubah `DATABASE_URL` di file `.env`. Hostnya harus diganti dari `localhost` menjadi `db` (nama service docker).
    *   *Salah*: `... @localhost:5432 ...`
    *   *Benar*: `... @db:5432 ...`
*   **Lokasi Konfigurasi Orthanc**: File `orthanc.json` berada di `DokterTeknoRIS/orthanc/orthanc.json`. Gunakan file ini untuk mengatur `DicomModalities` (lawan bicara DICOM) dan `OrthancPeers`.

## File yang Diubah
*   `app/templates/base.html` (Menu sidebar)
*   `app/templates/dashboard/profile.html` (Halaman baru)
*   `app/dashboard/routes.py` (Logika backend profil)
*   `docker-compose.yml` (Konfigurasi path build & volume)
*   `deploy.sh` (Script auto-deploy)
