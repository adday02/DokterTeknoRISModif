"""Barcode Service for generating QR codes and barcodes."""
import qrcode
import barcode
from barcode.writer import ImageWriter
from io import BytesIO
import base64
import json
from typing import Dict, Optional


class BarcodeService:
    """Service for generating QR codes and barcodes for worklists."""
    
    @staticmethod
    def generate_qr_code(data: Dict, size: int = 200) -> str:
        """
        Generate QR code from data dictionary.
        
        Args:
            data: Dictionary with worklist data
            size: QR code size in pixels
            
        Returns:
            Base64-encoded PNG image
        """
        # Convert data to JSON string
        json_data = json.dumps(data, ensure_ascii=False)
        
        # Create QR code
        qr = qrcode.QRCode(
            version=None,  # Auto-determine version
            error_correction=qrcode.constants.ERROR_CORRECT_M,
            box_size=10,
            border=4,
        )
        qr.add_data(json_data)
        qr.make(fit=True)
        
        # Generate image
        img = qr.make_image(fill_color="black", back_color="white")
        
        # Resize to requested size
        img = img.resize((size, size))
        
        # Convert to base64
        buffer = BytesIO()
        img.save(buffer, format='PNG')
        buffer.seek(0)
        img_base64 = base64.b64encode(buffer.getvalue()).decode('utf-8')
        
        return f"data:image/png;base64,{img_base64}"
    
    @staticmethod
    def generate_barcode_128(text: str, width: int = 2, height: int = 50) -> str:
        """
        Generate Code128 barcode.
        
        Args:
            text: Text to encode (accession number)
            width: Bar width multiplier
            height: Barcode height in mm
            
        Returns:
            Base64-encoded PNG image
        """
        try:
            # Create Code128 barcode
            code128 = barcode.get_barcode_class('code128')
            
            # Generate barcode
            buffer = BytesIO()
            code128(text, writer=ImageWriter()).write(
                buffer,
                options={
                    'module_width': width / 10.0,  # Convert to mm
                    'module_height': height,
                    'quiet_zone': 6.5,
                    'font_size': 10,
                    'text_distance': 5,
                    'write_text': True
                }
            )
            
            buffer.seek(0)
            img_base64 = base64.b64encode(buffer.getvalue()).decode('utf-8')
            
            return f"data:image/png;base64,{img_base64}"
        except Exception as e:
            print(f"Barcode generation error: {e}")
            return ""
    
    @staticmethod
    def get_barcode_data(worklist) -> Dict:
        """
        Format worklist data for QR code.
        
        Args:
            worklist: Worklist model instance
            
        Returns:
            Dictionary with formatted data
        """
        return {
            'type': 'radiology_worklist',
            'accession_number': worklist.accession_number,
            'patient_id': worklist.patient.patient_id if worklist.patient else '',
            'patient_name': worklist.patient.patient_name if worklist.patient else '',
            'study_code': worklist.study.study_code if worklist.study else '',
            'modality': worklist.study.modality if worklist.study else '',
            'scheduled_date': worklist.scheduled_date.isoformat() if worklist.scheduled_date else '',
            'scheduled_time': worklist.scheduled_time.isoformat() if worklist.scheduled_time else '',
            'referring_physician': worklist.referring_physician or ''
        }
    
    @staticmethod
    def generate_worklist_qr(worklist, size: int = 200) -> str:
        """
        Generate QR code for a worklist.
        
        Args:
            worklist: Worklist model instance
            size: QR code size in pixels
            
        Returns:
            Base64-encoded PNG image
        """
        data = BarcodeService.get_barcode_data(worklist)
        return BarcodeService.generate_qr_code(data, size)
    
    @staticmethod
    def generate_worklist_barcode(worklist) -> str:
        """
        Generate Code128 barcode for a worklist (accession number).
        
        Args:
            worklist: Worklist model instance
            
        Returns:
            Base64-encoded PNG image
        """
        return BarcodeService.generate_barcode_128(worklist.accession_number)
    
    @staticmethod
    def generate_both(worklist, qr_size: int = 200) -> Dict[str, str]:
        """
        Generate both QR code and barcode for a worklist.
        
        Args:
            worklist: Worklist model instance
            qr_size: QR code size in pixels
            
        Returns:
            Dictionary with 'qr_code' and 'barcode' keys
        """
        return {
            'qr_code': BarcodeService.generate_worklist_qr(worklist, qr_size),
            'barcode': BarcodeService.generate_worklist_barcode(worklist),
            'data': BarcodeService.get_barcode_data(worklist)
        }
