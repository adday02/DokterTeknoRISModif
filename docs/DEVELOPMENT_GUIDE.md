# 💻 Panduan Pengembangan DokterTeknoRIS

Dokumen ini berisi informasi teknis mendalam untuk pengembang yang ingin berkontribusi atau memodifikasi aplikasi DokterTeknoRIS.

## 🏗️ Arsitektur Sistem

DokterTeknoRIS menggunakan arsitektur **Monolithic** dengan Flask sebagai core framework, yang terintegrasi dengan berbagai layanan eksternal via Docker.

```mermaid
graph TD
    User[User / Browser] -->|HTTP/HTTPS| Nginx[Nginx Reverse Proxy]
    Nginx -->|Port 5000| Flask[Flask App]
    Nginx -->|Port 8042| Orthanc[Orthanc PACS]
    
    subgraph "Docker Network"
        Flask -->|SQLAlchemy| DB[(PostgreSQL)]
        Flask -->|REST API| Orthanc
        Flask -->|Generate File| Worklists[Folder Worklists]
        Orthanc -->|Read File| Worklists
        Modality[Modality CT/MR] -->|DICOM C-FIND| Orthanc
        
        Flask -->|REST API| DicomRouter[DICOM Router Satu Sehat]
    end
```

### Komponen Utama

1.  **Flask App (`app/`)**: Backend logic, UI Dashboard, dan REST API.
2.  **PostgreSQL**: Database relasional untuk menyimpan data pasien, user, log, dll.
3.  **Orthanc**: Server PACS open-source untuk menerima/mengirim gambar DICOM dan melayani Modality Worklist.
4.  **DICOM Router**: Middleware khusus untuk integrasi dengan Satu Sehat (Kemenkes).

---

## 🛠️ Setup Environment Lokal

### Prasyarat
- Python 3.11+
- Docker & Docker Compose
- Git

### Langkah Instalasi

1.  **Clone Repository**
    ```bash
    git clone https://github.com/username/DokterTeknoRIS.git
    cd DokterTeknoRIS
    ```

2.  **Konfigurasi Environment**
    Salin `.env.example` ke `.env` dan sesuaikan:
    ```bash
    cp .env.example .env
    # Edit ORTHANC_URL, DATABASE_URL, dll jika perlu
    ```

3.  **Jalankan Layanan Pendukung (DB & Orthanc)**
    ```bash
    docker compose up -d db orthanc
    ```

4.  **Setup Virtual Environment & Run Flask**
    ```bash
    python -m venv venv
    source venv/bin/activate  # Windows: venv\Scripts\activate
    pip install -r requirements.txt
    
    # Inisialisasi DB
    flask init-db
    flask seed-db
    
    # Jalankan
    python run.py
    ```

---

## 📂 Struktur Database

Aplikasi menggunakan **SQLAlchemy ORM**. File model ada di `app/models.py`.

### Tabel Utama

| Model | Fungsi | Relasi Penting |
| :--- | :--- | :--- |
| **`User`** | Manajemen pengguna dashboard | - |
| **`Patient`** | Data demografis pasien | `1-to-Many` dengan `Worklist` |
| **`Worklist`** | Jadwal pemeriksaan (Order) | `Many-to-1` dengan `Patient`, `Study` |
| **`Study`** | Jenis pemeriksaan (Exam Type) | - |
| **`Modality`** | Perangkat radiologi (Modalitas) | - |

### Skema User & Hak Akses (Baru)

Sistem User Management (v2) menggunakan **Role-Based Access Control (RBAC)** sederhana yang diperluas dengan **Granular Permissions**.

- **Kolom `role`**:
    - `'admin'`: Superuser, akses penuh ke semua rute & menu.
    - `'operator'`: User biasa, akses dibatasi oleh `menu_permissions`.
- **Kolom `menu_permissions` (JSON)**:
    - Menyimpan list kode menu yang diizinkan untuk operator.
    - Contoh: `['worklists', 'patients', 'modalities']`

#### Implementasi Security
Decorator `@permission_required(menu_code)` di `app/dashboard/routes.py` memastikan user hanya bisa mengakses endpoint yang diizinkan.

```python
@dashboard_bp.route('/modalities')
@login_required
@permission_required('modalities')  # Hanya user dengan izin 'modalities' bisa akses
def modalities():
    ...
```

---

## 🔌 Integrasi Orthanc

**Orthanc** dikonfigurasi via `orthanc/orthanc.json`. Integrasi Worklist bekerja dengan cara:

1.  **Flask** generate file `.wl` (format DICOM) ke folder `worklists/`.
2.  Folder `worklists/` di-mount ke container Orthanc.
3.  **Orthanc** dikonfigurasi plugin Worklist untuk membaca folder tersebut.
4.  **Modality** melakukan query C-FIND ke Orthanc untuk mengambil daftar pasien hari ini.

---

## 🐛 Troubleshooting & Debugging

### Aplikasi Crash / Tidak Bisa Diakses
1.  Cek status container: `docker compose ps`
2.  Cek log aplikasi: `docker logs dokterteknoris-app`
3.  Jika ada error import/syntax, perbaiki code lalu restart container:
    ```bash
    docker restart dokterteknoris-app
    ```

### Masalah Koneksi Database
- Pastikan `DATABASE_URL` di `.env` menggunakan hostname `db` (jika dalam docker) atau `localhost` (jika run manual).
- Cek koneksi: `docker exec -it dokterteknoris-app flask db current`

### Masalah Izin File Worklist
- Pastikan folder `worklists/` memiliki izin tulis (`chmod 777 worklists/`) agar Flask bisa menulis file dan Orthanc bisa membacanya.

---

## 📝 Menambah Fitur Baru

1.  **Model**: Tambahkan class di `app/models.py`. Jalankan `flask db migrate` & `flask db upgrade`.
2.  **Route**: Tambahkan endpoint di `app/dashboard/routes.py`. Gunakan decorator `@login_required`.
3.  **Template**: Buat HTML di `app/templates/dashboard/`. Extends `base.html`.
4.  **Sidebar**: Tambahkan menu di `app/templates/base.html` (bungkus dengan `has_permission`).
5.  **Migrasi Permission**: Update `PERMISSION_CHOICES` di form user agar admin bisa assign hak akses baru.

---

*Dibuat pada: 5 Januari 2026*
*Oleh: Tim Pengembang DokterTeknoRIS*
