"""Orthanc Service for interacting with Orthanc REST API."""
import requests
from flask import current_app
from typing import Optional, Dict, List, Any


class OrthancService:
    """Service for interacting with Orthanc PACS via REST API."""
    
    @staticmethod
    def _get_orthanc_config():
        """Get Orthanc configuration from app config."""
        return {
            'url': current_app.config.get('ORTHANC_URL', 'http://localhost:8042'),
            'username': current_app.config.get('ORTHANC_USERNAME', 'orthanc'),
            'password': current_app.config.get('ORTHANC_PASSWORD', 'orthanc')
        }
    
    @staticmethod
    def _make_request(endpoint: str, method: str = 'GET', data: Optional[Dict] = None) -> Optional[Dict]:
        """
        Make HTTP request to Orthanc API.
        
        Args:
            endpoint: API endpoint (e.g., '/studies')
            method: HTTP method (GET, POST, etc.)
            data: Request payload for POST/PUT
            
        Returns:
            Response JSON or None if error
        """
        config = OrthancService._get_orthanc_config()
        url = f"{config['url']}{endpoint}"
        auth = (config['username'], config['password'])
        
        try:
            if method == 'GET':
                response = requests.get(url, auth=auth, timeout=10)
            elif method == 'POST':
                response = requests.post(url, auth=auth, json=data, timeout=10)
            elif method == 'DELETE':
                response = requests.delete(url, auth=auth, timeout=10)
            else:
                return None
            
            response.raise_for_status()
            
            # Some endpoints return empty response
            if response.status_code == 204 or not response.content:
                return {}
            
            return response.json()
        except requests.exceptions.RequestException as e:
            print(f"Orthanc API error: {e}")
            if hasattr(e, 'response') and e.response is not None:
                print(f"Response status: {e.response.status_code}")
                print(f"Response text: {e.response.text}")
            return None
    
    @staticmethod
    def get_studies() -> List[str]:
        """
        Get list of all study IDs in Orthanc.
        
        Returns:
            List of Orthanc study IDs
        """
        result = OrthancService._make_request('/studies')
        return result if result else []
    
    @staticmethod
    def get_study_details(orthanc_id: str) -> Optional[Dict[str, Any]]:
        """
        Get detailed information about a study.
        
        Args:
            orthanc_id: Orthanc internal study ID
            
        Returns:
            Study metadata dictionary
        """
        return OrthancService._make_request(f'/studies/{orthanc_id}')
    
    @staticmethod
    def search_studies(
        accession_number: Optional[str] = None,
        patient_id: Optional[str] = None,
        study_date: Optional[str] = None,
        modality: Optional[str] = None
    ) -> List[Dict[str, Any]]:
        """
        Search studies in Orthanc with filters.
        
        Args:
            accession_number: Accession number to search
            patient_id: Patient ID (No. Rekam Medis)
            study_date: Study date in YYYYMMDD format
            modality: Modality type (CT, MR, CR, etc.)
            
        Returns:
            List of matching studies with metadata
        """
        # Build query payload
        query = {
            'Level': 'Study',
            'Query': {}
        }
        
        if accession_number:
            query['Query']['AccessionNumber'] = accession_number
        if patient_id:
            query['Query']['PatientID'] = patient_id
        if study_date:
            query['Query']['StudyDate'] = study_date
        if modality:
            query['Query']['ModalitiesInStudy'] = modality
        
        # If no filters, return empty
        if not query['Query']:
            return []
        
        # Execute query
        result = OrthancService._make_request('/tools/find', method='POST', data=query)
        
        if not result:
            return []
        
        # Get details for each study
        studies = []
        for study_id in result:
            details = OrthancService.get_study_details(study_id)
            if details:
                studies.append(details)
        
        return studies
    
    @staticmethod
    def get_study_by_accession(accession_number: str) -> Optional[Dict[str, Any]]:
        """
        Get study by accession number.
        
        Args:
            accession_number: Accession number to search
            
        Returns:
            Study metadata or None if not found
        """
        studies = OrthancService.search_studies(accession_number=accession_number)
        return studies[0] if studies else None
    
    @staticmethod
    def get_study_by_patient_date(patient_id: str, study_date: str, modality: Optional[str] = None) -> List[Dict[str, Any]]:
        """
        Get studies by patient ID and study date.
        
        Args:
            patient_id: Patient ID (No. Rekam Medis)
            study_date: Study date in YYYYMMDD format
            modality: Optional modality filter
            
        Returns:
            List of matching studies
        """
        return OrthancService.search_studies(
            patient_id=patient_id,
            study_date=study_date,
            modality=modality
        )
    
    @staticmethod
    def get_viewer_url(orthanc_id: str) -> str:
        """
        Generate Stone Viewer URL for a study.
        
        Args:
            orthanc_id: Orthanc internal study ID
            
        Returns:
            URL to open study in Stone Viewer
        """
        config = OrthancService._get_orthanc_config()
        return f"{config['url']}/stone-webviewer/index.html?study={orthanc_id}"
    
    @staticmethod
    def extract_dicom_tags(study_details: Dict[str, Any]) -> Dict[str, Any]:
        """
        Extract relevant DICOM tags from Orthanc study details.
        
        Args:
            study_details: Raw study details from Orthanc API
            
        Returns:
            Dictionary with extracted DICOM tags
        """
        main_tags = study_details.get('MainDicomTags', {})
        patient_tags = study_details.get('PatientMainDicomTags', {})
        
        # Default values
        extracted_tags = {
            'study_instance_uid': main_tags.get('StudyInstanceUID', ''),
            'accession_number': main_tags.get('AccessionNumber', ''),
            'study_date': main_tags.get('StudyDate', ''),
            'study_time': main_tags.get('StudyTime', ''),
            'study_description': main_tags.get('StudyDescription', ''),
            'referring_physician': main_tags.get('ReferringPhysicianName', ''),
            'patient_id': patient_tags.get('PatientID', ''),
            'patient_name': patient_tags.get('PatientName', ''),
            'patient_birth_date': patient_tags.get('PatientBirthDate', ''),
            'patient_sex': patient_tags.get('PatientSex', ''),
            'modality': study_details.get('RequestedTags', {}).get('ModalitiesInStudy', ''),
            'number_of_series': len(study_details.get('Series', [])),
            'number_of_instances': 0 # Default to 0 if we can't calculate easily from non-expanded response
        }
        
        # Try to calculate instances if Series data is expanded (list of dicts)
        series_list = study_details.get('Series', [])
        if series_list and isinstance(series_list[0], dict):
            extracted_tags['number_of_series'] = len(series_list)
            extracted_tags['number_of_instances'] = sum(
                s.get('Instances', 0) if isinstance(s.get('Instances'), int) 
                else len(s.get('Instances', []))
                for s in series_list
            )
        
        return extracted_tags
    
    @staticmethod
    def get_system_info() -> Optional[Dict[str, Any]]:
        """
        Get Orthanc system information.
        
        Returns:
            System info dictionary
        """
        return OrthancService._make_request('/system')
    
    @staticmethod
    def modify_study(orthanc_id: str, tags: Dict[str, Any]) -> Optional[Dict[str, Any]]:
        """
        Modify DICOM tags of a study in Orthanc.
        
        Args:
            orthanc_id: Orthanc internal study ID
            tags: Dictionary of tags to replace (e.g., {'AccessionNumber': '123'})
            
        Returns:
            True if successful, False otherwise
        """
        payload = {
            "Replace": tags,
            "Force": True  # Required to modify patient/study level tags
        }
        
        # /studies/{id}/modify returns the ID of the NEW study (original is deleted/modified)
        # Note: Orthanc creates a NEW study instance when modifying MainDicomTags unless configured otherwise,
        # but for simple AccessionNumber updates it usually keeps structure.
        result = OrthancService._make_request(
            f'/studies/{orthanc_id}/modify',
            method='POST',
            data=payload
        )
        
        return result


    @staticmethod
    def is_orthanc_available() -> bool:
        """
        Check if Orthanc server is available.
        
        Returns:
            True if Orthanc is reachable, False otherwise
        """
        info = OrthancService.get_system_info()
        return info is not None

    @staticmethod
    def send_study_to_modality(orthanc_id: str, modality_aet: str) -> Dict[str, Any]:
        """
        Send study to DICOM modality (C-STORE).
        
        Args:
            orthanc_id: Orthanc internal study ID
            modality_aet: Target modality AE Title
            
        Returns:
            Result dictionary with success status
        """
        try:
            # Orthanc /modalities/{aet}/store expects plain text UUID, not JSON
            config = OrthancService._get_orthanc_config()
            url = f"{config['url']}/modalities/{modality_aet}/store"
            auth = (config['username'], config['password'])
            
            # Send as plain text, not JSON
            # Note: _make_request forces json=data which wraps string in quotes
            response = requests.post(
                url,
                auth=auth,
                data=orthanc_id,  # Raw UUID string
                timeout=300  # Longer timeout for DICOM transfer
            )
            
            if response.ok:
                return {
                    'success': True,
                    'message': f'Study sent to {modality_aet}',
                    'orthanc_id': orthanc_id
                }
            else:
                return {
                    'success': False,
                    'message': f'Failed to send study to {modality_aet}. Orthanc: {response.text}',
                    'orthanc_id': orthanc_id
                }
        except Exception as e:
            return {
                'success': False,
                'message': f'Error sending study: {str(e)}',
                'orthanc_id': orthanc_id
            }
    
    @staticmethod
    def get_studies_with_filter(filter_text: str = 'PR', date_from: Optional[str] = None, date_to: Optional[str] = None) -> List[Dict[str, Any]]:
        """
        Get studies filtering by accession number (partial match).
        
        Args:
            filter_text: Text to search in accession number (default: 'PR')
            date_from: Start date in YYYY-MM-DD format (optional)
            date_to: End date in YYYY-MM-DD format (optional)
            
        Returns:
            List of matching studies with metadata
        """
        # Get all studies
        all_study_ids = OrthancService.get_studies()
        
        matching_studies = []
        
        for study_id in all_study_ids:
            details = OrthancService.get_study_details(study_id)
            if details:
                tags = OrthancService.extract_dicom_tags(details)
                accession = tags.get('accession_number', '') or ''
                study_date = tags.get('study_date', '')
                
                # Filter by accession (contains, case-insensitive)
                # If filter_text is empty, include all (or apply other logic if needed, but here we assume filter is desired)
                if filter_text and filter_text.lower() not in accession.lower():
                    continue
                
                # Filter by date range if provided
                if date_from or date_to:
                    # Convert DICOM date (YYYYMMDD) to comparable format
                    if study_date and len(study_date) == 8:
                        study_date_formatted = f"{study_date[:4]}-{study_date[4:6]}-{study_date[6:8]}"
                        
                        if date_from and study_date_formatted < date_from:
                            continue
                        if date_to and study_date_formatted > date_to:
                            continue
                    elif date_from or date_to:
                        # Skip if date filter is set but study has no date
                        continue
                
                # Add orthanc_id to tags
                tags['orthanc_id'] = study_id
                matching_studies.append(tags)
        
        return matching_studies
    
    @staticmethod
    def send_studies_to_router(
        study_ids: List[str],
        router_aet: str,
        accession_prefix: Optional[str] = None
    ) -> Dict[str, Any]:
        """
        Send multiple studies to DICOM router.
        
        Args:
            study_ids: List of Orthanc study IDs to send
            router_aet: DICOM router AE Title
            accession_prefix: Optional filter by accession number prefix
            
        Returns:
            Result dictionary with success/failed counts
        """
        results = {
            'success': [],
            'failed': [],
            'total': len(study_ids)
        }
        
        # 1. Ensure Router AET is registered/updated with correct config
        # We do this every time to ensure it points to the correct host (e.g. local container vs cloud)
        dicom_host = current_app.config.get('DICOM_ROUTER_HOST')
        dicom_port = current_app.config.get('DICOM_ROUTER_PORT')
        
        if dicom_host and dicom_port:
            # Use the provided router_aet as the AE title
            print(f"Ensuring modality registration: {router_aet} -> {dicom_host}:{dicom_port}")
            config = [router_aet, dicom_host, int(dicom_port)]
            
            try:
                # Use requests directly because _make_request might not support PUT/JSON-list body correctly yet
                orthanc_config = OrthancService._get_orthanc_config()
                response = requests.put(
                    f"{orthanc_config['url']}/modalities/{router_aet}",
                    auth=(orthanc_config['username'], orthanc_config['password']),
                    json=config,
                    timeout=5
                )
                if not response.ok:
                    print(f"Warning: Failed to register router: {response.text}")
            except Exception as e:
                print(f"Error registering router: {e}")
        else:
            print(f"Warning: Missing DICOM_ROUTER_HOST/PORT config. Skipping auto-registration for {router_aet}")

        for study_id in study_ids:
            # If prefix filter is set, check accession number
            if accession_prefix:
                details = OrthancService.get_study_details(study_id)
                if details:
                    tags = OrthancService.extract_dicom_tags(details)
                    accession = tags.get('accession_number', '')
                    
                    if not accession.startswith(accession_prefix):
                        continue  # Skip this study
            
            # Send study
            result = OrthancService.send_study_to_modality(study_id, router_aet)
            
            if result['success']:
                results['success'].append({
                    'orthanc_id': study_id,
                    'message': result['message']
                })
            else:
                results['failed'].append({
                    'orthanc_id': study_id,
                    'error': result['message']
                })
        
        return {
            'success': len(results['failed']) == 0,
            'message': f"Sent {len(results['success'])} of {results['total']} studies to {router_aet}",
            'results': results
        }
    
    @staticmethod
    def get_modalities() -> List[str]:
        """
        Get list of configured DICOM modalities in Orthanc.
        
        Returns:
            List of modality AE Titles
        """
        result = OrthancService._make_request('/modalities')
        return result if result else []
    
    @staticmethod
    def get_modality_config(modality_aet: str) -> Optional[Dict[str, Any]]:
        """
        Get configuration for a specific modality.
        
        Args:
            modality_aet: Modality AE Title
            
        Returns:
            Modality configuration dictionary
        """
        return OrthancService._make_request(f'/modalities/{modality_aet}/configuration')

    @staticmethod
    def query_remote_modality(modality_aet: str, query: Dict[str, Any]) -> List[Dict[str, Any]]:
        """
        Query remote modality (C-FIND).
        """
        payload = {
            "Level": "Study",
            "Query": query,
            "Normalize": True  # Easier parsing
        }
        
        print(f"C-FIND Request to {modality_aet}: {payload}")
        response = OrthancService._make_request(f'/modalities/{modality_aet}/query', method='POST', data=payload)
        
        if not response or 'ID' not in response:
            print(f"C-FIND Failed: {response}")
            return []
            
        query_id = response['ID']
        
        try:
            # Fetch answers
            answers = OrthancService._make_request(f'/queries/{query_id}/answers')
            results = []
            
            if answers:
                print(f"Found {len(answers)} results for query")
                for index in answers:
                    content = OrthancService._make_request(f'/queries/{query_id}/answers/{index}/content?simplify')
                    if content:
                        try:
                            # Using simplify=True makes content a simple dict
                            item = {
                                'patient_id': content.get('PatientID'),
                                'patient_name': content.get('PatientName'),
                                'patient_birth_date': content.get('PatientBirthDate'),
                                'patient_sex': content.get('PatientSex'),
                                'accession_number': content.get('AccessionNumber'),
                                'study_date': content.get('StudyDate'),
                                'study_time': content.get('StudyTime'),
                                'study_description': content.get('StudyDescription'),
                                'study_instance_uid': content.get('StudyInstanceUID'),
                                'modalities_in_study': content.get('ModalitiesInStudy'),
                                'origin_modality': modality_aet
                            }
                            results.append(item)
                        except Exception as e:
                            print(f"Error parsing query result item: {e}")
            else:
                print("No answers found for query.")

            return results
        except Exception as e:
            print(f"Exception processing query answers: {e}")
            return []
        finally:
            # Cleanup query
            OrthancService._make_request(f'/queries/{query_id}', method='DELETE')

    @staticmethod
    def retrieve_remote_study(modality_aet: str, study_instance_uid: str) -> Dict[str, Any]:
        """
        Retrieve study from remote modality (C-MOVE).
        """
        system_info = OrthancService.get_system_info()
        target_aet = system_info.get('DicomAet', 'ORTHANC') if system_info else 'ORTHANC'
        
        print(f"C-MOVE Request: Move {study_instance_uid} from {modality_aet} to {target_aet}")
        
        payload = {
            "Level": "Study",
            "Resources": [
                {"StudyInstanceUID": study_instance_uid}
            ],
            "TargetAet": target_aet,
            "Synchronous": False  # Async is better for web UI
        }
        return OrthancService._make_request(f'/modalities/{modality_aet}/move', method='POST', data=payload)
