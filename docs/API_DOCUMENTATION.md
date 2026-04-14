# DokterTeknoRIS REST API Documentation

Dokumentasi REST API untuk integrasi dengan aplikasi SIMRS Desktop (Java) untuk mengirim data permintaan radiologi.

## Base URL

```
http://192.168.88.130:5000/api/v1
```

## Authentication

API menggunakan **Basic Authentication** atau **Bearer Token**.

### Basic Auth
```
Authorization: Basic base64(username:password)
```
Default credentials: `admin:admin123`

### Java HttpURLConnection Example
```java
String credentials = "admin:admin123";
String encoded = Base64.getEncoder().encodeToString(credentials.getBytes());
connection.setRequestProperty("Authorization", "Basic " + encoded);
```

---

## Endpoints

### 1. Health Check

**GET** `/health`

Cek status API server.

**Response:**
```json
{
  "success": true,
  "message": "DokterTeknoRIS API is running",
  "version": "1.0.0"
}
```

---

### 2. Patients (Pasien)

#### 2.1 Get All Patients
**GET** `/patients`

**Response:**
```json
{
  "success": true,
  "total": 5,
  "data": [
    {
      "id": 1,
      "patient_id": "RM001",
      "patient_name": "BUDI SANTOSO",
      "birth_date": "1985-03-15",
      "sex": "M",
      "phone": "08123456789",
      "address": "Jl. Contoh No. 1"
    }
  ]
}
```

#### 2.2 Create Patient
**POST** `/patients`

**Headers:**
```
Content-Type: application/json
Authorization: Basic YWRtaW46YWRtaW4xMjM=
```

**Request Body:**
```json
{
  "patient_id": "RM001",
  "patient_name": "BUDI SANTOSO",
  "birth_date": "1985-03-15",
  "sex": "M",
  "phone": "08123456789",
  "address": "Jl. Contoh No. 1"
}
```

**Response:**
```json
{
  "success": true,
  "message": "Patient created successfully",
  "data": {
    "id": 1,
    "patient_id": "RM001",
    "patient_name": "BUDI SANTOSO"
  }
}
```

#### 2.3 Get Patient by ID
**GET** `/patients/{id}`

---

### 3. Studies (Jenis Pemeriksaan)

#### 3.1 Get All Studies
**GET** `/studies`

**Response:**
```json
{
  "success": true,
  "data": [
    {
      "id": 1,
      "study_code": "USG-ABD-001",
      "description": "USG Abdomen",
      "modality": "US",
      "body_part": "ABDOMEN",
      "duration_minutes": 20,
      "is_active": true
    }
  ]
}
```

---

### 4. Worklists (Jadwal Pemeriksaan) ⭐

Ini adalah endpoint utama untuk integrasi SIMRS.

#### 4.1 Get All Worklists
**GET** `/worklists`

**Query Parameters:**
- `date` (optional): Filter by date (YYYY-MM-DD)
- `status` (optional): SCHEDULED, IN_PROGRESS, COMPLETED, CANCELLED

**Example:** `/worklists?date=2025-12-23&status=SCHEDULED`

**Response:**
```json
{
  "success": true,
  "data": [
    {
      "id": 1,
      "accession_number": "ACC20251223001",
      "status": "SCHEDULED",
      "scheduled_date": "2025-12-23",
      "scheduled_time": "10:00:00",
      "scheduled_station_ae_title": "CS04",
      "referring_physician": "dr. Ahmad",
      "patient": {
        "id": 1,
        "patient_id": "RM001",
        "patient_name": "BUDI SANTOSO"
      },
      "study": {
        "id": 1,
        "study_code": "USG-ABD-001",
        "description": "USG Abdomen",
        "modality": "US"
      }
    }
  ]
}
```

#### 4.2 Create Worklist (UTAMA UNTUK SIMRS) ⭐
**POST** `/worklists`

Endpoint ini digunakan untuk mengirim permintaan pemeriksaan radiologi dari SIMRS.

