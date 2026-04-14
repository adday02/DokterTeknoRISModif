# DokterTeknoRIS Documentation

Dokumentasi lengkap untuk sistem **DokterTeknoRIS** - Radiology Information System.

---

## 📚 Daftar Dokumentasi

### 1. Getting Started

#### [Quick Start Guide](quick_start.md)
Panduan cepat untuk setup dan mulai menggunakan DokterTeknoRIS, termasuk:
- Installation
- Configuration
- First run
- Basic usage

---

### 2. API Documentation

#### [API Documentation](API_DOCUMENTATION.md)
Dokumentasi lengkap REST API endpoints:
- Patient management
- Study management
- Worklist management
- DICOM Router integration
- Radiology reports

**Base URL:** `http://localhost:5000/api/v1`

**Swagger UI:** `http://localhost:5000/api/docs`

---

### 3. Features & Roadmap

#### [Feature Roadmap](feature_roadmap.md)
Daftar lengkap fitur yang bisa ditambahkan ke DokterTeknoRIS:
- **23 fitur** yang direncanakan
- Prioritas implementasi
- Timeline estimasi
- Tech stack recommendations

**Highlights:**
- ✅ DICOM Router Satu Sehat (DONE)
- 🔄 PACS Viewer (In Progress)
- 📝 Reporting System
- 📊 Dashboard Analytics
- 🤖 AI-Powered Features
- 📱 Mobile App
- 🔗 HL7 Integration

---

### 4. Implementation Plans

#### [PACS Viewer Implementation Plan](implementation_plan.md)
Detail implementasi PACS Viewer dengan Orthanc Stone Web Viewer:
- Architecture design
- File structure
- API endpoints
- Frontend components
- Verification plan
- Timeline: 8-11 hours untuk MVP

#### [PACS Viewer Walkthrough](walkthrough.md)
Progress dan status implementasi PACS Viewer:
- ✅ Backend setup (100% done)
- ✅ Database model untuk reports
- ✅ API endpoints
- 🔄 Frontend templates (pending)
- Testing guide
- Integration points

---

### 5. Integration Guides

#### [Worklist Workflow & Auto-Matching](WORKLIST_WORKFLOW.md)
Dokumentasi lengkap tentang alur kerja worklist dari SIMRS ke DokterTeknoRIS:
- Pengiriman worklist dari SIMRS (Java)
- Query worklist oleh modality (DICOM MWL)
- Auto-matching untuk modality legacy
- **Auto-update Accession Number**
- Monitoring dan troubleshooting

**Highlights:**
- ✅ Support modality dengan worklist (C-FIND)
- ✅ Support modality tanpa worklist (auto-matching)
- ✅ Matching berdasarkan Patient ID + Date + Modality
- ✅ Auto-sync ACSN dari worklist ke study
- ✅ Manual linking untuk edge cases

#### [Satu Sehat Integration](satusehat_test_results.md)
Hasil test koneksi dan integrasi dengan Satu Sehat API:
- DICOM Router configuration
- API credentials setup
- Connection test results
- Troubleshooting guide

**Status:** ⚠️ Credentials perlu verifikasi

---

### 6. Advanced Features

#### [AI-Powered Features Explained](ai_features_explained.md)
Penjelasan lengkap tentang AI features untuk radiologi:

**6 Fitur Utama:**
1. 🔍 **Auto-Detection Abnormalities**
   - Pneumonia, hemorrhage, fracture detection
   - CNN, YOLO, U-Net
   - Confidence scoring

2. 📐 **Hanging Protocol Suggestion**
   - Optimal layout per modality
   - Personalized preferences
   - Auto-alignment

3. 🔄 **Prior Exam Matching**
   - Auto-find previous studies
   - Side-by-side comparison
   - Change detection

4. 🚨 **Critical Findings Alert**
   - Real-time notifications
   - SMS/Email/Dashboard
   - Life-threatening findings

5. 📝 **Report Auto-Completion**
   - Template suggestion
   - Smart autocomplete
   - Structured reporting

6. ✅ **Quality Control**
   - Image quality check
   - Auto-rejection
   - Optimization suggestions

