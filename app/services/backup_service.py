
import os
import subprocess
import glob
from datetime import datetime
from flask import current_app
from urllib.parse import urlparse

class BackupService:
    """Service to handle database backups."""
    
    @staticmethod
    def get_backup_dir():
        """Get or create the backup directory."""
        # Use a 'backups' folder in the application root, or configured path
        base_dir = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
        backup_dir = os.path.join(base_dir, 'backups')
        
        if not os.path.exists(backup_dir):
            os.makedirs(backup_dir)
            
        return backup_dir

    @staticmethod
    def create_backup():
        """
        Create a PostgreSQL database backup using pg_dump.
        Returns:
            dict: {success, message, filename}
        """
        try:
            db_url = current_app.config.get('SQLALCHEMY_DATABASE_URI')
            if not db_url or 'postgresql' not in db_url:
                return {'success': False, 'message': 'Invalid database configuration. Only PostgreSQL is supported.'}

            # Parse Database Connection Details
            # Expected format: postgresql://user:password@host:port/dbname
            parsed = urlparse(db_url)
            username = parsed.username
            password = parsed.password
            hostname = parsed.hostname
            port = parsed.port or 5432
            database = parsed.path.lstrip('/')
            
            # Generate Filename
            timestamp = datetime.now().strftime('%Y-%m-%d_%H%M%S')
            filename = f"backup_dokterteknoris_{timestamp}.sql"
            backup_dir = BackupService.get_backup_dir()
            filepath = os.path.join(backup_dir, filename)
            
            # Setup Environment for Password
            env = os.environ.copy()
            if password:
                env['PGPASSWORD'] = password
            
            # Construct Command
            # Using --no-owner --no-acl usually makes restores easier across environments
            # Construct Command for Docker
            # Since Postgres is running in a container named 'dokterteknoris-db'
            # We run pg_dump inside that container and capture the output
            
            # NOTE: We assume the app container has access to the docker socket or 
            # simply that we are running 'pg_dump' by executing it within the DB container 
            # if we are on the host. 
            
            # However, since the user says "di docker kan postgres nya", 
            # and if THIS app is also in docker, it might not have 'docker' CLI installed.
            # BUT, if this app IS NOT in docker (running local python), it can call 'docker exec'.
            
            # Adjust strategy: try 'pg_dump' first (fail), then try 'docker exec'.
            
            # Strategy: 'docker exec -i dokterteknoris-db pg_dump -U ...'
            
            cmd = [
                'docker', 'exec', '-i', 'dokterteknoris-db',
                'pg_dump',
                '-U', username,
                database,
                '--no-owner',
                '--no-acl'
            ]
            
            # Remove -h hostname and port from docker exec command as it runs LOCALLY inside the db container
            # The hostname inside the container is localhost (or socket)
            
            # For writing to file, we capture output and write in Python
            # This avoids issues with file paths inside/outside container
            with open(filepath, 'w') as f:
                process = subprocess.run(
                    cmd,
                    stdout=f, # Write directly to file
                    stderr=subprocess.PIPE,
                    text=True
                )
            
            # Execute
            process = subprocess.run(
                cmd,
                env=env,
                capture_output=True,
                text=True
            )
            
            if process.returncode != 0:
                return {
                    'success': False, 
                    'message': f"Backup Failed: {process.stderr}"
                }
                
            file_stats = os.stat(filepath)
            size_mb = round(file_stats.st_size / (1024 * 1024), 2)
            
            return {
                'success': True,
                'message': 'Backup created successfully',
                'filename': filename,
                'size_mb': size_mb,
                'path': filepath
            }
            
        except Exception as e:
            return {'success': False, 'message': str(e)}

    @staticmethod
    def get_backups():
        """
        List all available backups.
        Returns:
            list: List of dicts {filename, date, size_mb}
        """
        backup_dir = BackupService.get_backup_dir()
        files = glob.glob(os.path.join(backup_dir, "*.sql"))
        
        backups = []
        for p in files:
            try:
                stats = os.stat(p)
                timestamp = datetime.fromtimestamp(stats.st_mtime)
                size_mb = round(stats.st_size / (1024 * 1024), 2)
                backups.append({
                    'filename': os.path.basename(p),
                    'date': timestamp.strftime('%Y-%m-%d %H:%M:%S'),
                    'size_mb': size_mb,
                    'timestamp': stats.st_mtime # for sorting
                })
            except Exception:
                pass
                
        # Sort by newest first
        backups.sort(key=lambda x: x['timestamp'], reverse=True)
        return backups

    @staticmethod
    def delete_backup(filename):
        """Delete a backup file."""
        backup_dir = BackupService.get_backup_dir()
        # Security: Prevent directory traversal
        if '..' in filename or '/' in filename or '\\' in filename:
             return {'success': False, 'message': 'Invalid filename'}
             
        filepath = os.path.join(backup_dir, filename)
        if os.path.exists(filepath):
            try:
                os.remove(filepath)
                return {'success': True, 'message': 'Backup deleted'}
            except Exception as e:
                return {'success': False, 'message': str(e)}
        return {'success': False, 'message': 'File not found'}

    @staticmethod
    def get_backup_path(filename):
        """Get full path for a backup file (for download)."""
        backup_dir = BackupService.get_backup_dir()
        # Security check
        if '..' in filename or '/' in filename or '\\' in filename:
             return None
             
        filepath = os.path.join(backup_dir, filename)
        if os.path.exists(filepath):
            return filepath
        return None
