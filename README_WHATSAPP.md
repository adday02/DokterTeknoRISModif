# Dokumentasi Integrasi WhatsApp DokterTeknoRIS

Fitur ini memungkinkan DokterTeknoRIS untuk mengirimkan notifikasi otomatis ke Grup WhatsApp setiap kali ada studi DICOM baru yang diterima oleh Orthanc PACS.

## Fitur Utama
1. **Notifikasi Otomatis**: Mengirim pesan saat studi baru diterima (via Orthanc Webhook).
2. **Konversi Gambar Cerdas**:
   - Mendukung format DICOM standar via `pydicom`.
   - **Auto-Correction untuk YBR**: Otomatis mendeteksi dan memperbaiki warna hijau pada gambar USG format `YBR_FULL`.
   - **Multi-frame Support**: Otomatis mengambil frame pertama untuk Angiografi/USG bergerak.
3. **Pengaturan via UI**: Konfigurasi URL Gateway, Group ID, dan Toggle Otomatis bisa diatur di halaman Settings.

## Konfigurasi
Masuk ke menu **Settings** -> **WhatsApp Gateway** untuk mengatur:
- **WhatsApp Gateway URL**: Alamat server WhatsApp API (contoh: `http://localhost:3000` atau URL publik).
  - *Catatan Docker*: Jika diisi `localhost`, sistem otomatis merutekan ke `172.21.0.1` (host network) agar bisa tembus keluar container.
- **WhatsApp Group ID**: ID grup tujuan notifikasi (contoh: `120363023023@g.us`).
- **Auto Notify**: Aktifkan untuk pengiriman otomatis.

## Alur Teknis
1. **Orthanc** menerima gambar DICOM.
2. Script Lua `webhook.lua` mendeteksi event `OnStoredInstance`.
3. Lua mengirim webhook internal ke Flask App: `POST /api/v1/internal/orthanc/on-stored`.
4. **Flask App** (via `WhatsAppService`):
   - Menerima request.
   - Mengambil file DICOM dari Orthanc.
   - Mengkonversi DICOM ke JPEG (termasuk koreksi warna YBR > RGB).
   - Mengirim gambar dan caption ke WhatsApp Gateway.
   - Proses berjalan di *background thread* untuk mencegah deadlock.

## Troubleshooting
Jika notifikasi tidak masuk:
1. **Cek Log App**:
   ```bash
   docker-compose logs --tail 100 app
   ```
   Cari kata kunci "WhatsApp notification result".
   
2. **Salah Warna (Hijau/Biru)**:
   - Sistem sudah dilengkapi auto-correct. Pastikan log menampilkan `Converting YBR_FULL to RGB`.

3. **Koneksi Gagal**:
   - Pastikan Gateway WhatsApp nyala.
   - Jika `Connection Refused` di log, pastikan IP host benar (sistem menggunakan 172.21.0.1 secara default untuk Docker).

## Script Lua
Script `orthanc/scripts/webhook.lua` menggabungkan logika:
- **Webhook Notifikasi** (OnStoredInstance)
- **Watermark** (OnStoredInstance)
- **Dashboard Update** (OnStableStudy)
