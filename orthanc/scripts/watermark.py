#!/usr/bin/env python3
"""
DICOM Watermark Script
Called by Orthanc Lua script to add watermark to DICOM images
"""

import sys
import os
import json
import requests
from io import BytesIO
import pydicom
from PIL import Image, ImageDraw, ImageFont
import numpy as np
from pydicom.uid import generate_uid

# Configuration
API_URL = os.getenv('APP_URL', 'http://dokterteknoris-app:5000')
LOGO_PATH = '/app/static/uploads/hospital_logo.png'


def get_hospital_settings():
    """Fetch hospital settings from DokterTeknoRIS API"""
    try:
        response = requests.get(f'{API_URL}/api/v1/settings/hospital', timeout=2)
        if response.ok:
            return response.json()
    except Exception as e:
        print(f"Error fetching settings: {e}", file=sys.stderr)
    return {'watermark_enabled': False}


def add_watermark_footer(pixel_array, hospital_name, logo_path):
    """
    Add watermark footer BELOW the image (extend height)
    
    Args:
        pixel_array: numpy array of pixel data
        hospital_name: str
        logo_path: path to logo file
    
    Returns:
        Modified pixel array with footer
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
            print(f"Error adding logo: {e}", file=sys.stderr)
            text_x = 20
    else:
        text_x = 20
    
    # Add hospital name (right of logo)
    try:
        font_size = int(footer_height * 0.35)
        font = ImageFont.truetype("/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf", font_size)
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


def process_dicom(orthanc_id, orthanc_url, orthanc_user, orthanc_pass):
    """
    Process DICOM file: download, add watermark, upload as new series
    
    Args:
        orthanc_id: Orthanc instance ID
        orthanc_url: Orthanc server URL
        orthanc_user: Orthanc username
        orthanc_pass: Orthanc password
    
    Returns:
        dict with status and message
    """
    settings = get_hospital_settings()
    
    # Check if watermark is enabled
    if not settings.get('watermark_enabled', False):
        return {'status': 'skipped', 'message': 'Watermark disabled'}
    
    hospital_name = settings.get('hospital_name', '')
    if not hospital_name:
        return {'status': 'skipped', 'message': 'No hospital name configured'}
    
    try:
        # Download DICOM from Orthanc
        auth = (orthanc_user, orthanc_pass)
        response = requests.get(f'{orthanc_url}/instances/{orthanc_id}/file', auth=auth, timeout=10)
        
        if not response.ok:
            return {'status': 'error', 'message': f'Failed to download DICOM: {response.status_code}'}
        
        # Parse DICOM
        ds = pydicom.dcmread(BytesIO(response.content))
        
        # Skip if not an image
        if not hasattr(ds, 'PixelData'):
            return {'status': 'skipped', 'message': 'Not an image'}
        
        # Skip if already watermarked
        if hasattr(ds, 'SeriesDescription') and 'WATERMARKED' in str(ds.SeriesDescription):
            return {'status': 'skipped', 'message': 'Already watermarked'}
        
        # Get pixel array
        pixel_array = ds.pixel_array
        
        # Add watermark footer
        modified_pixels = add_watermark_footer(pixel_array, hospital_name, LOGO_PATH)
        
        # Create NEW DICOM instance (don't modify original)
        new_ds = ds.copy()
        
        # Update pixel data
        new_ds.PixelData = modified_pixels.tobytes()
        new_ds.Rows, new_ds.Columns = modified_pixels.shape[:2]
        
        # Update to RGB if needed
        if len(modified_pixels.shape) == 3:
            new_ds.SamplesPerPixel = 3
            new_ds.PhotometricInterpretation = "RGB"
            new_ds.PlanarConfiguration = 0
        
        # Generate new Series UID (creates separate series)
        new_ds.SeriesInstanceUID = generate_uid()
        
        # Update Series Description to mark as watermarked
        if hasattr(new_ds, 'SeriesDescription'):
            new_ds.SeriesDescription = f"{new_ds.SeriesDescription} - WATERMARKED"
        else:
            new_ds.SeriesDescription = "WATERMARKED"
        
        # Generate new SOP Instance UID
        new_ds.SOPInstanceUID = generate_uid()
        
        # Save to bytes
        modified_dicom = BytesIO()
        new_ds.save_as(modified_dicom, write_like_original=False)
        modified_dicom.seek(0)
        
        # Upload as NEW instance to Orthanc
        upload_response = requests.post(
            f'{orthanc_url}/instances',
            auth=auth,
            data=modified_dicom.getvalue(),
            headers={'Content-Type': 'application/dicom'},
            timeout=10
        )
        
        if not upload_response.ok:
            return {'status': 'error', 'message': f'Failed to upload: {upload_response.status_code}'}
        
        return {
            'status': 'success',
            'message': f'Watermarked copy created',
            'original_series': str(ds.SeriesInstanceUID),
            'watermarked_series': str(new_ds.SeriesInstanceUID)
        }
        
    except Exception as e:
        return {'status': 'error', 'message': str(e)}


if __name__ == '__main__':
    # Read arguments from Lua script
    if len(sys.argv) < 5:
        print(json.dumps({'status': 'error', 'message': 'Missing arguments'}))
        sys.exit(1)
    
    orthanc_id = sys.argv[1]
    orthanc_url = sys.argv[2]
    orthanc_user = sys.argv[3]
    orthanc_pass = sys.argv[4]
    
    result = process_dicom(orthanc_id, orthanc_url, orthanc_user, orthanc_pass)
    print(json.dumps(result))
