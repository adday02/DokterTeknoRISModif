
import pydicom
from pydicom.dataset import FileDataset
from pydicom.uid import generate_uid
import datetime
import io
import requests

# Create dummy DICOM
file_meta = pydicom.dataset.FileMetaDataset()
file_meta.MediaStorageSOPClassUID = '1.2.840.10008.5.1.4.1.1.2'
file_meta.MediaStorageSOPInstanceUID = generate_uid()
file_meta.TransferSyntaxUID = pydicom.uid.ExplicitVRLittleEndian

ds = FileDataset(None, {}, file_meta=file_meta, preamble=b"\0" * 128)

# Set transfer syntax
ds.is_little_endian = True
ds.is_implicit_VR = False

ds.PatientName = "Test^Patient"
ds.PatientID = "TEST001"
ds.StudyInstanceUID = generate_uid()
ds.SeriesInstanceUID = generate_uid()
ds.SOPInstanceUID = file_meta.MediaStorageSOPInstanceUID
ds.SOPClassUID = file_meta.MediaStorageSOPClassUID
ds.StudyDate = datetime.date.today().strftime('%Y%m%d')
ds.Modality = "CT"
ds.StudyDescription = "MONAI POC TEST"

# Add pixel data (random noise)
import numpy as np
arr = np.random.randint(0, 255, (224, 224), dtype=np.uint8)
ds.Rows = 224
ds.Columns = 224
ds.BitsAllocated = 8
ds.BitsStored = 8
ds.HighBit = 7
ds.PixelRepresentation = 0
ds.SamplesPerPixel = 1
ds.PhotometricInterpretation = "MONOCHROME2"
ds.PixelData = arr.tobytes()

# Verify integrity
if hasattr(ds, 'fix_meta_info'):
    ds.fix_meta_info()

# Save to buffer
buffer = io.BytesIO()
ds.save_as(buffer, write_like_original=False)
dicom_bytes = buffer.getvalue()

# Upload to Orthanc
orthanc_url = "http://localhost:8042/instances"
try:
    resp = requests.post(orthanc_url, data=dicom_bytes, auth=('orthanc', 'orthanc'))
    resp.raise_for_status()
    print("Upload successful!")
    print(f"StudyInstanceUID: {ds.StudyInstanceUID}")
    print(f"PatientID: {ds.PatientID}")
    
except Exception as e:
    print(f"Error: {e}")
