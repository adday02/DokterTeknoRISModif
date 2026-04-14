# Troubleshooting: Cannot Login to Web Dashboard

## Problem
Tidak bisa login dengan username `admin` dan password `admin123` setelah deployment di komputer lain.

## Possible Causes

### 1. Password Salah
**Pastikan menggunakan password yang benar:**
- Username: `admin`
- Password: `admin123` (BUKAN `admin`)

### 2. Admin User Belum Dibuat

Jika deployment baru dan admin user belum dibuat, jalankan:

```bash
# Masuk ke container
docker compose exec app flask create-admin

# Atau restart deployment dari awal
docker compose down -v
rm .db_initialized
./deploy.sh
```

### 3. Database Tidak Terinisialisasi

Cek apakah database sudah diinisialisasi:

```bash
# Cek log container
docker compose logs app | grep -i "admin"

# Cek database
docker compose exec db psql -U postgres dokterteknoris -c "SELECT username, email FROM users;"
```

Jika tidak ada user, inisialisasi manual:

```bash
docker compose exec app flask db upgrade
docker compose exec app flask create-admin
```

### 4. Browser Cache

Hapus cache browser atau coba di incognito/private mode.

## Quick Fix

Jalankan perintah ini untuk memastikan admin user ada:

```bash
cd /path/to/DokterTeknoRIS
docker compose exec app flask create-admin
```

Output yang benar:
```
Admin user created: admin / admin123
```

Jika muncul:
```
Admin user already exists.
```

Berarti user sudah ada, coba login lagi dengan:
- Username: `admin`
- Password: `admin123`

## Reset Complete (Nuclear Option)

Jika masih tidak bisa, reset semua:

```bash
# PERINGATAN: Ini akan menghapus semua data!
docker compose down -v
rm .db_initialized
./deploy.sh
```

Setelah deployment selesai, coba login dengan `admin` / `admin123`.

## Verifikasi Login

Setelah berhasil login, segera:
1. Ganti password admin
2. Buat user baru jika diperlukan
3. Backup database

```bash
# Backup database
docker exec dokterteknoris-db pg_dump -U postgres dokterteknoris > backup_$(date +%Y%m%d).sql
```
