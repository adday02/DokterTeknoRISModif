# Task: GUI Configuration for PACS Transfer Modalities

## Objective
Create a GUI interface in the dashboard to configure PACS modalities for the Transfer menu, eliminating the need to manually edit `orthanc.json`.

## Checklist

### Planning
- [x] Analyze current architecture
- [x] Review existing Modality model
- [x] Review orthanc.json structure
- [x] Create implementation plan
- [x] Get user approval

### Backend Implementation
- [x] Create Flask CLI command `import-dicom-modalities`
- [x] Unify dashboard theme (Dark Mode)
    - [x] Analyze `base.html` and page templates
    - [x] Replace `bg-white` with `bg-slate-800` or `card-dark`
        - [x] index.html
        - [x] worklists.html
        - [x] patients.html
        - [x] studies.html
        - [x] modalities.html
        - [x] dicom_router.html
        - [x] send_to_router.html
        - [x] unmatched_studies.html
    - [x] Ensure text contrast is correct (text-slate-200/400)
- [x] Create new model `DicomModality` for remote PACS configuration
- [x] Create migration for new model
- [x] Create service to sync modalities to orthanc.json
- [x] Create API endpoints for CRUD operations
- [x] Add orthanc.json update functionality
- [x] Add Orthanc restart/reload mechanism

### Frontend Implementation
- [x] Create modality configuration page template
- [x] Add navigation menu item
- [x] Implement modality list view
- [x] Implement add/edit modal
- [x] Implement delete confirmation
- [x] Add form validation
- [x] Add success/error notifications

### Integration & Testing
- [x] Test CRUD operations
- [x] Test orthanc.json synchronization
- [x] Test Orthanc configuration reload
- [x] Test transfer functionality with configured modalities
- [x] Create walkthrough documentation
