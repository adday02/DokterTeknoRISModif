import requests
import io
import pydicom
from PIL import Image
import numpy as np
from flask import current_app
from app.models import HospitalSettings
from app.services.orthanc_service import OrthancService

class WhatsAppService:
    @staticmethod
    def get_config():
        """Get WhatsApp configuration from settings."""
        url = HospitalSettings.get('whatsapp_url')
        # Proactively fix localhost for Docker environments
        if url and ('localhost' in url or '127.0.0.1' in url):
            # Try to use the bridge gateway which is usually 172.21.0.1
            # In most Docker setups, this works better than localhost
            url = url.replace('localhost', '172.21.0.1').replace('127.0.0.1', '172.21.0.1')
            
        return {
            'url': url,
            'device_id': HospitalSettings.get('whatsapp_device_id'),
            'username': HospitalSettings.get('whatsapp_username'),
            'password': HospitalSettings.get('whatsapp_password'),
            'auto_notify': HospitalSettings.get('whatsapp_auto_notify') == 'true',
            'group_id': HospitalSettings.get('whatsapp_group_id')
        }

    @staticmethod
    def send_message(to, message):
        """Send a text message via WhatsApp Gateway."""
        config = WhatsAppService.get_config()
        if not config['url']:
            return {'success': False, 'message': 'WhatsApp URL not configured'}

        url = f"{config['url'].rstrip('/')}/send/message"
        payload = {
            'phone': to,
            'message': message
        }
        
        try:
            auth = (config['username'], config['password']) if config['username'] else None
            resp = requests.post(url, json=payload, auth=auth, timeout=10)
            resp.raise_for_status()
            return {'success': True, 'data': resp.json()}
        except Exception as e:
            return {'success': False, 'message': str(e)}

    @staticmethod
    def send_image(to, image_bytes, caption=""):
        """Send an image via WhatsApp Gateway."""
        config = WhatsAppService.get_config()
        if not config['url']:
            return {'success': False, 'message': 'WhatsApp URL not configured'}

        url = f"{config['url'].rstrip('/')}/send/image"
        
        files = {
            'image': ('image.jpg', image_bytes, 'image/jpeg')
        }
        data = {
            'phone': to,
            'caption': caption
        }
        
        try:
            auth = (config['username'], config['password']) if config['username'] else None
            resp = requests.post(url, files=files, data=data, auth=auth, timeout=30)
            resp.raise_for_status()
            return {'success': True, 'data': resp.json()}
        except Exception as e:
            return {'success': False, 'message': str(e)}

    @staticmethod
    def convert_dicom_to_jpg(dicom_bytes):
        """Convert DICOM instance binary to JPEG bytes."""
        import sys
        try:
            ds = pydicom.dcmread(io.BytesIO(dicom_bytes))
            if not hasattr(ds, 'PixelData'):
                print("DEBUG: DICOM has no PixelData", flush=True)
                return None
                
            rows = getattr(ds, 'Rows', 'N/A')
            cols = getattr(ds, 'Columns', 'N/A')
            frames = getattr(ds, 'NumberOfFrames', '1')
            print(f"DEBUG: DICOM Tags - Rows: {rows}, Cols: {cols}, Frames: {frames}", flush=True)

            pixel_array = ds.pixel_array
            print(f"DEBUG: Pixel array shape: {pixel_array.shape}, dtype: {pixel_array.dtype}", flush=True)
            
            photometric_interpretation = ds.get("PhotometricInterpretation", "MONOCHROME2")
            print(f"DEBUG: Photometric Interpretation: {photometric_interpretation}", flush=True)
            
            # Handle multi-frame
            if len(pixel_array.shape) == 3:
                # If shape is (Frames, Rows, Cols)
                if pixel_array.shape[0] == int(frames):
                    print(f"DEBUG: Multi-frame detected ({frames} frames), taking first frame", flush=True)
                    pixel_array = pixel_array[0]
                else:
                    # Check if it is RGB/YBR (Rows, Cols, Samples)
                    if pixel_array.shape[2] == 3:
                         print("DEBUG: 3D array implies (Rows, Cols, 3), keeping as is", flush=True)
                    else:
                         print(f"DEBUG: 3D array detected but first dim {pixel_array.shape[0]} != frames {frames}", flush=True)
            elif len(pixel_array.shape) == 4:
                print("DEBUG: 4D array (multi-frame RGB?) detected, taking first frame", flush=True)
                pixel_array = pixel_array[0]
            
            # Convert YBR to RGB if needed
            if photometric_interpretation in ['YBR_FULL', 'YBR_FULL_422']:
                try:
                    from pydicom.pixel_data_handlers.util import convert_color_space
                    print(f"DEBUG: Converting {photometric_interpretation} to RGB", flush=True)
                    pixel_array = convert_color_space(pixel_array, photometric_interpretation, 'RGB')
                except Exception as e:
                    print(f"DEBUG: Color space conversion failed: {e}", flush=True)

            print(f"DEBUG: Final pixel_array shape for conversion: {pixel_array.shape}", flush=True)

            # Handle Rescale Slope/Intercept if present
            if hasattr(ds, 'RescaleSlope') and hasattr(ds, 'RescaleIntercept'):
                pixel_array = pixel_array * ds.RescaleSlope + ds.RescaleIntercept
            
            # Normalize to 0-255
            pixel_array = pixel_array.astype(float)
            p_min = np.min(pixel_array)
            p_max = np.max(pixel_array)
            print(f"DEBUG: Pixel range: {p_min} to {p_max}", flush=True)
            
            if p_max > p_min:
                pixel_array = (pixel_array - p_min) / (p_max - p_min) * 255.0
            else:
                pixel_array = pixel_array * 0
                
            pixel_array = pixel_array.astype(np.uint8)
            
            img = Image.fromarray(pixel_array)
            if img.mode != 'RGB':
                img = img.convert('RGB')
                
            img_byte_arr = io.BytesIO()
            img.save(img_byte_arr, format='JPEG', quality=85)
            print("DEBUG: DICOM conversion successful", flush=True)
            return img_byte_arr.getvalue()
        except Exception as e:
            print(f"Error converting DICOM to JPG: {e}", flush=True)
            import traceback
            traceback.print_exc(file=sys.stdout)
            sys.stdout.flush()
            return None

    @staticmethod
    def process_new_instance(instance_id):
        """Process a new instance from Orthanc for WhatsApp notification."""
        config = WhatsAppService.get_config()
        if not config['auto_notify'] or not config['group_id']:
            return {'success': False, 'message': 'Auto notification disabled or Group ID missing'}

        try:
            # 1. Fetch instance metadata
            instance_tags = OrthancService._make_request(f'/instances/{instance_id}/tags?simplify=1')
            if not instance_tags:
                return {'success': False, 'message': 'Could not fetch instance tags'}

            patient_name = instance_tags.get('PatientName', 'UNKNOWN')
            patient_id = instance_tags.get('PatientID', 'UNKNOWN')
            modality = instance_tags.get('Modality', 'UNKNOWN')
            description = instance_tags.get('StudyDescription', '')

            # 2. Fetch instance file
            orthanc_config = OrthancService._get_orthanc_config()
            auth = (orthanc_config['username'], orthanc_config['password'])
            file_url = f"{orthanc_config['url']}/instances/{instance_id}/file"
            
            file_resp = requests.get(file_url, auth=auth, timeout=30)
            if not file_resp.ok:
                return {'success': False, 'message': 'Could not fetch DICOM file'}

            # 3. Convert to JPG
            jpg_bytes = WhatsAppService.convert_dicom_to_jpg(file_resp.content)
            if not jpg_bytes:
                return {'success': False, 'message': 'Conversion failed'}

            # 4. Send to WhatsApp
            caption = f"🖼️ *Gambar Baru Masuk*\n\n" \
                      f"👤 Pasien: {patient_name} ({patient_id})\n" \
                      f"📡 Modality: {modality}\n" \
                      f"📝 Ket: {description}\n\n" \
                      f"ID Instance: {instance_id}"
            
            return WhatsAppService.send_image(config['group_id'], jpg_bytes, caption)

        except Exception as e:
            return {'success': False, 'message': str(e)}
