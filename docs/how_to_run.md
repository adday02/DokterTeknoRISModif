# Panduan Menjalankan DokterTeknoRIS

Panduan lengkap untuk menjalankan aplikasi DokterTeknoRIS di lingkungan development maupun production.

---

## 📋 Daftar Isi

1. [Prasyarat](#prasyarat)
2. [Cara 1: Menjalankan dengan Docker (Recommended)](#cara-1-menjalankan-dengan-docker-recommended)
3. [Cara 2: Menjalankan Manual (Development)](#cara-2-menjalankan-manual-development)
4. [Verifikasi Instalasi](#verifikasi-instalasi)
5. [Perintah-Perintah Berguna](#perintah-perintah-berguna)
6. [Troubleshooting](#troubleshooting)

---

## Prasyarat

### Untuk Docker (Cara 1)
- Docker Engine 20.10+
- Docker Compose 2.0+
- Port tersedia: 5000, 5432, 8042, 4242

### Untuk Manual (Cara 2)
- Python 3.9+
- Docker (untuk PostgreSQL dan Orthanc)
- pip dan virtualenv

---

## Cara 1: Menjalankan dengan Docker (Recommended)

Cara ini paling mudah karena semua komponen (Flask, PostgreSQL, Orthanc) berjalan di Docker.

### Langkah 1: Masuk ke Folder Project

```bash
cd /home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS
```

### Langkah 2: Jalankan Semua Services

```bash
docker-compose up -d
```

Perintah ini akan menjalankan:
- **Flask App** (DokterTeknoRIS) di port 5000
- **PostgreSQL Database** di port 5432
- **Orthanc DICOM Server** di port 8042 (HTTP) dan 4242 (DICOM)

### Langkah 3: Cek Status Container

```bash
docker-compose ps
```

Output yang diharapkan:
```
NAME                      STATUS    PORTS
dokterteknoris-app        Up        0.0.0.0:5000->5000/tcp
dokterteknoris-db         Up        0.0.0.0:5432->5432/tcp
dokterteknoris-orthanc    Up        0.0.0.0:4242->4242/tcp, 0.0.0.0:8042->8042/tcp
```

### Langkah 4: Inisialisasi Database (Hanya Sekali)

**PENTING:** Langkah ini hanya perlu dilakukan **saat pertama kali** menjalankan aplikasi.

```bash
# Inisialisasi struktur database
docker-compose exec app flask init-db

# Isi database dengan data awal (user admin, dll)
docker-compose exec app flask seed-db
```

### Langkah 5: Akses Aplikasi

Buka browser dan akses:

| Service | URL | Kredensial |
|---------|-----|------------|
| **Dashboard RIS** | http://localhost:5000 | Username: `admin`<br>Password: `admin123` |
| **API Documentation** | http://localhost:5000/api/docs | - |
| **Orthanc Explorer** | http://localhost:8042 | Username: `orthanc`<br>Password: `orthanc` |

### Langkah 6: Konfigurasi Auto-Start (Opsional)

Docker container sudah dikonfigurasi dengan `restart: unless-stopped`, artinya container akan **otomatis jalan** saat sistem boot.

Untuk memastikan Docker service juga jalan otomatis:

```bash
# Enable Docker service auto-start
sudo systemctl enable docker

# Verifikasi status
sudo systemctl status docker
```

Setelah konfigurasi ini, saat server restart, semua container (Flask, PostgreSQL, Orthanc) akan otomatis jalan tanpa perlu manual start.

**Cara kerja:**
- `restart: unless-stopped` = Container akan restart otomatis kecuali di-stop manual
- Docker service enabled = Docker daemon jalan saat boot
- Hasilnya = Aplikasi selalu available setelah server restart

---

## Cara 2: Menjalankan Manual (Development)

Cara ini cocok untuk development, di mana Flask app berjalan langsung di host (bukan di Docker), tetapi PostgreSQL dan Orthanc tetap di Docker.

### Langkah 1: Masuk ke Folder Project

```bash
cd /home/salimmulyana/development/python/dokterteknoris/DokterTeknoRIS
```

### Langkah 2: Aktifkan Virtual Environment

```bash
source venv/bin/activate
```

Jika virtual environment belum ada, buat dulu:

```bash
python3 -m venv venv
source venv/bin/activate
pip install -r requirements.txt
```

### Langkah 3: Jalankan Database dan Orthanc

```bash
docker-compose up -d db orthanc
```

### Langkah 4: Inisialisasi Database (Hanya Sekali)

```bash
flask init-db
flask seed-db
```

### Langkah 5: Jalankan Flask Development Server

```bash
python run.py
```

Output yang diharapkan:
```
 * Running on http://127.0.0.1:5000
 * Restarting with stat
 * Debugger is active!
```

### Langkah 6: Akses Aplikasi

Sama seperti Cara 1, akses di:
- Dashboard: http://localhost:5000
- API Docs: http://localhost:5000/api/docs
- Orthanc: http://localhost:8042

---

## Verifikasi Instalasi

### 1. Cek Koneksi Database

```bash
# Jika menggunakan Docker (Cara 1)
docker-compose exec app flask shell

# Jika manual (Cara 2)
flask shell
```

Kemudian di Python shell:

```python
from app import db
from app.models import User

# Cek jumlah user
print(User.query.count())  # Harus > 0 jika seed-db sudah dijalankan

# Cek user admin
admin = User.query.filter_by(username='admin').first()
print(admin.username)  # Output: admin

exit()
```

### 2. Cek Orthanc

Buka browser ke http://localhost:8042 dan pastikan Orthanc Explorer muncul.

### 3. Cek API

```bash
curl http://localhost:5000/api/v1/health
```

Output yang diharapkan:
```json
{
  "status": "healthy",
  "database": "connected",
  "orthanc": "connected"
}
```

---

## Perintah-Perintah Berguna

### Docker Commands

```bash
# Lihat logs semua container
docker-compose logs -f

# Lihat logs hanya Flask app
docker-compose logs -f app

# Lihat logs hanya database
docker-compose logs -f db

# Lihat logs hanya Orthanc
docker-compose logs -f orthanc

# Stop semua services
docker-compose down

# Stop dan hapus semua data (HATI-HATI: Data database akan hilang!)
docker-compose down -v

# Restart semua services
docker-compose restart

# Restart hanya Flask app
docker-compose restart app

# Rebuild image (jika ada perubahan Dockerfile)
docker-compose up -d --build

# Masuk ke container Flask
docker-compose exec app bash

# Masuk ke database PostgreSQL
docker-compose exec db psql -U postgres -d dokterteknoris

# Cek restart policy container (untuk verifikasi auto-start)
docker inspect dokterteknoris-app dokterteknoris-db dokterteknoris-orthanc \
  --format='{{.Name}}: {{.HostConfig.RestartPolicy.Name}}'
```

### Flask Commands

```bash
# Jika menggunakan Docker
docker-compose exec app flask <command>

# Jika manual
flask <command>
```

Available commands:

```bash
# Inisialisasi database
flask init-db

# Seed database dengan data awal
flask seed-db

# Buat user baru
flask create-user <username> <password>

# Database migration
flask db migrate -m "Description"
flask db upgrade
flask db downgrade

# Flask shell (Python REPL dengan app context)
flask shell
```

### Development Commands

```bash
# Format code dengan black
black app/

# Linting dengan flake8
flake8 app/

# Run tests (jika ada)
pytest

# Run tests dengan coverage
pytest --cov=app --cov-report=html
```

---

## Troubleshooting

### Problem: Port sudah digunakan

**Error:**
```
Error starting userland proxy: listen tcp4 0.0.0.0:5000: bind: address already in use
```

**Solusi:**

```bash
# Cek proses yang menggunakan port
sudo lsof -i :5000

# Kill proses tersebut
sudo kill -9 <PID>

# Atau ubah port di docker-compose.yml
# Ganti "5000:5000" menjadi "5001:5000"
```

### Problem: Database connection error

**Error:**
```
sqlalchemy.exc.OperationalError: could not connect to server
```

**Solusi:**

```bash
# Pastikan database container running
docker-compose ps db

# Restart database
docker-compose restart db

# Cek logs database
docker-compose logs db

# Jika manual, pastikan DATABASE_URL benar di .env
# DATABASE_URL=postgresql://postgres:postgres@localhost:5432/dokterteknoris
```

### Problem: Orthanc tidak bisa diakses

**Error:**
```
Connection refused to http://localhost:8042
```

**Solusi:**

```bash
# Pastikan Orthanc container running
docker-compose ps orthanc

# Restart Orthanc
docker-compose restart orthanc

# Cek logs Orthanc
docker-compose logs orthanc

# Cek konfigurasi Orthanc
docker-compose exec orthanc cat /etc/orthanc/orthanc.json
```

### Problem: Flask app tidak bisa import module

**Error:**
```
ModuleNotFoundError: No module named 'flask'
```

**Solusi:**

```bash
# Pastikan virtual environment aktif
source venv/bin/activate

# Install ulang dependencies
pip install -r requirements.txt

# Jika menggunakan Docker, rebuild image
docker-compose up -d --build
```

### Problem: Migration error

**Error:**
```
alembic.util.exc.CommandError: Target database is not up to date
```

**Solusi:**

```bash
# Upgrade database ke versi terbaru
flask db upgrade

# Jika masih error, cek status migration
flask db current

# Lihat history migration
flask db history

# Downgrade ke versi sebelumnya (jika perlu)
flask db downgrade
```

### Problem: Permission denied saat akses worklists folder

**Error:**
```
PermissionError: [Errno 13] Permission denied: '/worklists'
```

**Solusi:**

```bash
# Buat folder worklists jika belum ada
mkdir -p worklists

# Ubah permission
chmod 777 worklists

# Atau ubah ownership
sudo chown -R $USER:$USER worklists
```

### Problem: Docker Compose command not found

**Error:**
```
docker-compose: command not found
```

**Solusi:**

```bash
# Jika menggunakan Docker Compose V2
docker compose up -d

# Atau install docker-compose
sudo apt-get update
sudo apt-get install docker-compose-plugin
```

---

## Tips & Best Practices

### 1. Development Workflow

```bash
# 1. Pull latest code
git pull

# 2. Update dependencies
pip install -r requirements.txt

# 3. Run migrations
flask db upgrade

# 4. Restart app
docker-compose restart app
# atau
python run.py
```

### 2. Backup Database

```bash
# Backup database
docker-compose exec db pg_dump -U postgres dokterteknoris > backup_$(date +%Y%m%d).sql

# Restore database
docker-compose exec -T db psql -U postgres dokterteknoris < backup_20251230.sql
```

### 3. Clean Start

Jika ingin mulai dari awal (fresh install):

```bash
# Stop dan hapus semua data
docker-compose down -v

# Hapus folder migrations (opsional)
rm -rf migrations/

# Jalankan ulang
docker-compose up -d

# Inisialisasi database
docker-compose exec app flask init-db
docker-compose exec app flask seed-db
```

### 4. Production Deployment

Untuk production, gunakan script deployment:

```bash
./deploy.sh
```

Script ini akan:
1. Pull latest code
2. Rebuild Docker images
3. Run migrations
4. Restart services

---

## Informasi Tambahan

### Struktur Services

```
┌─────────────────────────────────────────┐
│         DokterTeknoRIS Stack            │
├─────────────────────────────────────────┤
│                                         │
│  ┌──────────────┐  ┌──────────────┐   │
│  │  Flask App   │  │   Orthanc    │   │
│  │  Port: 5000  │  │  Port: 8042  │   │
│  │              │  │  Port: 4242  │   │
│  └──────┬───────┘  └──────┬───────┘   │
│         │                  │            │
│         └────────┬─────────┘            │
│                  │                      │
│         ┌────────▼────────┐            │
│         │   PostgreSQL    │            │
│         │   Port: 5432    │            │
│         └─────────────────┘            │
│                                         │
└─────────────────────────────────────────┘
```

### Environment Variables

File `.env` berisi konfigurasi penting:

```env
# Flask
FLASK_APP=run.py
FLASK_ENV=development
SECRET_KEY=your-secret-key

# Database
DATABASE_URL=postgresql://postgres:postgres@db:5432/dokterteknoris

# Orthanc
ORTHANC_URL=http://orthanc:8042
ORTHANC_USERNAME=orthanc
ORTHANC_PASSWORD=orthanc

# Worklist
WORKLIST_DIR=/worklists

# Satu Sehat (opsional)
SATUSEHAT_ORG_ID=100025754
SATUSEHAT_CLIENT_ID=your-client-id
SATUSEHAT_CLIENT_SECRET=your-client-secret
```

---

## Dokumentasi Terkait

- [Quick Start Guide](quick_start.md) - Panduan cepat DICOM Router
- [API Documentation](API_DOCUMENTATION.md) - REST API endpoints
- [Feature Roadmap](feature_roadmap.md) - Fitur yang bisa ditambahkan
- [PACS Viewer Guide](walkthrough.md) - Implementasi PACS Viewer
- [AI Features](ai_features_explained.md) - AI untuk radiologi

---

## Support

Jika mengalami masalah:

1. Cek logs aplikasi: `docker-compose logs -f`
2. Cek dokumentasi di folder `docs/`
3. Review troubleshooting di atas
4. Buka issue di repository

---

**Selamat menggunakan DokterTeknoRIS! 🏥**