**Tech Stack:**
- Cloud AI: Google Healthcare, AWS HealthLake
- Open Source: CheXNet, MONAI, nnU-Net
- Cost: $1/study (cloud) or $0.10/study (self-hosted)

---

## 🏗️ Architecture

```
DokterTeknoRIS
├── Flask Backend (Python)
│   ├── REST API
│   ├── Authentication
│   └── Database (PostgreSQL)
├── Orthanc PACS
│   ├── DICOM Storage
│   ├── DICOMweb
│   └── Stone Web Viewer
├── DICOM Router
│   └── Satu Sehat Integration
└── Frontend
    ├── Dashboard (Jinja2 + Tailwind)
    └── PACS Viewer (Embedded)
```

---

## 🚀 Quick Links

### Development
- **API Docs:** http://localhost:5000/api/docs
- **Dashboard:** http://localhost:5000
- **Orthanc:** http://localhost:8042
- **Stone Viewer:** http://localhost:8042/ui/app/

### Production
- **Satu Sehat API:** https://api-satusehat.kemkes.go.id
- **DICOM Router:** dicom-router.satusehat.kemkes.go.id:11112

---

## 📖 How to Use This Documentation

### For Developers
1. Start with [Quick Start Guide](quick_start.md)
2. Read [API Documentation](API_DOCUMENTATION.md)
3. Check [Implementation Plan](implementation_plan.md) for current work
4. Review [Walkthrough](walkthrough.md) for completed features

### For Product Managers
1. Review [Feature Roadmap](feature_roadmap.md)
2. Check [AI Features Explained](ai_features_explained.md) for advanced features
3. Prioritize features based on business needs

### For System Administrators
1. Follow [Quick Start Guide](quick_start.md) for deployment
2. Configure [Satu Sehat Integration](satusehat_test_results.md)
3. Monitor system health via dashboard

---

## 📝 Current Status

### Completed Features ✅
- [x] Patient management
- [x] Study/Procedure management
- [x] Worklist management (DICOM MWL)
- [x] Modality management
- [x] DICOM Router Satu Sehat integration
- [x] Radiology Report database model
- [x] Report API endpoints
- [x] Orthanc PACS integration
- [x] DICOMweb enabled
- [x] Stone Web Viewer enabled

### In Progress 🔄
- [ ] PACS Viewer frontend templates
- [ ] Report form UI
- [ ] Study browser interface

### Planned 📋
- [ ] AI-powered features
- [ ] Mobile app
- [ ] HL7 integration
- [ ] Teleradiology
- [ ] Advanced analytics

---

## 🤝 Contributing

### Adding New Features
1. Create implementation plan
2. Update [Feature Roadmap](feature_roadmap.md)
3. Implement backend + frontend
4. Update [API Documentation](API_DOCUMENTATION.md)
5. Create walkthrough
6. Update this README

### Documentation Standards
- Use Markdown format
- Include code examples
- Add screenshots where applicable
- Keep it up-to-date

---

## 📞 Support

### Issues & Questions
- Check existing documentation first
- Review [Walkthrough](walkthrough.md) for troubleshooting
- Check [Satu Sehat Test Results](satusehat_test_results.md) for integration issues

### Resources
- [Orthanc Book](https://book.orthanc-server.com/)
- [Satu Sehat Documentation](https://satusehat.kemkes.go.id/platform/docs/)
- [DICOM Standard](https://www.dicomstandard.org/)

---

## 📊 Statistics

- **Total Documentation:** 9 files
- **Total Size:** ~120 KB
- **Last Updated:** 2026-01-14
- **Version:** 1.0.0

---

## 🎯 Next Steps

1. **Complete PACS Viewer** (3-5 hours)
   - Create viewer.html
   - Create view_study.html
   - Add menu item
   - Testing

2. **Deploy to Production**
   - Setup production server
   - Configure SSL
   - Setup backup
   - User training

3. **Add Advanced Features**
   - AI integration (POC)
   - Mobile app (planning)
   - Analytics dashboard

---

**Last Updated:** December 24, 2024
**Maintained by:** DokterTeknoRIS Development Team
