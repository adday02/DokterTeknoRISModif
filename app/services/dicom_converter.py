import os
import tempfile
import numpy as np
import pydicom
from PIL import Image
from datetime import datetime
from pydicom.dataset import Dataset, FileDataset
from pydicom.uid import generate_uid, ExplicitVRLittleEndian, SecondaryCaptureImageStorage
from flask import current_app
import requests

class DicomConverterService:
    @staticmethod
    def convert_image_to_dicom(image_stream, metadata):
        """
        Convert an image file (stream) to DICOM dataset.
        
        Args:
            image_stream: File-like object containing the image
            metadata: Dict containing patient/study metadata
                Required: patient_id, patient_name, accession_number, modality
                Optional: birth_date, sex, study_description, etc.
        
        Returns:
            pydicom.dataset.FileDataset: The generated DICOM dataset
        """
        # Open image with Pillow
        try:
            img = Image.open(image_stream)
            # Ensure RGB
            if img.mode != 'RGB':
                img = img.convert('RGB')
            
            # Get image data
            np_image = np.array(img)
            rows, cols, channel_number = np_image.shape
        except Exception as e:
            raise ValueError(f"Invalid image file: {str(e)}")

        # Create DICOM File Meta Information
        file_meta = Dataset()
        file_meta.MediaStorageSOPClassUID = SecondaryCaptureImageStorage
        file_meta.MediaStorageSOPInstanceUID = generate_uid()
        file_meta.ImplementationClassUID = '1.2.826.0.1.3680043.8.498.1' # pydicom

        # Create the FileDataset instance
        # We use a dummy filename as we might not save it to disk immediately
        filename = f"SC.{metadata.get('accession_number', 'UNKNOWN')}.dcm"
        ds = FileDataset(filename, {}, file_meta=file_meta, preamble=b"\0" * 128)

        # Add basic DICOM tags
        ds.PatientName = metadata.get('patient_name', 'UNKNOWN').upper().replace(' ', '^')
        ds.PatientID = metadata.get('patient_id', 'UNKNOWN')
        ds.PatientBirthDate = metadata.get('birth_date', '').replace('-', '')
        ds.PatientSex = metadata.get('sex', '')
        
        ds.StudyInstanceUID = generate_uid()
        ds.SeriesInstanceUID = generate_uid()
        ds.SOPInstanceUID = file_meta.MediaStorageSOPInstanceUID
        ds.SOPClassUID = SecondaryCaptureImageStorage
        
        ds.SOPClassUID = SecondaryCaptureImageStorage
        
        # Date/Time
        dt = datetime.now()
        
        # Study Date
        if metadata.get('study_date'):
            try:
                # Assuming format YYYY-MM-DD
                study_dt = datetime.strptime(metadata['study_date'], '%Y-%m-%d')
                ds.StudyDate = study_dt.strftime('%Y%m%d')
                ds.ContentDate = study_dt.strftime('%Y%m%d')
                ds.SeriesDate = study_dt.strftime('%Y%m%d')
            except ValueError:
                ds.StudyDate = dt.strftime('%Y%m%d')
                ds.ContentDate = dt.strftime('%Y%m%d')
                ds.SeriesDate = dt.strftime('%Y%m%d')
        else:
            ds.StudyDate = dt.strftime('%Y%m%d')
            ds.ContentDate = dt.strftime('%Y%m%d')
            ds.SeriesDate = dt.strftime('%Y%m%d')

        ds.ContentTime = dt.strftime('%H%M%S')
        ds.StudyTime = dt.strftime('%H%M%S')
        ds.SeriesTime = dt.strftime('%H%M%S')

        ds.AccessionNumber = metadata.get('accession_number', '')
        ds.Modality = metadata.get('modality', 'OT')  # OT = Other, or SC
        ds.StudyID = metadata.get('accession_number', '')
        ds.SeriesNumber = 1
        ds.InstanceNumber = 1
        
        ds.StudyDescription = metadata.get('study_description', 'Image Import')
        ds.SeriesDescription = 'Secondary Capture'
        
        ds.SamplesPerPixel = 3
        ds.PhotometricInterpretation = "RGB"
        ds.Rows = rows
        ds.Columns = cols
        ds.BitsAllocated = 8
        ds.BitsStored = 8
        ds.HighBit = 7
        ds.PixelRepresentation = 0  # unsigned integer
        ds.PlanarConfiguration = 0  # R1G1B1, R2G2B2...
        
        ds.PixelData = np_image.tobytes()
        
        # Set Transfer Syntax
        ds.is_little_endian = True
        ds.is_implicit_VR = False
        ds.file_meta.TransferSyntaxUID = ExplicitVRLittleEndian
        
        return ds

    @staticmethod
    def upload_to_orthanc(ds):
        """
        Upload a pydicom Dataset to Orthanc.
        
        Args:
            ds: pydicom.dataset.FileDataset
        
        Returns:
            dict: Orthanc response or None on failure
        """
        orthanc_url = current_app.config.get('ORTHANC_URL', 'http://orthanc:8042')
        # Ensure URL doesn't end with slash
        if orthanc_url.endswith('/'):
            orthanc_url = orthanc_url[:-1]
            
        url = f"{orthanc_url}/instances"
        
        # Save to temporary buffer
        with tempfile.NamedTemporaryFile(suffix='.dcm') as tmp:
            ds.save_as(tmp.name)
            tmp.seek(0)
            dicom_data = tmp.read()
            
        try:
            # We use basic auth if configured (future proofing, current config might not use it)
            # For now assuming internal network is safe or env vars handled elsewhere
            # But let's check config for credentials if they exist
            auth = None
            if current_app.config.get('ORTHANC_USERNAME') and current_app.config.get('ORTHANC_PASSWORD'):
                auth = (current_app.config['ORTHANC_USERNAME'], current_app.config['ORTHANC_PASSWORD'])
                
            response = requests.post(url, data=dicom_data, auth=auth, headers={'Content-Type': 'application/dicom'})
            response.raise_for_status()
            return response.json()
        except Exception as e:
            print(f"Error uploading to Orthanc: {e}")
            raise e