**Headers:**
```
Content-Type: application/json
Authorization: Basic YWRtaW46YWRtaW4xMjM=
```

**Request Body:**
```json
{
  "patient_id": 1,
  "study_id": 1,
  "scheduled_date": "2025-12-23",
  "scheduled_time": "10:00:00",
  "scheduled_station_ae_title": "CS04",
  "scheduled_station_name": "USG Room 1",
  "referring_physician": "dr. Ahmad SpPD",
  "requested_procedure_id": "USG-001",
  "requested_procedure_description": "USG Abdomen atas indikasi nyeri perut"
}
```

**Field Descriptions:**
| Field | Type | Required | Description |
|-------|------|----------|-------------|
| patient_id | int | YES | ID pasien dari database |
| study_id | int | YES | ID jenis pemeriksaan |
| scheduled_date | string | YES | Tanggal jadwal (YYYY-MM-DD) |
| scheduled_time | string | NO | Waktu jadwal (HH:MM:SS) |
| scheduled_station_ae_title | string | NO | AET modality tujuan (max 16 char) |
| scheduled_station_name | string | NO | Nama ruangan |
| referring_physician | string | NO | Nama dokter pengirim |
| requested_procedure_id | string | NO | ID prosedur |
| requested_procedure_description | string | NO | Deskripsi/indikasi |

**Response (Success):**
```json
{
  "success": true,
  "message": "Worklist created successfully",
  "data": {
    "id": 1,
    "accession_number": "ACC20251223143052",
    "status": "SCHEDULED",
    "worklist_file": "./worklists/ACC20251223143052.wl"
  }
}
```

**Response (Error):**
```json
{
  "success": false,
  "message": "Patient not found"
}
```

#### 4.3 Update Worklist Status
**PATCH** `/worklists/{id}/status`

**Request Body:**
```json
{
  "status": "COMPLETED"
}
```

**Valid Status:** SCHEDULED, IN_PROGRESS, COMPLETED, CANCELLED

#### 4.4 Delete Worklist
**DELETE** `/worklists/{id}`

#### 4.5 Create Worklist Direct (SIMRS Integration) ⭐
**POST** `/worklists/simrs`

Endpoint khusus untuk integrasi langsung dengan SIMRS tanpa perlu ID relasi database internal.

**Request Body:**
```json
{
  "patient_id": "RM001",
  "patient_name": "BUDI SANTOSO",
  "birth_date": "1985-03-15",
  "sex": "M",
  "accession_number": "PR20251223001",
  "modality": "US",
  "scheduled_date": "2025-12-23",
  "scheduled_time": "10:00:00",
  "scheduled_station_ae_title": "CS04",
  "referring_physician": "dr. Ahmad SpPD",
  "procedure_description": "USG Abdomen"
}
```

**Field Descriptions:**
| Field | Type | Required | Description |
|-------|------|----------|-------------|
| patient_id | string | YES | No. Rekam Medis (No. RM) |
| patient_name | string | YES | Nama pasien UPPERCASE |
| birth_date | string | NO | Tanggal lahir (YYYY-MM-DD) |
| sex | string | NO | M/F |
| accession_number | string | YES | No. Order dari SIMRS |
| modality | string | YES | Jenis modality (CT/US/dll) |
| scheduled_date | string | YES | Tanggal jadwal (YYYY-MM-DD) |
| scheduled_time | string | NO | Waktu jadwal (HH:MM:SS) |
| scheduled_station_ae_title | string | NO | AET tujuan |
| referring_physician | string | NO | Dokter pengirim |
| procedure_description | string | NO | Deskripsi prosedur |

**Response:**
```json
{
  "success": true,
  "message": "Worklist created successfully",
  "data": {
    "accession_number": "PR20251223001",
    "worklist_file": "./worklists/PR20251223001.wl"
  }
}
```

---

### 5. Modalities

#### 5.1 Get All Modalities
**GET** `/modalities`

#### 5.2 Create Modality
**POST** `/modalities`

