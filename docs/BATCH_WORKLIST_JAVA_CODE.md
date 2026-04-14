# Java Implementation for Batch Worklist Sending

Berikut adalah implementasi lengkap untuk method `BtnKirimDataOrthancBatchActionPerformed` di `DlgCariPermintaanRadiologi.java`.

Kode ini menggunakan library Jackson (`ObjectMapper mapper`) yang sudah ada di class tersebut untuk membuat JSON Array secara aman.

## Pre-requisites
Pastikan import berikut ada (biasanya sudah ada):
```java
import com.fasterxml.jackson.databind.node.ArrayNode;
import com.fasterxml.jackson.databind.node.ObjectNode;
import java.util.ArrayList;
import java.util.List;
```

## Implementation Code

Silakan copy-paste kode berikut ke dalam method `BtnKirimDataOrthancBatchActionPerformed`:

```java
    private void BtnKirimDataOrthancBatchActionPerformed(java.awt.event.ActionEvent evt) {
        // Tentukan tabel mana yang sedang aktif
        JTable targetTable = null;
        
        if (TabPilihRawat.getSelectedIndex() == 0) { // Rawat Jalan
            if (TabRawatJalan.getSelectedIndex() == 0) {
                targetTable = tbRadiologiRalan;
            } else if (TabRawatJalan.getSelectedIndex() == 1) {
                targetTable = tbRadiologiRalan2;
            }
        } else if (TabPilihRawat.getSelectedIndex() == 1) { // Rawat Inap
            if (TabRawatInap.getSelectedIndex() == 0) {
                targetTable = tbRadiologiRanap;
            } else if (TabRawatInap.getSelectedIndex() == 1) {
                targetTable = tbRadiologiRanap2;
            }
        }

        if (targetTable == null) {
            return;
        }

        // Dapatkan baris yang dipilih
        int[] selectedRows = targetTable.getSelectedRows();
        
        // Jika tidak ada yang dipilih, tawarkan kirim SEMUA data
        if (selectedRows.length == 0) {
            if (targetTable.getRowCount() > 0) {
                int confirm = JOptionPane.showConfirmDialog(null, 
                    "Tidak ada baris yang dipilih.\nApakah Anda ingin mengirim SEMUA (" + targetTable.getRowCount() + ") data ke Orthanc?", 
                    "Konfirmasi Batch Send", 
                    JOptionPane.YES_NO_OPTION);
                
                if (confirm == JOptionPane.YES_OPTION) {
                    // Buat array index untuk semua baris
                    selectedRows = new int[targetTable.getRowCount()];
                    for (int i = 0; i < targetTable.getRowCount(); i++) {
                        selectedRows[i] = i;
                    }
                } else {
                    return;
                }
            } else {
                JOptionPane.showMessageDialog(null, "Tabel kosong!", "Peringatan", JOptionPane.WARNING_MESSAGE);
                return;
            }
        }

        try {
            System.out.println("=== BATCK SEND TO ORTHANC MWL (" + selectedRows.length + " items) ===");
            
            // Siapkan JSON Array
            com.fasterxml.jackson.databind.node.ArrayNode batchArray = mapper.createArrayNode();
            int validCount = 0;

            for (int row : selectedRows) {
                try {
                    // --- Extract Data (Reused logic) ---
                    String noOrder = targetTable.getValueAt(row, 0).toString();
                    String pasienInfo = targetTable.getValueAt(row, 2).toString();
                    String[] parts = pasienInfo.split(" ", 2);
                    String noRM = parts[0];
                    String namaPasien = parts.length > 1 ? parts[1] : "";
                    
                    // Ambil data tambahan dari DB
                    String jk = Sequel.cariIsi("SELECT jk FROM pasien WHERE no_rkm_medis = ?", noRM);
                    String tglLahir = Sequel.cariIsi("SELECT tgl_lahir FROM pasien WHERE no_rkm_medis = ?", noRM);
                    
                    // Logic ekstrak tanggal & jam (menyesuaikan kolom tabel)
                    String tglReg = "";
                    String jamReg = "";
                    String referringPhysician = "";
                    String namaPemeriksaanDariTabel = "";
                    
                    int colCount = targetTable.getColumnCount();
                    if (colCount == 17) { // Tab Mode 2/4
                        namaPemeriksaanDariTabel = targetTable.getValueAt(row, 3).toString();
                        tglReg = targetTable.getValueAt(row, 4).toString();
                        jamReg = targetTable.getValueAt(row, 5).toString();
                        referringPhysician = targetTable.getValueAt(row, 12).toString();
                    } else { // Tab Mode 1/3
                        tglReg = targetTable.getValueAt(row, 3).toString();
                        jamReg = targetTable.getValueAt(row, 4).toString();
                        referringPhysician = targetTable.getValueAt(row, 10).toString();
                    }

                    // Logic Kode Pemeriksaan & Modality
                    String kodePemeriksaan = Sequel.cariIsi("SELECT kd_jenis_prw FROM permintaan_pemeriksaan_radiologi WHERE noorder = ?", noOrder);
                    if (kodePemeriksaan == null || kodePemeriksaan.isEmpty()) {
                         kodePemeriksaan = Sequel.cariIsi("SELECT kd_jenis_prw FROM permintaan_detail_permintaan_radiologi WHERE noorder = ? LIMIT 1", noOrder);
                    }
                    // Fallback search by name if code still empty
                    if ((kodePemeriksaan == null || kodePemeriksaan.isEmpty()) && !namaPemeriksaanDariTabel.isEmpty()) {
                         kodePemeriksaan = Sequel.cariIsi("SELECT kd_jenis_prw FROM jns_perawatan_radiologi WHERE nm_perawatan LIKE ? LIMIT 1", "%" + namaPemeriksaanDariTabel + "%");
                    }
                    
                    // Default Modality Logic
                    String modality = "CR"; // Default
                    if (kodePemeriksaan != null && kodePemeriksaan.length() >= 2) {
                        modality = kodePemeriksaan.substring(0, 2).toUpperCase();
                    }
                    
                    // AE Title
                    String scheduledAET = getAETitleFromModality(modality);
                    
                    // Nama Pemeriksaan
                    String procedureDesc = namaPemeriksaanDariTabel;
                    if (procedureDesc.isEmpty() && kodePemeriksaan != null) {
                        procedureDesc = Sequel.cariIsi("SELECT nm_perawatan FROM jns_perawatan_radiologi WHERE kd_jenis_prw = ?", kodePemeriksaan);
                    }
                    
                    // --- Build JSON Object ---
                    com.fasterxml.jackson.databind.node.ObjectNode item = mapper.createObjectNode();
                    item.put("patient_id", noRM);
                    item.put("patient_name", namaPasien.toUpperCase());
                    item.put("birth_date", tglLahir);
                    item.put("sex", jk.equalsIgnoreCase("L") ? "M" : "F");
                    item.put("accession_number", noOrder);
                    item.put("modality", modality);
                    item.put("scheduled_date", tglReg);
                    item.put("scheduled_time", jamReg);
                    item.put("scheduled_station_ae_title", scheduledAET);
                    item.put("referring_physician", referringPhysician);
                    item.put("procedure_description", procedureDesc);
                    
                    batchArray.add(item);
                    validCount++;
                    
                } catch (Exception ex) {
                    System.err.println("Skip row " + row + ": " + ex.getMessage());
                }
            }

            if (validCount == 0) {
                 JOptionPane.showMessageDialog(null, "Tidak ada data valid untuk dikirim.", "Warning", JOptionPane.WARNING_MESSAGE);
                 return;
            }

            // --- Kirim ke API ---
            String jsonPayload = mapper.writeValueAsString(batchArray);
            String targetUrl = MWL_API_URL + "/api/v1/worklists/batch";
            
            System.out.println("Sending Batch Payload to: " + targetUrl);
            
            headers = new HttpHeaders();
            headers.setContentType(org.springframework.http.MediaType.APPLICATION_JSON);
            
            if (MWL_API_USERNAME != null && !MWL_API_USERNAME.isEmpty()) {
                String auth = MWL_API_USERNAME + ":" + MWL_API_PASSWORD;
                byte[] encodedAuth = java.util.Base64.getEncoder().encode(auth.getBytes());
                headers.set("Authorization", "Basic " + new String(encodedAuth));
            }

            requestEntity = new HttpEntity(jsonPayload, headers);
            org.springframework.web.client.RestTemplate restTemplate = new org.springframework.web.client.RestTemplate();
            
            org.springframework.http.ResponseEntity<String> response = restTemplate.exchange(
                targetUrl,
                HttpMethod.POST,
                requestEntity,
                String.class
            );

            // --- Parse Response ---
            if (response.getStatusCode().value() == 200) {
                com.fasterxml.jackson.databind.JsonNode root = mapper.readTree(response.getBody());
                boolean success = root.path("success").asBoolean();
                String message = root.path("message").asText();
                
                if (success) {
                    JOptionPane.showMessageDialog(null, 
                        "✅ Batch Process Partial/Complete!\n" + message, 
                        "Batch Result", 
                        JOptionPane.INFORMATION_MESSAGE);
                } else {
                     JOptionPane.showMessageDialog(null, "Server Error: " + message, "Error", JOptionPane.ERROR_MESSAGE);
                }
            } else {
                JOptionPane.showMessageDialog(null, "HTTP Error: " + response.getStatusCode(), "Error", JOptionPane.ERROR_MESSAGE);
            }

        } catch (Exception e) {
            e.printStackTrace();
            JOptionPane.showMessageDialog(null, "Batch Error: " + e.getMessage(), "Exception", JOptionPane.ERROR_MESSAGE);
        }
    }
```
