# Panduan Penggunaan Generative AI (LLaVA) - DokterTeknoRIS

Dokumen ini menjelaskan cara menggunakan fitur **Generative AI** yang baru ditambahkan untuk membuat laporan radiologis otomatis dari gambar DICOM.

## 🌟 Fitur Utama

- **Analisis Gambar Otomatis**: Mengidentifikasi anatomi dan kemungkinan kelainan pada gambar.
- **Visual Question Answering (VQA)**: Menggunakan model *Large Language Model* (LLM) multimodal untuk "melihat" gambar.
- **Laporan Terstruktur**: Menghasilkan deskripsi **Temuan** dan **Kesan** secara otomatis.
- **Bahasa Indonesia**: Output laporan disajikan dalam Bahasa Indonesia formal medis.

---

## 🚀 Cara Menggunakan

### 1. Akses Menu Unmatched Studies
Fitur ini utamanya tersedia untuk studi yang belum matched (baru masuk dari modality/Orthanc).
1. Buka Dashboard DokterTeknoRIS.
2. Klik ikon lonceng notifikasi atau menu **Unmatched Studies**.

### 2. Buka Detail Studi
1. Pilih salah satu studi dari daftar.
2. Klik tombol **AI Analysis** (ikon robot/mikroskop) pada tabel atau detail.

### 3. Generate Laporan
1. Pada modal yang muncul, Anda akan melihat preview gambar DICOM.
2. Klik tombol **"Generate AI Report"** (atau ikon serupa).
3. **Tunggu beberapa saat** (10-30 detik tergantung GPU server).
4. Hasil analisis akan muncul di kotak teks di sebelah kanan gambar.

### 4. Review & Konfirmasi
- Laporan yang dihasilkan adalah **DRAFT**.
- Dokter Radiolog **WAJIB** memverifikasi kebenaran laporan.
- Jika sesuai, teks dapat disalin atau disimpan ke sistem (jika fitur save diaktifkan).

---

## ⚠️ Batasan & Troubleshooting

### Kualitas Analisis
Model AI (LLaVA v1.5 7B Quantized) memiliki keterbatasan:
- **Halusinasi**: Kadang bisa salah mengidentifikasi sisi kiri/kanan atau organ kecil.
- **Resolusi**: Model melihat resolusi 224x224 atau 336x336, detail halus mungkin terlewat.
- **Disclaimer**: Selalu gunakan sebagai opini kedua/asisten, bukan pengganti dokter.

### Masalah Umum

| Masalah | Penyebab | Solusi |
|---------|----------|--------|
| **Analysis Failed / Error 500** | Format gambar tidak didukung (misal JPEG Lossless) | Admin perlu install `pylibjpeg` di server (sudah diperbaiki) |
| **Output Bahasa Inggris** | Prompt tidak terkirim dengan benar | Pastikan Backend sudah versi terbaru |
| **Kalimat Berulang** | Parameter model kurang pas | Admin sudah set `rep_penalty` di server |
| **Loading Terus Menerus** | Server AI sibuk / GPU penuh | Tunggu sebentar dan coba lagi |

---

## 🛠️ Informasi Teknis (Untuk Admin)

Fitur ini membutuhkan 2 komponen server yang berjalan:

1. **AI Server (Port 8000)**
   - Menjalankan model `ggml-model-q4_k.gguf` (LLaVA).
   - Dijalankan dengan perintah: `uvicorn ai_server.main:app --port 8000`
   - Membutuhkan dependency: `llama-cpp-python`, `pylibjpeg` family.

2. **Backend Server (Port 5000)**
   - Flask App berkomunikasi dengan AI Server via HTTP POST.
   - Endpoint: `/api/v1/ai/analyze/<uid>`