**Request Body:**
```json
{
  "ae_title": "CS04",
  "name": "USG Samsung",
  "modality_type": "US",
  "ip_address": "192.168.88.131",
  "port": 2345,
  "manufacturer": "Samsung",
  "location": "Ruang USG Lt.1",
  "can_query_worklist": true
}
```

---

## Java Integration Code Example

### Complete Java Class for SIMRS Integration

```java
import java.io.*;
import java.net.*;
import java.nio.charset.StandardCharsets;
import java.util.Base64;

public class DokterTeknoRISClient {
    
    private static final String BASE_URL = "http://192.168.88.130:5000/api/v1";
    private static final String USERNAME = "admin";
    private static final String PASSWORD = "admin123";
    
    /**
     * Create patient and worklist for radiology request
     */
    public static String createRadiologyRequest(
            String patientId,
            String patientName,
            String birthDate,
            String sex,
            int studyId,
            String scheduledDate,
            String scheduledTime,
            String stationAET,
            String referringPhysician,
            String indication
    ) throws Exception {
        
        // 1. Check if patient exists, create if not
        int dbPatientId = findOrCreatePatient(patientId, patientName, birthDate, sex);
        
        // 2. Create worklist
        String worklistJson = String.format(
            "{\"patient_id\": %d, \"study_id\": %d, \"scheduled_date\": \"%s\", " +
            "\"scheduled_time\": \"%s\", \"scheduled_station_ae_title\": \"%s\", " +
            "\"referring_physician\": \"%s\", \"requested_procedure_description\": \"%s\"}",
            dbPatientId, studyId, scheduledDate, scheduledTime, 
            stationAET, referringPhysician, indication
        );
        
        return sendPost("/worklists", worklistJson);
    }
    
    /**
     * Find patient by patient_id (medical record number)
     * Create if not exists
     */
    private static int findOrCreatePatient(String patientId, String patientName, 
                                           String birthDate, String sex) throws Exception {
        // Try to find patient
        String response = sendGet("/patients?patient_id=" + patientId);
        
        // Parse response to check if patient exists
        if (response.contains("\"total\": 0") || response.contains("\"total\":0")) {
            // Create new patient
            String patientJson = String.format(
                "{\"patient_id\": \"%s\", \"patient_name\": \"%s\", " +
                "\"birth_date\": \"%s\", \"sex\": \"%s\"}",
                patientId, patientName, birthDate, sex
            );
            
            response = sendPost("/patients", patientJson);
        }
        
        // Extract patient ID from response
        // Simple parsing - use proper JSON library in production
        int start = response.indexOf("\"id\":") + 5;
        int end = response.indexOf(",", start);
        return Integer.parseInt(response.substring(start, end).trim());
    }
    
    /**
     * Send GET request
     */
    private static String sendGet(String endpoint) throws Exception {
        URL url = new URL(BASE_URL + endpoint);
        HttpURLConnection conn = (HttpURLConnection) url.openConnection();
        conn.setRequestMethod("GET");
        conn.setRequestProperty("Accept", "application/json");
        addAuthHeader(conn);
        
        return readResponse(conn);
    }
    
    /**
     * Send POST request
     */
    private static String sendPost(String endpoint, String jsonBody) throws Exception {
        URL url = new URL(BASE_URL + endpoint);
        HttpURLConnection conn = (HttpURLConnection) url.openConnection();
        conn.setRequestMethod("POST");
        conn.setRequestProperty("Content-Type", "application/json");
        conn.setRequestProperty("Accept", "application/json");
        addAuthHeader(conn);
        conn.setDoOutput(true);
        
        try (OutputStream os = conn.getOutputStream()) {
            byte[] input = jsonBody.getBytes(StandardCharsets.UTF_8);
            os.write(input, 0, input.length);
        }
        
        return readResponse(conn);
    }
    
    /**
     * Add Basic Auth header
     */
    private static void addAuthHeader(HttpURLConnection conn) {
        String credentials = USERNAME + ":" + PASSWORD;
        String encoded = Base64.getEncoder().encodeToString(
            credentials.getBytes(StandardCharsets.UTF_8)
        );
        conn.setRequestProperty("Authorization", "Basic " + encoded);
    }
    
    /**
     * Read response from connection
     */
    private static String readResponse(HttpURLConnection conn) throws Exception {
        int responseCode = conn.getResponseCode();
        
        InputStream is = responseCode >= 400 
            ? conn.getErrorStream() 
            : conn.getInputStream();
            
        try (BufferedReader br = new BufferedReader(
                new InputStreamReader(is, StandardCharsets.UTF_8))) {
            StringBuilder response = new StringBuilder();
            String line;
            while ((line = br.readLine()) != null) {
                response.append(line);
            }
            return response.toString();
        }
    }
    
    /**
     * Get list of study types (jenis pemeriksaan)
     */
    public static String getStudyTypes() throws Exception {
        return sendGet("/studies");
    }
    
    /**
     * Example usage
     */
    public static void main(String[] args) {
        try {
            // Create radiology request for USG examination
            String result = createRadiologyRequest(
                "RM2025001",            // No. Rekam Medis
                "BUDI SANTOSO",         // Nama Pasien
                "1985-03-15",           // Tanggal Lahir (YYYY-MM-DD)
                "M",                    // Jenis Kelamin (M/F)
                1,                      // Study ID (1 = USG Abdomen)
                "2025-12-23",           // Tanggal Jadwal
                "10:00:00",             // Waktu Jadwal
                "CS04",                 // AET Modality tujuan
                "dr. Ahmad SpPD",       // Dokter Pengirim
                "USG Abdomen atas indikasi nyeri perut kanan atas"  // Indikasi
            );
            
            System.out.println("Result: " + result);
            
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
```

