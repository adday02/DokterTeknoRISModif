"""Flask application factory."""
from flask import Flask, request, render_template
import os
from flask_sqlalchemy import SQLAlchemy
from flask_migrate import Migrate
from flask_cors import CORS
from flask_login import LoginManager
from flask_wtf.csrf import CSRFProtect, CSRFError
from flask_limiter import Limiter
from flask_limiter.util import get_remote_address
from flasgger import Swagger
from werkzeug.middleware.proxy_fix import ProxyFix

from config import config

db = SQLAlchemy()
migrate = Migrate()
login_manager = LoginManager()
csrf = CSRFProtect()
limiter = Limiter(
    key_func=get_remote_address,
    default_limits=["10000 per day", "1000 per hour"],
    storage_uri="memory://"
)

login_manager.login_view = 'dashboard.login'
login_manager.login_message = 'Silakan login untuk mengakses halaman ini.'
login_manager.login_message_category = 'warning'
login_manager.session_protection = 'strong'


def create_app(config_name='default'):
    """Create and configure the Flask application."""
    app = Flask(__name__, 
                template_folder='templates',
                static_folder='static')
    
    # Load configuration
    app.config.from_object(config[config_name])
    
    # Proxy configuration
    app.wsgi_app = ProxyFix(app.wsgi_app, x_for=1, x_proto=1, x_host=1, x_port=1, x_prefix=1)
    
    # Security settings
    # Default to False unless explicitly set to True in .env
    # This avoids "CSRF session token is missing" when accessed via HTTP
    app.config['SESSION_COOKIE_SECURE'] = os.environ.get('SESSION_COOKIE_SECURE', 'false').lower() == 'true'
    app.config['SESSION_COOKIE_HTTPONLY'] = True
    # If not secure, some browsers might need SameSite=Lax or None
    # For IP addresses over HTTP, 'Lax' is usually safe, but let's make it configurable
    app.config['SESSION_COOKIE_SAMESITE'] = os.environ.get('SESSION_COOKIE_SAMESITE', 'Lax')
    app.config['PERMANENT_SESSION_LIFETIME'] = 3600  # 1 hour
    app.config['WTF_CSRF_TIME_LIMIT'] = 3600
    
    # Initialize extensions
    db.init_app(app)
    migrate.init_app(app, db)
    login_manager.init_app(app)
    csrf.init_app(app)
    limiter.init_app(app)
    CORS(app, resources={r"/api/*": {"origins": "*"}})
    
    # Exempt API from CSRF (uses its own auth)
    from app.api import api_bp
    csrf.exempt(api_bp)
    
    # User loader for Flask-Login
    @login_manager.user_loader
    def load_user(user_id):
        from app.models import User
        return User.query.get(int(user_id))
    
    # Security headers
    @app.after_request
    def add_security_headers(response):
        response.headers['X-Content-Type-Options'] = 'nosniff'
        response.headers['X-Frame-Options'] = 'SAMEORIGIN'
        response.headers['X-XSS-Protection'] = '1; mode=block'
        response.headers['Referrer-Policy'] = 'strict-origin-when-cross-origin'
        return response
        
    @app.before_request
    def log_request_info():
        if request.path == '/login' and request.method == 'POST':
            app.logger.error(f"DIAGNOSTIC - Path: {request.path}")
            app.logger.error(f"DIAGNOSTIC - Method: {request.method}")
            app.logger.error(f"DIAGNOSTIC - Headers: {dict(request.headers)}")
            app.logger.error(f"DIAGNOSTIC - Cookies: {dict(request.cookies)}")
            from flask import session
            app.logger.error(f"DIAGNOSTIC - Session: {dict(session)}")

    @app.errorhandler(CSRFError)
    def handle_csrf_error(e):
        app.logger.error(f"DIAGNOSTIC - CSRF ERROR: {e.description}")
        return render_template('login.html', csrf_error=e.description), 400
    
    # Swagger configuration
    swagger_config = {
        "headers": [],
        "specs": [
            {
                "endpoint": 'apispec',
                "route": '/apispec.json',
                "rule_filter": lambda rule: True,
                "model_filter": lambda tag: True,
            }
        ],
        "static_url_path": "/flasgger_static",
        "swagger_ui": True,
        "specs_route": "/api/docs"
    }
    swagger_template = {
        "info": {
            "title": "DokterTeknoRIS API",
            "description": "REST API for Orthanc Worklist Management",
            "version": "1.0.0"
        },
        "securityDefinitions": {
            "BasicAuth": {
                "type": "basic"
            },
            "BearerAuth": {
                "type": "apiKey",
                "name": "Authorization",
                "in": "header"
            }
        }
    }
    Swagger(app, config=swagger_config, template=swagger_template)
    
    # Register blueprints
    from app.dashboard import dashboard_bp
    
    app.register_blueprint(api_bp, url_prefix='/api/v1')
    app.register_blueprint(dashboard_bp)
    
    # Apply rate limits to login
    @limiter.limit("5 per minute")
    def login_rate_limit():
        pass
    
    # Shell context
    @app.shell_context_processor
    def make_shell_context():
        from app.models import Worklist, Patient, Study, User, Modality, RadiologyReport, OrthancStudy, StudyWorklistLink
        return {
            'db': db,
            'Worklist': Worklist,
            'Patient': Patient,
            'Study': Study,
            'User': User,
            'Modality': Modality,
            'RadiologyReport': RadiologyReport,
            'OrthancStudy': OrthancStudy,
            'StudyWorklistLink': StudyWorklistLink
        }
    
    @app.route('/debug-version')
    def debug_version():
        return f"Version: 2026-02-09-0450 | Session: {dict(session)}"

    return app
