"""Application configuration."""
import os
from dotenv import load_dotenv

load_dotenv()


class Config:
    """Base configuration."""
    SECRET_KEY = os.environ.get('SECRET_KEY', 'dev-secret-key')
    SQLALCHEMY_TRACK_MODIFICATIONS = False
    
    # Orthanc Configuration
    ORTHANC_URL = os.environ.get('ORTHANC_URL', 'http://localhost:8042')
    ORTHANC_USERNAME = os.environ.get('ORTHANC_USERNAME', 'orthanc')
    ORTHANC_PASSWORD = os.environ.get('ORTHANC_PASSWORD', 'orthanc')
    ORTHANC_PUBLIC_URL = os.environ.get('ORTHANC_PUBLIC_URL')
    
    # Worklist Configuration
    WORKLIST_DIR = os.environ.get('WORKLIST_DIR', './worklists')
    
    # Satu Sehat API Configuration
    SATUSEHAT_ORG_ID = os.environ.get('SATUSEHAT_ORG_ID', '100025754')
    SATUSEHAT_CLIENT_ID = os.environ.get('SATUSEHAT_CLIENT_ID', '')
    SATUSEHAT_CLIENT_SECRET = os.environ.get('SATUSEHAT_CLIENT_SECRET', '')
    SATUSEHAT_AUTH_URL = os.environ.get('SATUSEHAT_AUTH_URL', 'https://api-satusehat.kemkes.go.id/oauth2/v1/accesstoken')
    SATUSEHAT_BASE_URL = os.environ.get('SATUSEHAT_BASE_URL', 'https://api-satusehat.kemkes.go.id/fhir-r4/v1')
    
    # DICOM Router Satu Sehat Configuration
    DICOM_ROUTER_HOST = os.environ.get('DICOM_ROUTER_HOST', 'dicom-router.satusehat.kemkes.go.id')
    DICOM_ROUTER_PORT = int(os.environ.get('DICOM_ROUTER_PORT', '11112'))
    DICOM_ROUTER_AET = os.environ.get('DICOM_ROUTER_AET', 'SATUSEHAT')


class DevelopmentConfig(Config):
    """Development configuration."""
    DEBUG = True
    SQLALCHEMY_DATABASE_URI = os.environ.get(
        'DATABASE_URL', 
        'postgresql://postgres:postgres@localhost:5432/dokterteknoris'
    )


class ProductionConfig(Config):
    """Production configuration."""
    DEBUG = False
    SQLALCHEMY_DATABASE_URI = os.environ.get('DATABASE_URL')


class TestingConfig(Config):
    """Testing configuration."""
    TESTING = True
    SQLALCHEMY_DATABASE_URI = 'sqlite:///:memory:'


config = {
    'development': DevelopmentConfig,
    'production': ProductionConfig,
    'testing': TestingConfig,
    'default': DevelopmentConfig
}