---

## Study IDs Reference

| ID | Code | Modality | Description |
|----|------|----------|-------------|
| 1 | CT-HEAD-001 | CT | CT Scan Kepala |
| 2 | CT-CHEST-001 | CT | CT Scan Thorax |
| 3 | CT-ABD-001 | CT | CT Scan Abdomen |
| 4 | MR-HEAD-001 | MR | MRI Kepala |
| 5 | MR-SPINE-001 | MR | MRI Spine |
| 6 | CR-CHEST-001 | CR | Rontgen Dada |
| 7 | US-ABD-001 | US | USG Abdomen |

_Note: Gunakan endpoint `/studies` untuk mendapatkan daftar terbaru._

---

## Error Codes

| HTTP Code | Description |
|-----------|-------------|
| 200 | Success |
| 201 | Created |
| 400 | Bad Request (validation error) |
| 401 | Unauthorized (missing/invalid auth) |
| 404 | Not Found |
| 429 | Too Many Requests (rate limited) |
| 500 | Internal Server Error |

---

## Swagger Documentation

Interactive API documentation tersedia di:
```
http://192.168.88.130:5000/api/docs
```

---

## Contact

Technical Support: DokterTekno Team

---

## NEW: Orthanc-SIMRS Synchronization Endpoints

### 6. Batch Worklist Creation

#### 6.1 Create Multiple Worklists (Batch) ⭐
**POST** `/worklists/simrs/batch`

Endpoint untuk mengirim multiple permintaan radiologi sekaligus dari SIMRS.

**Headers:**
```
Content-Type: application/json
Authorization: Basic YWRtaW46YWRtaW4xMjM=
```

**Request Body:**
```json
{
  "worklists": [
    {
      "no_permintaan": "PR20251225001",
      "no_rkm_medis": "RM001",
      "nm_pasien": "BUDI SANTOSO",
      "tgl_lahir": "1985-03-15",
      "jk": "L",
      "tgl_permintaan": "2025-12-25",
      "jam_permintaan": "10:00:00",
      "kd_jenis_prw": "CT001",
      "nm_perawatan": "CT Scan Kepala",
      "nm_dokter": "dr. Ahmad SpPD"
    },
    {
      "no_permintaan": "PR20251225002",
      "no_rkm_medis": "RM002",
      "nm_pasien": "SITI AMINAH",
      "tgl_lahir": "1990-05-20",
      "jk": "P",
      "tgl_permintaan": "2025-12-25",
      "jam_permintaan": "11:00:00",
      "kd_jenis_prw": "US002",
      "nm_perawatan": "USG Abdomen",
      "nm_dokter": "dr. Budi SpOG"
    }
  ]
}
```

