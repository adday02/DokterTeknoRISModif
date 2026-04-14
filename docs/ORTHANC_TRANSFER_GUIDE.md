# Transfer Data Antar Server Orthanc

## Skenario: Transfer dari Orthanc Lama ke Orthanc Baru

### Setup
- **Server Lama**: Systemd service, port 4343, AET "ORTHANC"
- **Server Baru**: Docker container, port 4242, AET "ORTHANC"
- **Data**: ~303 GB, 12,942 studies

---

## Metode 1: Copy Database Langsung (TERCEPAT)

### Langkah-langkah:

**1. Cari lokasi database server lama:**
```bash
sudo cat /etc/orthanc/orthanc.json | grep -E "StorageDirectory|IndexDirectory"
```

Contoh output: `/var/lib/orthanc/db-v6`

**2. Cari lokasi volume Docker server baru:**
```bash
docker inspect dokterteknoris-orthanc | grep -A 20 Mounts
```

Contoh output: `/var/lib/docker/volumes/dokterteknoris_orthanc-db/_data`

**3. Stop kedua server:**
```bash
# Stop Docker Orthanc baru
docker stop dokterteknoris-orthanc

# Stop Orthanc lama
sudo systemctl stop orthanc
```

**4. Backup data server baru (opsional):**
```bash
sudo cp -r /var/lib/docker/volumes/dokterteknoris_orthanc-db/_data \
           /var/lib/docker/volumes/dokterteknoris_orthanc-db/_data.backup
```

**5. Copy database:**
```bash
# Hapus data lama di server baru
sudo rm -rf /var/lib/docker/volumes/dokterteknoris_orthanc-db/_data/*

# Copy dari server lama ke baru (dengan progress)
sudo rsync -avh --progress /var/lib/orthanc/db-v6/ \
           /var/lib/docker/volumes/dokterteknoris_orthanc-db/_data/
```

**6. Set permission:**
```bash
sudo chown -R 999:999 /var/lib/docker/volumes/dokterteknoris_orthanc-db/_data/
```

**7. Start server baru:**
```bash
docker start dokterteknoris-orthanc
```

**8. Verifikasi:**
```bash
# Tunggu beberapa detik
sleep 10

# Cek statistik
curl -s -u orthanc:orthanc http://localhost:8042/statistics | jq .
```

---

## Metode 2: Transfer via DICOM Protocol (C-MOVE)

### Konfigurasi

**A. Edit orthanc.json di server baru (Docker):**

Lokasi: `/home/user/dokterteknoris/DokterTeknoRIS/orthanc/orthanc.json`

```json
{
  "DicomModalities": {
    "ORTHANC_LAMA": [
      "ORTHANC",
      "172.17.0.1",
      "4343"
    ]
  }
}
```

> **Catatan**: Gunakan `172.17.0.1` (Docker gateway) bukan `localhost` atau `127.0.0.1`

**B. Restart container:**
```bash
docker restart dokterteknoris-orthanc
```

**C. Test koneksi:**
```bash
curl -u orthanc:orthanc http://localhost:8042/modalities/ORTHANC_LAMA/echo -X POST
```

Output sukses: `{}`

### Transfer Data

**Opsi 1: C-MOVE (Pull dari server baru)**

```bash
curl -u orthanc:orthanc http://localhost:8042/modalities/ORTHANC_LAMA/move -X POST -d '{
  "Level": "Study",
  "TargetAet": "ORTHANC",
  "Resources": []
}'
```

**Opsi 2: Query + Retrieve**

```bash
# Step 1: Query semua studies
QUERY_ID=$(curl -s -u orthanc:orthanc \
  http://localhost:8042/modalities/ORTHANC_LAMA/query -X POST \
  -d '{"Level": "Study", "Query": {}}' | jq -r '.ID')

echo "Query ID: $QUERY_ID"

# Step 2: Lihat jumlah studies
curl -s -u orthanc:orthanc \
  http://localhost:8042/queries/$QUERY_ID/answers | jq 'length'

# Step 3: Retrieve semua
curl -u orthanc:orthanc \
  http://localhost:8042/queries/$QUERY_ID/retrieve -X POST -d '"ORTHANC"'
```

