"""Service for managing DICOM Modalities (remote PACS) configuration."""
import json
import os
from typing import List, Dict, Optional, Any
from flask import current_app
from app import db
from app.models import DicomModality
from app.services.orthanc_service import OrthancService


class DicomModalityService:
    """Service for managing DICOM modalities and syncing with Orthanc."""
    
    @staticmethod
    def get_all(active_only: bool = False) -> List[DicomModality]:
        """
        Get all DICOM modalities.
        
        Args:
            active_only: If True, return only active modalities
            
        Returns:
            List of DicomModality objects
        """
        query = DicomModality.query
        if active_only:
            query = query.filter_by(is_active=True)
        return query.order_by(DicomModality.name).all()
    
    @staticmethod
    def get_by_id(modality_id: int) -> Optional[DicomModality]:
        """
        Get modality by ID.
        
        Args:
            modality_id: Modality ID
            
        Returns:
            DicomModality object or None
        """
        return DicomModality.query.get(modality_id)
    
    @staticmethod
    def get_by_aet(aet: str) -> Optional[DicomModality]:
        """
        Get modality by AE Title.
        
        Args:
            aet: AE Title
            
        Returns:
            DicomModality object or None
        """
        return DicomModality.query.filter_by(aet=aet).first()
    
    @staticmethod
    def create(data: Dict[str, Any]) -> DicomModality:
        """
        Create new DICOM modality.
        
        Args:
            data: Dictionary with modality data
            
        Returns:
            Created DicomModality object
            
        Raises:
            ValueError: If validation fails
        """
        # Validate required fields
        required_fields = ['aet', 'name', 'host', 'port']
        for field in required_fields:
            if field not in data or not data[field]:
                raise ValueError(f"Field '{field}' is required")
        
        # Check if AET already exists
        existing = DicomModalityService.get_by_aet(data['aet'])
        if existing:
            raise ValueError(f"Modality with AET '{data['aet']}' already exists")
        
        # Validate AET length (max 16 characters for DICOM)
        if len(data['aet']) > 16:
            raise ValueError("AET must be 16 characters or less")
        
        # Validate port
        try:
            port = int(data['port'])
            if port < 1 or port > 65535:
                raise ValueError("Port must be between 1 and 65535")
        except (ValueError, TypeError):
            raise ValueError("Invalid port number")
        
        # Create modality
        modality = DicomModality(
            aet=data['aet'].strip().upper(),
            name=data['name'].strip(),
            host=data['host'].strip(),
            port=port,
            description=data.get('description', '').strip() if data.get('description') else None,
            is_active=data.get('is_active', True)
        )
        
        db.session.add(modality)
        db.session.commit()
        
        # Sync to Orthanc
        DicomModalityService.sync_to_orthanc(modality)
        
        return modality
    
    @staticmethod
    def update(modality_id: int, data: Dict[str, Any]) -> DicomModality:
        """
        Update DICOM modality.
        
        Args:
            modality_id: Modality ID
            data: Dictionary with updated data
            
        Returns:
            Updated DicomModality object
            
        Raises:
            ValueError: If validation fails or modality not found
        """
        modality = DicomModalityService.get_by_id(modality_id)
        if not modality:
            raise ValueError(f"Modality with ID {modality_id} not found")
        
        old_aet = modality.aet
        
        # Update fields
        if 'aet' in data and data['aet']:
            new_aet = data['aet'].strip().upper()
            if new_aet != old_aet:
                # Check if new AET already exists
                existing = DicomModalityService.get_by_aet(new_aet)
                if existing and existing.id != modality_id:
                    raise ValueError(f"Modality with AET '{new_aet}' already exists")
                
                if len(new_aet) > 16:
                    raise ValueError("AET must be 16 characters or less")
                
                modality.aet = new_aet
        
        if 'name' in data and data['name']:
            modality.name = data['name'].strip()
        
        if 'host' in data and data['host']:
            modality.host = data['host'].strip()
        
        if 'port' in data:
            try:
                port = int(data['port'])
                if port < 1 or port > 65535:
                    raise ValueError("Port must be between 1 and 65535")
                modality.port = port
            except (ValueError, TypeError):
                raise ValueError("Invalid port number")
        
        if 'description' in data:
            modality.description = data['description'].strip() if data['description'] else None
        
        if 'is_active' in data:
            modality.is_active = bool(data['is_active'])
        
        db.session.commit()
        
        # If AET changed, remove old one from Orthanc
        if old_aet != modality.aet:
            DicomModalityService.remove_from_orthanc(old_aet)
        
        # Sync updated modality to Orthanc
        DicomModalityService.sync_to_orthanc(modality)
        
        return modality
    
    @staticmethod
    def delete(modality_id: int) -> bool:
        """
        Delete DICOM modality.
        
        Args:
            modality_id: Modality ID
            
        Returns:
            True if deleted successfully
            
        Raises:
            ValueError: If modality not found
        """
        modality = DicomModalityService.get_by_id(modality_id)
        if not modality:
            raise ValueError(f"Modality with ID {modality_id} not found")
        
        aet = modality.aet
        
        db.session.delete(modality)
        db.session.commit()
        
        # Remove from Orthanc
        DicomModalityService.remove_from_orthanc(aet)
        
        return True
    
    @staticmethod
    def sync_to_orthanc(modality: DicomModality) -> bool:
        """
        Sync modality to Orthanc via REST API.
        
        Args:
            modality: DicomModality object
            
        Returns:
            True if successful
        """
        if not modality.is_active:
            # If inactive, remove from Orthanc
            return DicomModalityService.remove_from_orthanc(modality.aet)
        
        try:
            # Orthanc modality format: [AET, Host, Port]
            modality_config = [
                modality.aet,
                modality.host,
                modality.port
            ]
            
            # Update modality in Orthanc via API
            endpoint = f'/modalities/{modality.aet}'
            result = OrthancService._make_request(
                endpoint=endpoint,
                method='PUT',
                data=modality_config
            )
            
            # Also update orthanc.json file for persistence
            DicomModalityService.sync_to_json()
            
            return result is not None
        except Exception as e:
            current_app.logger.error(f"Failed to sync modality {modality.aet} to Orthanc: {str(e)}")
            return False
    
    @staticmethod
    def remove_from_orthanc(aet: str) -> bool:
        """
        Remove modality from Orthanc via REST API.
        
        Args:
            aet: AE Title to remove
            
        Returns:
            True if successful
        """
        try:
            endpoint = f'/modalities/{aet}'
            result = OrthancService._make_request(
                endpoint=endpoint,
                method='DELETE'
            )
            
            # Also update orthanc.json file
            DicomModalityService.sync_to_json()
            
            return True
        except Exception as e:
            current_app.logger.error(f"Failed to remove modality {aet} from Orthanc: {str(e)}")
            return False
    
    @staticmethod
    def sync_to_json() -> bool:
        """
        Update orthanc.json file with all active modalities from database.
        
        Returns:
            True if successful
        """
        try:
            orthanc_json_path = os.path.join(
                current_app.root_path,
                '..',
                'orthanc',
                'orthanc.json'
            )
            
            # Read current orthanc.json
            with open(orthanc_json_path, 'r') as f:
                config = json.load(f)
            
            # Get all active modalities from database
            modalities = DicomModalityService.get_all(active_only=True)
            
            # Build DicomModalities section
            dicom_modalities = {}
            for modality in modalities:
                dicom_modalities[modality.aet] = [
                    modality.aet,
                    modality.host,
                    modality.port
                ]
            
            # Update config
            config['DicomModalities'] = dicom_modalities
            
            # Write back to file
            with open(orthanc_json_path, 'w') as f:
                json.dump(config, f, indent=4)
            
            current_app.logger.info(f"Updated orthanc.json with {len(dicom_modalities)} modalities")
            return True
            
        except Exception as e:
            current_app.logger.error(f"Failed to update orthanc.json: {str(e)}")
            return False
    
    @staticmethod
    def load_from_json() -> int:
        """
        Import modalities from orthanc.json to database.
        This is useful for initial setup or migration.
        
        Returns:
            Number of modalities imported
        """
        try:
            orthanc_json_path = os.path.join(
                current_app.root_path,
                '..',
                'orthanc',
                'orthanc.json'
            )
            
            # Read orthanc.json
            with open(orthanc_json_path, 'r') as f:
                config = json.load(f)
            
            dicom_modalities = config.get('DicomModalities', {})
            imported_count = 0
            
            for aet, config_data in dicom_modalities.items():
                # Check if already exists
                existing = DicomModalityService.get_by_aet(aet)
                if existing:
                    current_app.logger.info(f"Modality {aet} already exists, skipping")
                    continue
                
                # Parse config: [AET, Host, Port]
                if isinstance(config_data, list) and len(config_data) >= 3:
                    modality = DicomModality(
                        aet=config_data[0],
                        name=aet,  # Use AET as name initially
                        host=config_data[1],
                        port=config_data[2],
                        is_active=True
                    )
                    db.session.add(modality)
                    imported_count += 1
            
            if imported_count > 0:
                db.session.commit()
                current_app.logger.info(f"Imported {imported_count} modalities from orthanc.json")
            
            return imported_count
            
        except Exception as e:
            current_app.logger.error(f"Failed to load modalities from orthanc.json: {str(e)}")
            db.session.rollback()
            return 0
    
    @staticmethod
    def test_connection(modality_id: int) -> Dict[str, Any]:
        """
        Test connection to a DICOM modality using C-ECHO.
        
        Args:
            modality_id: Modality ID
            
        Returns:
            Dictionary with test results
        """
        modality = DicomModalityService.get_by_id(modality_id)
        if not modality:
            return {
                'success': False,
                'message': 'Modality not found'
            }
        
        try:
            # Use Orthanc's echo endpoint
            endpoint = f'/modalities/{modality.aet}/echo'
            result = OrthancService._make_request(endpoint=endpoint, method='POST', data={})
            
            if result is not None:
                return {
                    'success': True,
                    'message': f'Successfully connected to {modality.name}'
                }
            else:
                return {
                    'success': False,
                    'message': 'Failed to connect to modality'
                }
        except Exception as e:
            return {
                'success': False,
                'message': f'Connection error: {str(e)}'
            }
