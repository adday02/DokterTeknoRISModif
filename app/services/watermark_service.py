import os
import io
import uuid
import pydicom
from PIL import Image, ImageDraw, ImageFont
import numpy as np
from pydicom.uid import generate_uid
from flask import current_app
from app.services.orthanc_service import OrthancService
from app.models import HospitalSettings

# Replicating logic from orthanc/scripts/watermark.py but adapted for Flask Service
# and fixing SeriesInstanceUID grouping

class WatermarkService:
    
    @staticmethod
    def get_logo_path():
        # Assuming logo is stored where the app can access
        # In Docker, app might share volume. 
        # The script used '/app/static/uploads/hospital_logo.png'
        # Let's check where HospitalSettings saves the logo in the Flask app references
        # Usually app.config['UPLOAD_FOLDER'] matched /app/static/uploads
        return os.path.join(current_app.static_folder, 'uploads', 'hospital_logo.png')

    @staticmethod
    def add_watermark_footer(pixel_array, hospital_name, logo_path):
        """
        Add watermark footer BELOW the image (extend height)
        """
        # Convert to PIL Image
        if len(pixel_array.shape) == 2:  # Grayscale
            img = Image.fromarray(pixel_array).convert('RGB')
        else:
            img = Image.fromarray(pixel_array)
        
        original_width, original_height = img.size
        
        # Footer height (10% of image height, min 80px, max 150px)
        footer_height = max(80, min(150, int(original_height * 0.1)))
        
        # Create new image with extended height
        new_height = original_height + footer_height
        new_img = Image.new('RGB', (original_width, new_height), color='black')
        
        # Paste original image at top
        new_img.paste(img, (0, 0))
        
        # Draw on footer area
        draw = ImageDraw.Draw(new_img)
        
        # Add logo (left side of footer)
        text_x = 20
        if os.path.exists(logo_path):
            try:
                logo = Image.open(logo_path)
                # Resize logo proportionally to fit footer
                logo_height = int(footer_height * 0.7)
                aspect_ratio = logo.width / logo.height
                logo_width = int(logo_height * aspect_ratio)
                logo = logo.resize((logo_width, logo_height), Image.LANCZOS)
                
                # Center logo vertically in footer
                logo_y = original_height + (footer_height - logo_height) // 2
                logo_x = 20
                
                # Paste with alpha if available
                if logo.mode == 'RGBA':
                    new_img.paste(logo, (logo_x, logo_y), logo)
                else:
                    new_img.paste(logo, (logo_x, logo_y))
                
                text_x = logo_x + logo_width + 20
            except Exception as e:
                print(f"Error adding logo: {e}")
        
        # Add hospital name (right of logo)
        try:
            font_size = int(footer_height * 0.35)
            # Try system fonts or default
            try:
                font = ImageFont.truetype("DejaVuSans-Bold.ttf", font_size)
            except:
                try:
                    font = ImageFont.truetype("/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf", font_size)
                except:
                    font = ImageFont.load_default()
        except:
             font = ImageFont.load_default()
        
        text_y = original_height + (footer_height // 2) - (font_size // 2)
        
        # Draw text with outline for better visibility
        outline_width = 2
        for adj_x in range(-outline_width, outline_width + 1):
            for adj_y in range(-outline_width, outline_width + 1):
                draw.text((text_x + adj_x, text_y + adj_y), hospital_name, fill="black", font=font)
        
        draw.text((text_x, text_y), hospital_name, fill="white", font=font)
        
        # Convert back to numpy array
        return np.array(new_img)

    @staticmethod
    def process_study(study_id):
        """
        Manually process a study to add watermarks.
        Creates a NEW series for each existing series in the study.
        """
        settings = HospitalSettings.query.first()
        if not settings:
            return {'success': False, 'message': 'Hospital settings not found'}
            
        hospital_name = settings.hospital_name or "Hospital Name"
        logo_path = WatermarkService.get_logo_path()
        
        # Get Study Details
        study_details = OrthancService.get_study_details(study_id)
        if not study_details:
            return {'success': False, 'message': 'Study not found in Orthanc'}

        series_list = study_details.get('Series', [])
        
        processed_count = 0
        skipped_count = 0
        errors = []
        
        # Determine Series List (Orthanc might return list of IDs vs full dicts depending on endpoint)
        # get_study_details usually calls /studies/{id} which returns Series as list of IDs
        
        if not series_list:
             return {'success': False, 'message': 'No series in study'}

        for series_id in series_list:
            # Fetch Series Instances
            series_info = OrthancService._make_request(f'/series/{series_id}')
            if not series_info:
                continue
                
            instances = series_info.get('Instances', [])
            
            # Check if already watermarked
            series_desc = series_info.get('MainDicomTags', {}).get('SeriesDescription', '')
            if 'WATERMARKED' in series_desc:
                skipped_count += len(instances)
                continue
                
            # Generate NEW SeriesInstanceUID for this Batch
            new_series_uid = generate_uid()
            
            for instance_id in instances:
                try:
                    # Download File
                    resp = OrthancService._make_request(f'/instances/{instance_id}/file', method='GET')
                    # Note: _make_request might parse JSON. For binary, we need raw request or update helper
                    # _make_request uses requests.get().json() usually?
                    # Let's check _make_request implementation again.
                    # It returns response.json() if status 200.
                    # If we want binary content, we should construct URL ourselves or add flag to helper.
                    
                    # Workaround: Use requests directly for binary to be safe
                    config = OrthancService._get_orthanc_config()
                    auth = (config['username'], config['password'])
                    file_url = f"{config['url']}/instances/{instance_id}/file"
                    
                    file_resp = requests.get(file_url, auth=auth, timeout=30)
                    if not file_resp.ok:
                         errors.append(f"Failed to download instance {instance_id}")
                         continue
                         
                    # Process DICOM
                    ds = pydicom.dcmread(io.BytesIO(file_resp.content))
                    
                    # Skip if not image
                    if not hasattr(ds, 'PixelData'):
                        skipped_count += 1
                        continue
                        
                    pixel_array = ds.pixel_array
                    modified_pixels = WatermarkService.add_watermark_footer(pixel_array, hospital_name, logo_path)
                    
                    # Create New DS
                    new_ds = ds.copy()
                    new_ds.PixelData = modified_pixels.tobytes()
                    new_ds.Rows, new_ds.Columns = modified_pixels.shape[:2]
                    
                    if len(modified_pixels.shape) == 3:
                        new_ds.SamplesPerPixel = 3
                        new_ds.PhotometricInterpretation = "RGB"
                        new_ds.PlanarConfiguration = 0
                        
                    # Set Series UID (Group together!)
                    new_ds.SeriesInstanceUID = new_series_uid
                    
                    # Update Description
                    if hasattr(new_ds, 'SeriesDescription'):
                        new_ds.SeriesDescription = f"{new_ds.SeriesDescription} - WATERMARKED"
                    else:
                        new_ds.SeriesDescription = "WATERMARKED"
                        
                    # New SOP Instance UID
                    new_ds.SOPInstanceUID = generate_uid()
                    
                    # Save and Upload
                    out_buffer = io.BytesIO()
                    new_ds.save_as(out_buffer, write_like_original=False)
                    out_buffer.seek(0)
                    
                    upload_resp = requests.post(
                        f"{config['url']}/instances",
                        auth=auth,
                        data=out_buffer.getvalue(),
                        headers={'Content-Type': 'application/dicom'},
                        timeout=30
                    )
                    
                    if upload_resp.ok:
                        processed_count += 1
                    else:
                        errors.append(f"Upload failed for {instance_id}")
                        
                except Exception as e:
                    errors.append(f"Error processing {instance_id}: {str(e)}")
                    
        return {
            'success': True,
            'processed': processed_count,
            'skipped': skipped_count,
            'errors': errors
        }
