"""Authentication module for Flask API."""
from functools import wraps
from flask import request, jsonify, current_app
from flask_httpauth import HTTPBasicAuth, HTTPTokenAuth
from werkzeug.security import generate_password_hash, check_password_hash

basic_auth = HTTPBasicAuth()
token_auth = HTTPTokenAuth(scheme='Bearer')

# Default users (in production, use database)
users = {
    "admin": generate_password_hash("admin123"),
    "operator": generate_password_hash("operator123"),
}

# Simple token storage (in production, use database/Redis)
tokens = {
    "admin-token-secret-key-12345": "admin",
    "operator-token-secret-key-67890": "operator",
}


@basic_auth.verify_password
def verify_password(username, password):
    """Verify username and password."""
    if username in users and check_password_hash(users.get(username), password):
        return username
    return None


@token_auth.verify_token
def verify_token(token):
    """Verify bearer token."""
    if token in tokens:
        return tokens[token]
    return None


@basic_auth.error_handler
def basic_auth_error(status):
    """Handle authentication error."""
    return jsonify({
        'success': False,
        'message': 'Invalid credentials',
        'error': 'Authentication required'
    }), 401


@token_auth.error_handler
def token_auth_error(status):
    """Handle token authentication error."""
    return jsonify({
        'success': False,
        'message': 'Invalid or missing token',
        'error': 'Bearer token required'
    }), 401


def require_auth(f):
    """Decorator to require either basic auth or token auth."""
    @wraps(f)
    def decorated(*args, **kwargs):
        # Allow session-based auth (for dashboard usage)
        from flask_login import current_user
        if current_user.is_authenticated:
            return f(*args, **kwargs)

        # Check for Bearer token first
        auth_header = request.headers.get('Authorization', '')
        
        if auth_header.startswith('Bearer '):
            token = auth_header[7:]
            user = verify_token(token)
            if user:
                return f(*args, **kwargs)
        
        # Fall back to Basic Auth
        auth = request.authorization
        if auth:
            user = verify_password(auth.username, auth.password)
            if user:
                return f(*args, **kwargs)
        
        return jsonify({
            'success': False,
            'message': 'Authentication required',
            'error': 'Please provide valid credentials or token'
        }), 401
    
    return decorated
