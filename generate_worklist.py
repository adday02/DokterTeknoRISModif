#!/usr/bin/env python3
"""Script to generate sample worklist file for USG examination."""
from pydicom.dataset import Dataset, FileMetaDataset
from pydicom.uid import generate_uid, ExplicitVRLittleEndian
from pydicom.sequence import Sequence
from datetime import datetime
import os

# Create worklist directory
os.makedirs('worklists', exist_ok=True)

# Today's date
today = datetime.now()
today_str = today.strftime('%Y%m%d')
time_str = today.strftime('%H%M%S')
accession = f'ACC{today_str}'[:16]  # Max 16 chars for SH VR

# Create dataset
ds = Dataset()

# Set encoding
ds.is_little_endian = True
ds.is_implicit_VR = False

# File Meta Information (required for proper DICOM file)
ds.file_meta = FileMetaDataset()
ds.file_meta.MediaStorageSOPClassUID = '1.2.840.10008.5.1.4.31'  # Modality Worklist
ds.file_meta.MediaStorageSOPInstanceUID = generate_uid()
ds.file_meta.TransferSyntaxUID = ExplicitVRLittleEndian

# Patient Information
ds.PatientName = 'PASIEN^SAMPLE^USG'
ds.PatientID = 'RM202312001'
ds.PatientBirthDate = '19850315'
ds.PatientSex = 'F'

# Study Information
ds.StudyInstanceUID = generate_uid()
ds.AccessionNumber = accession
ds.RequestedProcedureID = 'USG-ABD-001'
ds.RequestedProcedureDescription = 'USG Abdomen'

# Referring Physician
ds.ReferringPhysicianName = 'dr Pengirim'

# Scheduled Procedure Step Sequence
sps_seq = Dataset()
sps_seq.Modality = 'US'
sps_seq.ScheduledStationAETitle = 'USMODALITY'
sps_seq.ScheduledStationName = 'USG Room 1'
sps_seq.ScheduledProcedureStepStartDate = today_str
sps_seq.ScheduledProcedureStepStartTime = '100000'
sps_seq.ScheduledProcedureStepID = 'SPS001'
sps_seq.ScheduledProcedureStepDescription = 'USG Abdomen'
sps_seq.ScheduledPerformingPhysicianName = ''

ds.ScheduledProcedureStepSequence = Sequence([sps_seq])

# Save worklist file
filename = f'worklists/USG-{today_str}-001.wl'
ds.save_as(filename)
print(f'✅ Worklist file created: {filename}')
print(f'   Patient: {ds.PatientName}')
print(f'   Patient ID: {ds.PatientID}')
print(f'   Accession Number: {ds.AccessionNumber}')
print(f'   Modality: US (Ultrasound)')
print(f'   Scheduled Date: {today_str}')
print(f'   Description: USG Abdomen')