**Field Descriptions:**
| Field | Type | Required | Description |
|-------|------|----------|-------------|
| no_permintaan | string | YES | No. permintaan (accession number) |
| no_rkm_medis | string | YES | No. Rekam Medis |
| nm_pasien | string | YES | Nama pasien |
| tgl_lahir | string | NO | Tanggal lahir (YYYY-MM-DD) |
| jk | string | NO | Jenis kelamin (L/P) |
| tgl_permintaan | string | YES | Tanggal permintaan (YYYY-MM-DD) |
| jam_permintaan | string | NO | Jam permintaan (HH:MM:SS) |
| kd_jenis_prw | string | YES | Kode tindakan (2 huruf pertama = modality) |
| nm_perawatan | string | NO | Nama tindakan |
| nm_dokter | string | NO | Nama dokter |

**Response:**
```json
{
  "success": true,
  "message": "Created 2 of 2 worklists",
  "results": {
    "success": [
      {
        "index": 0,
        "worklist_id": 1,
        "accession_number": "PR20251225001",
        "patient_id": "RM001",
        "modality": "CT"
      },
      {
        "index": 1,
        "worklist_id": 2,
        "accession_number": "PR20251225002",
        "patient_id": "RM002",
        "modality": "US"
      }
    ],
    "failed": [],
    "total": 2
  }
}
```

---

### 7. Orthanc Studies Management

#### 7.1 Search Studies
**GET** `/studies/search`

Mencari studies di Orthanc dengan berbagai filter.

**Query Parameters:**
- `accession_number` (optional): Accession number
- `patient_id` (optional): No. Rekam Medis
- `study_date` (optional): Study date (YYYYMMDD)
- `modality` (optional): Modality (CT, MR, CR, US, dll)
- `match_status` (optional): MATCHED, UNMATCHED, MANUAL

**Example:** `/studies/search?patient_id=RM001&study_date=20251225`

**Response:**
```json
{
  "success": true,
  "data": [
    {
      "id": 1,
      "study_instance_uid": "1.2.840.113619.2.55.3...",
      "orthanc_id": "abc123",
      "accession_number": "PR20251225001",
      "patient_id": "RM001",
      "patient_name": "BUDI SANTOSO",
      "study_date": "2025-12-25",
      "study_time": "10:30:00",
      "modality": "CT",
      "match_status": "MATCHED",
      "match_strategy": "ACCESSION_NUMBER",
      "match_confidence": 1.0,
      "viewer_url": "http://localhost:8042/stone-webviewer/index.html?study=abc123"
    }
  ],
  "total": 1
}
```

#### 7.2 Get Study by Accession Number ⭐
**GET** `/studies/accession/{accession_number}`

Mendapatkan study berdasarkan accession number (no. permintaan).

**Example:** `/studies/accession/PR20251225001`

**Response:**
```json
{
  "success": true,
  "data": {
    "id": 1,
    "study_instance_uid": "1.2.840.113619.2.55.3...",
    "orthanc_id": "abc123",
    "accession_number": "PR20251225001",
    "patient_id": "RM001",
    "patient_name": "BUDI SANTOSO",
    "study_date": "2025-12-25",
    "modality": "CT",
    "match_status": "MATCHED",
    "viewer_url": "http://localhost:8042/stone-webviewer/index.html?study=abc123",
    "worklist": {
      "id": 1,
      "accession_number": "PR20251225001",
      "scheduled_date": "2025-12-25",
      "status": "SCHEDULED"
    }
  }
}
```

**Use Case:** SIMRS dapat menggunakan endpoint ini untuk:
1. Cek apakah gambar sudah tersedia
2. Mendapatkan viewer URL untuk membuka gambar
3. Cek status matching

