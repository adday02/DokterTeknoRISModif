# Contoh Deployment DokterTeknoRIS

## Skenario 1: Deployment Baru (Pertama Kali)

Ketika menjalankan `./deploy.sh` untuk pertama kali, script akan memandu Anda membuat file `.env`:

```bash
$ ./deploy.sh

==========================================================
   AUTODEPLOY DOKTERTEKNORIS
==========================================================
Fri Jan 10 13:30:00 WIB 2026

[0/4] Checking Docker Compose...
Using: docker compose

[1/4] Pulling latest code...
Already up to date.

[2/6] Checking environment configuration...
File .env tidak ditemukan. Membuat konfigurasi baru...

==========================================================
   KONFIGURASI ENVIRONMENT
==========================================================

Silakan masukkan kredensial yang diperlukan:
(Tekan ENTER untuk menggunakan nilai default yang ditampilkan)

Database Password [password_db_dummy]: mySecurePassword123
Database Name [dokterteknoris]: 

Generating random SECRET_KEY...

Orthanc Username [orthanc]: 
Orthanc Password [orthanc]: orthancSecure456

Konfigurasi Satu Sehat (opsional - tekan ENTER untuk skip):
Organization ID [100025754]: 100012345
Client ID [kosongkan jika tidak ada]: ABC123XYZ
Client Secret [kosongkan jika tidak ada]: SECRET789DEF

✓ File .env berhasil dibuat!

CATATAN PENTING:
- Database Password: mySecurePassword123
- Orthanc Username: orthanc
- Orthanc Password: orthancSecure456
- Admin Login (Web): admin / admin123

Simpan kredensial ini di tempat yang aman!

Tekan ENTER untuk melanjutkan deployment...
```

Setelah menekan ENTER, deployment akan berlanjut otomatis.

---

## Skenario 2: Menggunakan Semua Default

Jika Anda ingin menggunakan semua nilai default, cukup tekan ENTER untuk setiap prompt:

```bash
Database Password [password_db_dummy]: ⏎
Database Name [dokterteknoris]: ⏎
Orthanc Username [orthanc]: ⏎
Orthanc Password [orthanc]: ⏎
Organization ID [100025754]: ⏎
Client ID [kosongkan jika tidak ada]: ⏎
Client Secret [kosongkan jika tidak ada]: ⏎
```

File `.env` akan dibuat dengan semua nilai default.

---

## Skenario 3: Deployment Ulang (File .env Sudah Ada)

Jika file `.env` sudah ada, script akan langsung melanjutkan deployment tanpa bertanya lagi:

```bash
$ ./deploy.sh

==========================================================
   AUTODEPLOY DOKTERTEKNORIS
==========================================================
Fri Jan 10 14:00:00 WIB 2026

[0/4] Checking Docker Compose...
Using: docker compose

[1/4] Pulling latest code...
Already up to date.

[2/6] Checking environment configuration...
✓ File .env sudah ada.

[3/5] Ensuring Docker service starts on boot...
Docker service enabled for auto-start on boot.

[4/5] Rebuilding and restarting containers...
...
```

---

## Tips Deployment

### 1. Backup Kredensial

Setelah deployment pertama kali, **simpan kredensial** yang ditampilkan:

```bash
# Simpan ke file (opsional)
cat > ~/dokterteknoris_credentials.txt << EOF
Database Password: mySecurePassword123
Orthanc Username: orthanc
Orthanc Password: orthancSecure456
Admin Web Login: admin / admin123
EOF

chmod 600 ~/dokterteknoris_credentials.txt
```

### 2. Ganti Password Default Admin

Setelah login pertama kali ke web interface, segera ganti password admin:

1. Login dengan `admin / admin123`
2. Buka menu **Settings** atau **User Management**
3. Ganti password admin

### 3. Deployment di Server Production

Untuk server production, gunakan password yang kuat:

```bash
Database Password: [gunakan password kompleks]
Orthanc Password: [gunakan password kompleks]
```

Jangan gunakan default `password_db_dummy` atau `orthanc` di production!

### 4. Update Konfigurasi Satu Sehat

Jika belum punya kredensial Satu Sehat saat deployment pertama, Anda bisa update nanti:

```bash
# Edit file .env
nano .env

# Update bagian Satu Sehat
SATUSEHAT_ORG_ID=your_org_id
SATUSEHAT_CLIENT_ID=your_client_id
SATUSEHAT_CLIENT_SECRET=your_client_secret

# Restart aplikasi
docker compose restart app
```

---

## Troubleshooting

### Script Tidak Bisa Membuat .env

Jika ada error saat membuat `.env`, buat manual:

```bash
cp .env.example .env
nano .env
```

Edit nilai-nilai yang diperlukan, lalu jalankan `./deploy.sh` lagi.

### Lupa Password Database

Password database tersimpan di file `.env`:

```bash
cat .env | grep POSTGRES_PASSWORD
```

### Reset Semua Konfigurasi

Untuk mulai dari awal:

```bash
# Stop dan hapus semua data
docker compose down -v

# Hapus file .env dan flag
rm .env .db_initialized

# Deploy ulang
./deploy.sh
```

**PERINGATAN**: Ini akan menghapus semua data di database!