**Opsi 3: C-STORE (Push dari server lama)**

Edit orthanc.json di server lama, tambahkan:

```json
{
  "DicomModalities": {
    "ORTHANC_BARU": [
      "ORTHANC",
      "127.0.0.1",
      "4242"
    ]
  }
}
```

Restart dan transfer:

```bash
sudo systemctl restart orthanc

curl -u orthanc:orthanc http://localhost:8043/modalities/ORTHANC_BARU/store \
  -X POST -d '{"Synchronous": false, "Resources": []}'
```

### Monitor Progress

**Real-time monitoring:**

```bash
watch -n 3 'echo "==================================" && \
echo "SERVER LAMA (Total):" && \
curl -s -u orthanc:orthanc http://localhost:8043/statistics | \
jq "{Studies: .CountStudies, Patients: .CountPatients, Size_GB: (.TotalDiskSizeMB/1024 | round)}" && \
echo "" && \
echo "SERVER BARU (Progress):" && \
curl -s -u orthanc:orthanc http://localhost:8042/statistics | \
jq "{Studies: .CountStudies, Patients: .CountPatients, Size_GB: (.TotalDiskSizeMB/1024 | round)}"'
```

**Simple progress:**

```bash
while true; do
  clear
  echo "========== TRANSFER PROGRESS =========="
  LAMA=$(curl -s -u orthanc:orthanc http://localhost:8043/statistics | jq -r .CountStudies)
  BARU=$(curl -s -u orthanc:orthanc http://localhost:8042/statistics | jq -r .CountStudies)
  echo "Server Lama : $LAMA studies"
  echo "Server Baru : $BARU studies"
  PROGRESS=$(echo "scale=2; $BARU/$LAMA*100" | bc)
  echo "Progress    : $PROGRESS%"
  sleep 3
done
```

---

## Troubleshooting

### Error: "Connection refused"

**Penyebab**: Docker container tidak bisa akses localhost host machine

**Solusi**: Gunakan IP Docker gateway `172.17.0.1`

```bash
# Cek IP gateway
ip addr show docker0 | grep inet
```

### Error: "Unknown host: host.docker.internal"

**Solusi**: Gunakan IP gateway langsung (`172.17.0.1`) bukan `host.docker.internal`

### Transfer lambat atau timeout

**Solusi**: Gunakan metode copy database langsung (Metode 1)

### Data tidak masuk setelah C-MOVE

**Cek**:
1. Apakah echo berhasil?
2. Apakah AET benar?
3. Lihat log Orthanc: `docker logs dokterteknoris-orthanc`

---

## Perbandingan Metode

| Metode | Kecepatan | Kompleksitas | Downtime |
|--------|-----------|--------------|----------|
| **Copy Database** | ⚡⚡⚡ Sangat cepat | Mudah | Ya (kedua server) |
| **C-MOVE** | 🐌 Lambat | Sedang | Tidak |
| **C-STORE** | 🐌 Lambat | Sedang | Tidak |

**Rekomendasi**: 
- Data besar (>100GB): Gunakan **Copy Database**
- Data kecil atau server production: Gunakan **C-MOVE/C-STORE**

---

## Checklist Transfer

- [ ] Backup data server lama
- [ ] Backup data server baru (jika ada)
- [ ] Test koneksi DICOM (echo)
- [ ] Jalankan transfer
- [ ] Monitor progress
- [ ] Verifikasi jumlah studies sama
- [ ] Test akses data di server baru
- [ ] Update konfigurasi aplikasi ke server baru
- [ ] Matikan server lama (setelah yakin data lengkap)

---

## Integrasi dengan DokterTeknoRIS

Setelah transfer selesai, update menu Transfer di DokterTeknoRIS:

1. Login ke dashboard
2. Buka menu **Modalities** atau **Konfigurasi PACS**
3. Tambahkan remote PACS jika belum ada
4. Test di menu **Transfer**

Atau via API:

```bash
curl http://localhost:5000/api/v1/dicom-modalities?active_only=true
```