#### 7.3 Get Unmatched Studies
**GET** `/studies/unmatched`

Mendapatkan daftar studies yang belum ter-match dengan worklist.

**Query Parameters:**
- `limit` (optional, default: 50): Jumlah maksimal hasil

**Response:**
```json
{
  "success": true,
  "data": [
    {
      "id": 5,
      "study_instance_uid": "1.2.840.113619.2.55.3...",
      "orthanc_id": "xyz789",
      "accession_number": null,
      "patient_id": "RM999",
      "patient_name": "UNKNOWN PATIENT",
      "study_date": "2025-12-25",
      "modality": "CR",
      "match_status": "UNMATCHED",
      "viewer_url": "http://localhost:8042/stone-webviewer/index.html?study=xyz789"
    }
  ],
  "total": 1
}
```

#### 7.4 Manual Link Study to Worklist
**POST** `/studies/link`

Menghubungkan study dengan worklist secara manual (untuk unmatched studies).

**Headers:**
```
Content-Type: application/json
Authorization: Basic YWRtaW46YWRtaW4xMjM=
```

**Request Body:**
```json
{
  "study_id": 5,
  "worklist_id": 10,
  "notes": "Manual linking karena accession number tidak terisi"
}
```

**Response:**
```json
{
  "success": true,
  "message": "Study linked to worklist successfully",
  "data": {
    "id": 1,
    "orthanc_study_id": 5,
    "worklist_id": 10,
    "link_method": "MANUAL",
    "confidence_score": 0.8,
    "linked_by_username": "admin",
    "notes": "Manual linking karena accession number tidak terisi"
  }
}
```

---

### 8. Barcode & QR Code

#### 8.1 Get Worklist Barcode/QR Code ⭐
**GET** `/worklists/{id}/barcode`

Generate barcode atau QR code untuk worklist.

**Query Parameters:**
- `format` (optional, default: qr): qr, barcode, atau both
- `size` (optional, default: 200): Ukuran QR code dalam pixels

**Example:** `/worklists/1/barcode?format=both&size=300`

**Response (format=qr):**
```json
{
  "success": true,
  "data": {
    "qr_code": "data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAA...",
    "barcode_data": {
      "type": "radiology_worklist",
      "accession_number": "PR20251225001",
      "patient_id": "RM001",
      "patient_name": "BUDI SANTOSO",
      "study_code": "CT-CT001",
      "modality": "CT",
      "scheduled_date": "2025-12-25",
      "scheduled_time": "10:00:00"
    }
  }
}
```

**Response (format=both):**
```json
{
  "success": true,
  "data": {
    "qr_code": "data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAA...",
    "barcode": "data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAA...",
    "data": {
      "type": "radiology_worklist",
      "accession_number": "PR20251225001",
      ...
    }
  }
}
```

**Use Case:**
- Print barcode label untuk ditempel di form permintaan
- Scan QR code untuk auto-fill data di modality
- Display barcode di layar SIMRS

---

### 9. Orthanc Webhook (Internal)

#### 9.1 Orthanc Webhook Endpoint
**POST** `/orthanc/webhook`

Endpoint ini dipanggil otomatis oleh Orthanc saat ada study baru masuk.
**Tidak perlu dipanggil manual dari SIMRS.**

**Request Body (dari Orthanc Lua script):**
```json
{
  "event": "study_stored",
  "study_instance_uid": "1.2.840.113619.2.55.3...",
  "orthanc_id": "abc123",
  "accession_number": "PR20251225001",
  "patient_id": "RM001",
  "patient_name": "BUDI SANTOSO",
  "study_date": "20251225",
  "study_time": "103000",
  "modality": "CT",
  "study_description": "CT Scan Kepala"
}
```

**Response:**
```json
{
  "success": true,
  "message": "Webhook processed",
  "result": {
    "status": "matched",
    "orthanc_study_id": 1,
    "worklist_id": 1,
    "strategy": "ACCESSION_NUMBER",
    "confidence": 1.0,
    "link_id": 1
  }
}
```

