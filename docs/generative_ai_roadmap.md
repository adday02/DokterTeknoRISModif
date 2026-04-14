# Roadmap: Generative AI untuk Radiologi (Automated Reporting)

Dokumen ini menjelaskan roadmap implementasi Generative AI untuk menghasilkan laporan radiologi (*Radiology Reports*) yang lengkap secara otomatis, mencakup "Findings" (Temuan) dan "Impression" (Kesan).

## Visi
Menciptakan asisten AI yang dapat "melihat" gambar medis dan menulis draft laporan awal yang akurat, terstruktur, dan bergaya bahasa medis profesional, untuk kemudian diverifikasi oleh Dokter Radiologi.

---

## Phase 1: Visual Question Answering (VQA) & Image Captioning
**Fokus**: Mengajarkan AI untuk mendeskripsikan apa yang dilihatnya secara visual.

Model klasifikasi (seperti DenseNet yang kita gunakan sekarang) hanya mengeluarkan output "Normal/Pneumonia". VQA akan mengeluarkan teks deskriptif.

### Teknologi
-   **LLaVA-Med (Large Language and Vision Assistant for BioMedicine)**: Model open-source yang dituning khusus untuk menjawab pertanyaan biomedis dari gambar.
-   **BioMedGPT**: Model multimodal skala besar.

### Implementasi
1.  **Image Encoder**: Mengubah gambar DICOM menjadi vector embedding.
2.  **Prompting**: Memberikan instruksi ke model, contoh: *"Describe the findings in this Chest X-Ray regarding lung opacities."*
3.  **Output**: AI menghasilkan teks mentah, misal: *"There is a patchy opacity in the right lower lobe."*

---

## Phase 2: LLM Integration & Report Structuring
**Fokus**: Mengubah deteksi visual mentah menjadi laporan standar RSNA/ACR.

Temuan visual dari Phase 1 seringkali masih kasar. Kita butuh LLM (Large Language Model) untuk menyusunnya menjadi narasi yang koheren.

### Teknologi
-   **Cloud**: GPT-4 Vision (OpenAI) atau Gemini 1.5 Pro (Google). Paling akurat dan mudah diintegrasikan, namun perlu pertimbangan privasi data pasien.
-   **On-Premise (Local)**: Llama 3 (70B) atau Mixtral 8x7B. Menjamin privasi data 100%, tapi butuh hardware server yang sangat kuat.

### Workflow
1.  Input: Teks visual dari Phase 1 + Metadata Pasien (Umur, Gender, Keluhan).
2.  Process: LLM menyusun kalimat medis.
3.  Output: Laporan terstruktur.
    ```text
    FINDINGS:
    Lungs: Proper inflation. Patchy opacity noted in right lower lobe.
    Heart: Normal heart size and silhouette.
    ...
    IMPRESSION:
    Findings suggestive of right lower lobe pneumonia.
    ```

---

## Phase 3: RAG (Retrieval Augmented Generation)
**Fokus**: Personalisasi gaya penulisan laporan sesuai standar Rumah Sakit.

Setiap rumah sakit atau dokter punya gaya bahasa preferensi. RAG memungkinkan AI "mencontek" contoh laporan masa lalu yang mirip.

### Implementasi
1.  **Daftar Pustaka Laporan**: Menyimpan ribuan laporan lama yang sudah dianonymize ke dalam Vector Database (ChromaDB / Milvus).
2.  **Retrieval**: Saat ada pasien baru dengan kondisi "Pneumonia", sistem mencari 5 laporan pneumonia terbaik yang pernah dibuat sebelumnya.
3.  **Generation**: LLM menulis laporan baru dengan meniru gaya bahasa dari 5 contoh tersebut.

---

## Kebutuhan Infrastruktur (Hardware)

Untuk menjalankan sistem ini secara lokal (On-Premise) agar data pasien aman:

### Minimum (Proof of Concept)
-   **GPU**: 1x NVIDIA RTX 4090 (24GB VRAM)
-   **Model**: LLaVA-Med 7B (4-bit quantized)
-   **Kecepatan**: Agak lambat (~10-20 detik per laporan)

-   **Kecepatan**: Agak lambat (~10-20 detik per laporan)

### Opsi Hemat (GPU Gaming 16GB VRAM)
Jika Anda memiliki GPU dengan 16GB VRAM (misal RTX 4080 / 4060 Ti 16GB), kita masih BISA menjalankan Generative AI dengan teknik **Quantization**:

-   **Teknologi**: Menggunakan model format **GGUF (4-bit / 8-bit)** atau **AWQ**.
-   **Model**:
    -   **LLaVA v1.5 7B (4-bit)**: Hanya memakan **~8-10 GB VRAM**.
    -   **Llama-3 8B (Instruct)**: Hanya memakan **~6 GB VRAM**.
-   **Trade-off**: Akurasi sedikit turun (sekitar 2-5%) dibanding versi full, tapi kecepatan tetap ngebut dan muat di memori 16GB.
-   **Kesimpulan**: **16GB CUKUP** untuk menjalankan model "Small to Medium" (7B - 13B parameters) versi terkompresi.

### Production Grade (RS Tipe B/A)
-   **GPU**: 2x NVIDIA A100 (80GB VRAM) atau 4x NVIDIA L40S
-   **Model**: LLaVA-Med 13B / Llama-3 70B
-   **Kecepatan**: Real-time (< 3 detik)

---

## Langkah Selanjutnya (Next Steps)
1.  Eksplorasi **LLaVA-Med** di server development (butuh GPU).
2.  Menyiapkan dataset laporan lama untuk *finetuning* atau RAG.