**Possible result.status:**
- `matched`: Study berhasil di-match dengan worklist
- `unmatched`: Study tidak ter-match, perlu manual linking
- `exists`: Study sudah ada di database

---

## Auto-Matching Logic

System akan otomatis mencocokkan gambar yang masuk dari Orthanc dengan worklist menggunakan strategi berikut:

### Strategy 1: Accession Number Match (Priority 1)
- Confidence: **100%**
- Cocokkan berdasarkan accession number
- Paling akurat untuk modality yang support worklist

### Strategy 2: Patient ID + Date + Modality (Priority 2)
- Confidence: **70-90%**
- Cocokkan berdasarkan:
  - Patient ID (No. Rekam Medis)
  - Study Date (Tanggal pemeriksaan)
  - Modality (Jenis pemeriksaan)
- Untuk modality yang tidak support worklist

### Manual Linking (Fallback)
- Jika tidak ada yang cocok, study akan masuk ke **unmatched list**
- Operator dapat melakukan manual linking via dashboard
- Confidence dihitung berdasarkan kecocokan metadata

---

## Modality Extraction

Modality diekstrak dari **2 huruf pertama** kode tindakan (`kd_jenis_prw`):

| Kode Tindakan | Modality | Keterangan |
|---------------|----------|------------|
| CT001 | CT | Computed Tomography |
| MR002 | MR | Magnetic Resonance |
| CR003 | CR | Computed Radiography |
| US004 | US | Ultrasound |
| DX005 | DX | Digital Radiography |

**Contoh:**
- `kd_jenis_prw = "CT001"` → `modality = "CT"`
- `kd_jenis_prw = "US123"` → `modality = "US"`

---

## Integration Flow

```
SIMRS → RIS → Orthanc → RIS → SIMRS
  ↓       ↓       ↓       ↓       ↓
 Send   Create  Store  Match   View
 Data   Worklist Images  Auto   Images
```

### Detailed Flow:

1. **SIMRS sends worklist data**
   - POST `/worklists/simrs/batch` (batch) atau
   - Existing endpoint (single)

2. **RIS creates worklist**
   - Generate DICOM worklist file
   - Generate QR code/barcode
   - Store in database

3. **Modality queries worklist**
   - C-FIND to RIS
   - Get patient info + accession number

4. **Modality sends images to Orthanc**
   - C-STORE with accession number
   - Images stored in Orthanc

5. **Orthanc triggers webhook**
   - POST `/orthanc/webhook`
   - Auto-matching process

6. **SIMRS checks for images**
   - GET `/studies/accession/{no_permintaan}`
   - Get viewer URL if available

7. **SIMRS opens viewer**
   - Open `viewer_url` in browser
   - View DICOM images

---

## Java Integration Example (Updated)

### Complete Java Client for New Endpoints

```java
import java.io.*;
import java.net.*;
import java.nio.charset.StandardCharsets;
import java.util.*;
import com.fasterxml.jackson.databind.ObjectMapper;

public class RISApiClient {
    
    private static final String BASE_URL = "http://192.168.88.196:5000/api/v1";
    private static final String USERNAME = "simrs";
    private static final String PASSWORD = "simrs123";
    private static final ObjectMapper mapper = new ObjectMapper();
    
    /**
     * Send batch worklists to RIS
     */
    public static Map<String, Object> sendBatchWorklists(List<Map<String, String>> worklists) throws Exception {
        Map<String, Object> payload = new HashMap<>();
        payload.put("worklists", worklists);
        
        String jsonBody = mapper.writeValueAsString(payload);
        String response = sendPost("/worklists/simrs/batch", jsonBody);
        
        return mapper.readValue(response, Map.class);
    }
    
    /**
     * Check if images are available for accession number
     */
    public static Map<String, Object> checkImagesAvailable(String accessionNumber) throws Exception {
        String response = sendGet("/studies/accession/" + accessionNumber);
        return mapper.readValue(response, Map.class);
    }
    
    /**
     * Get viewer URL for accession number
     */
    public static String getViewerUrl(String accessionNumber) throws Exception {
        Map<String, Object> result = checkImagesAvailable(accessionNumber);
        
        if ((Boolean) result.get("success")) {
            Map<String, Object> data = (Map<String, Object>) result.get("data");
            return (String) data.get("viewer_url");
        }
        
        return null;
    }
    
    /**
     * Get barcode/QR code for worklist
     */
    public static Map<String, Object> getBarcode(int worklistId, String format) throws Exception {
        String response = sendGet("/worklists/" + worklistId + "/barcode?format=" + format);
        return mapper.readValue(response, Map.class);
    }
    
    /**
     * Search studies by patient ID and date
     */
    public static List<Map<String, Object>> searchStudies(String patientId, String studyDate) throws Exception {
        String response = sendGet("/studies/search?patient_id=" + patientId + 
                                   "&study_date=" + studyDate.replace("-", ""));
        
        Map<String, Object> result = mapper.readValue(response, Map.class);
        return (List<Map<String, Object>>) result.get("data");
    }
    
    // ... (sendGet, sendPost, addAuthHeader methods sama seperti sebelumnya)
    
    /**
     * Example usage
     */
    public static void main(String[] args) {
        try {
            // 1. Send batch worklists
            List<Map<String, String>> worklists = new ArrayList<>();
            
            Map<String, String> wl1 = new HashMap<>();
            wl1.put("no_permintaan", "PR20251225001");
            wl1.put("no_rkm_medis", "RM001");
            wl1.put("nm_pasien", "BUDI SANTOSO");
            wl1.put("tgl_permintaan", "2025-12-25");
            wl1.put("kd_jenis_prw", "CT001");
            worklists.add(wl1);
            
            Map<String, Object> batchResult = sendBatchWorklists(worklists);
            System.out.println("Batch result: " + batchResult);
            
            // 2. Check if images available
            String viewerUrl = getViewerUrl("PR20251225001");
            if (viewerUrl != null) {
                System.out.println("Images available! Viewer URL: " + viewerUrl);
                
                // Open in default browser
                Desktop.getDesktop().browse(new URI(viewerUrl));
            } else {
                System.out.println("Images not yet available");
            }
            
            // 3. Get QR code
            Map<String, Object> barcode = getBarcode(1, "qr");
            String qrCodeBase64 = (String) ((Map) barcode.get("data")).get("qr_code");
            System.out.println("QR Code: " + qrCodeBase64.substring(0, 50) + "...");
            
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
```

---

## Testing Endpoints

### Using curl

```bash
# 1. Send batch worklists
curl -X POST http://localhost:5000/api/v1/worklists/simrs/batch \
  -H "Content-Type: application/json" \
  -H "Authorization: Basic c2ltcnM6c2ltcnMxMjM=" \
  -d '{
    "worklists": [
      {
        "no_permintaan": "PR20251225001",
        "no_rkm_medis": "RM001",
        "nm_pasien": "BUDI SANTOSO",
        "tgl_permintaan": "2025-12-25",
        "kd_jenis_prw": "CT001"
      }
    ]
  }'

# 2. Check images by accession number
curl http://localhost:5000/api/v1/studies/accession/PR20251225001

# 3. Get QR code
curl http://localhost:5000/api/v1/worklists/1/barcode?format=qr

# 4. Search unmatched studies
curl http://localhost:5000/api/v1/studies/unmatched
```

---

## Changelog

### Version 2.0 (2025-12-25)
- ✨ Added batch worklist creation endpoint
- ✨ Added Orthanc studies search and management
- ✨ Added auto-matching with multiple strategies
- ✨ Added barcode/QR code generation
- ✨ Added webhook for Orthanc integration
- ✨ Added manual linking for unmatched studies
- 🔧 Modality extraction from procedure code (2 first chars)

### Version 1.0 (2025-12-23)
- Initial release with basic worklist management

---
