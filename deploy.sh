#!/bin/bash
# Script Auto-Deployment DokterTeknoRIS
# Gunakan script ini untuk update aplikasi di server production

set -e  # Exit immediately if command exits with non-zero status

echo "========================================================"
echo "   AUTODEPLOY DOKTERTEKNORIS"
echo "========================================================"
date

# 0. Check Docker Compose Version
echo "[0/4] Checking Docker Compose..."
# Prioritize Docker Compose V2 (Plugin)
if docker compose version &> /dev/null; then
    COMPOSE="docker compose"
# Fallback to legacy docker-compose ONLY if it works (check version)
elif docker-compose version &> /dev/null; then
    COMPOSE="docker-compose"
else
    echo "ERROR: Docker Compose tidak ditemukan atau corrupted!"
    echo "Tips: Jika menggunakan Python 3.12+, 'docker-compose' lama mungkin error."
    echo "Solusi: Install 'docker-compose-plugin' (V2) atau perbaiki instalasi python."
    exit 1
fi
echo "Using: $COMPOSE"

# 2. Setup Environment Configuration
echo "[2/6] Checking environment configuration..."
if [ ! -f .env ]; then
    echo "File .env tidak ditemukan. Membuat konfigurasi baru..."
    echo ""
    echo "=========================================================="
    echo "   KONFIGURASI ENVIRONMENT"
    echo "=========================================================="
    echo ""
    
    # Copy from example as base
    cp .env.example .env
    
    # Prompt for credentials
    echo "Silakan masukkan kredensial yang diperlukan:"
    echo "(Tekan ENTER untuk menggunakan nilai default yang ditampilkan)"
    echo ""
    
    # Database Password
    read -p "Database Password [password_db_dummy]: " DB_PASSWORD
    DB_PASSWORD=${DB_PASSWORD:-password_db_dummy}
    
    # Database Name
    read -p "Database Name [dokterteknoris]: " DB_NAME
    DB_NAME=${DB_NAME:-dokterteknoris}
    
    # Secret Key
    echo ""
    echo "Generating random SECRET_KEY..."
    SECRET_KEY=$(openssl rand -hex 32 2>/dev/null || echo "change-this-secret-key-$(date +%s)")
    
    # Orthanc Credentials
    echo ""
    read -p "Orthanc Username [orthanc]: " ORTHANC_USER
    ORTHANC_USER=${ORTHANC_USER:-orthanc}
    
    read -p "Orthanc Password [orthanc]: " ORTHANC_PASS
    ORTHANC_PASS=${ORTHANC_PASS:-orthanc}
    
    # Satu Sehat Configuration
    echo ""
    echo "Konfigurasi Satu Sehat (opsional - tekan ENTER untuk skip):"
    read -p "Organization ID [100025754]: " SATUSEHAT_ORG
    SATUSEHAT_ORG=${SATUSEHAT_ORG:-100025754}
    
    read -p "Client ID [kosongkan jika tidak ada]: " SATUSEHAT_CLIENT
    SATUSEHAT_CLIENT=${SATUSEHAT_CLIENT:-FFbVc15s4acQNhMyJmeiG8Al1mi0OOyDLNPM91HrnKqsMHc3}
    
    read -p "Client Secret [kosongkan jika tidak ada]: " SATUSEHAT_SECRET
    SATUSEHAT_SECRET=${SATUSEHAT_SECRET:-SsJDs7vm0p9abpWYN1i5GelB0RuSPiht0KShhU94SJ73TiNEKUnxoQLadNLKzByU}
    
    # Write to .env file
    cat > .env << EOF
# Flask Configuration
FLASK_APP=run.py
FLASK_ENV=production
FLASK_DEBUG=0
SECRET_KEY=${SECRET_KEY}

# Database Configuration (for Docker deployment)
DATABASE_URL=postgresql://postgres:${DB_PASSWORD}@db:5432/${DB_NAME}
POSTGRES_PASSWORD=${DB_PASSWORD}
POSTGRES_DB=${DB_NAME}

# Orthanc Configuration
ORTHANC_URL=http://dokterteknoris-orthanc:8042
ORTHANC_USERNAME=${ORTHANC_USER}
ORTHANC_PASSWORD=${ORTHANC_PASS}

# Worklist Directory (for Orthanc)
WORKLIST_DIR=/worklists

# Satu Sehat API Configuration
SATUSEHAT_ORG_ID=${SATUSEHAT_ORG}
SATUSEHAT_CLIENT_ID=${SATUSEHAT_CLIENT}
SATUSEHAT_CLIENT_SECRET=${SATUSEHAT_SECRET}
SATUSEHAT_AUTH_URL=https://api-satusehat.kemkes.go.id/oauth2/v1/accesstoken
SATUSEHAT_BASE_URL=https://api-satusehat.kemkes.go.id/fhir-r4/v1

# DICOM Router Satu Sehat Configuration (Production)
DICOM_ROUTER_HOST=dicom-router.satusehat.kemkes.go.id
DICOM_ROUTER_PORT=11112
DICOM_ROUTER_AET=DCMROUTER
EOF
    
    echo ""
    echo "✓ File .env berhasil dibuat!"
    echo ""
    echo "CATATAN PENTING:"
    echo "- Database Password: ${DB_PASSWORD}"
    echo "- Orthanc Username: ${ORTHANC_USER}"
    echo "- Orthanc Password: ${ORTHANC_PASS}"
    echo "- Admin Login (Web): admin / admin123"
    echo ""
    echo "Simpan kredensial ini di tempat yang aman!"
    echo ""
    read -p "Tekan ENTER untuk melanjutkan deployment..."
else
    echo "✓ File .env sudah ada."
fi

# 3. Enable Docker Auto-Start on Boot
echo "[3/5] Ensuring Docker service starts on boot..."
if command -v systemctl &> /dev/null; then
    sudo systemctl enable docker
    echo "Docker service enabled for auto-start on boot."
else
    echo "systemctl not found. Skipping Docker auto-start configuration."
fi

# 4. Restart Docker Containers
# 4. Restart Docker Containers
echo "[4/5] Rebuilding and restarting containers..."
$COMPOSE down


# Force remove containers to prevent name conflicts
echo "DEBUG: Attempting to force remove containers..."
docker rm -f dokterteknoris-app dokterteknoris-db dokterteknoris-orthanc dicom-router
echo "DEBUG: Removal command finished (exit code: $?)"

$COMPOSE up -d --build

# Verify restart policy
echo "Verifying container restart policies..."
docker inspect dokterteknoris-app dokterteknoris-db dokterteknoris-orthanc --format='{{.Name}}: {{.HostConfig.RestartPolicy.Name}}' 2>/dev/null || echo "Note: Restart policy will be applied after containers are created."

# 5. Optional: Database Init (Check if DB is empty)
# Use a flag file to check if already initialized
if [ ! -f .db_initialized ]; then
    echo "[5/6] Detected fresh install. Initializing database..."
    sleep 10 # Wait for DB to be ready
    
    echo "Creating database tables..."
    $COMPOSE exec -T app flask db upgrade || $COMPOSE exec -T app flask init-db
    
    echo "Creating admin user..."
    $COMPOSE exec -T app flask create-admin
    
    echo "Seeding sample data..."
    $COMPOSE exec -T app flask seed-db
    
    touch .db_initialized
    echo ""
    echo "=========================================================="
    echo "   DATABASE INITIALIZED SUCCESSFULLY"
    echo "=========================================================="
    echo ""
    echo "✓ Database tables created"
    echo "✓ Admin user created"
    echo "✓ Sample data seeded"
    echo ""
    echo "LOGIN CREDENTIALS:"
    echo "  Web Dashboard: http://localhost:5001"
    echo "  Username: admin"
    echo "  Password: admin123"
    echo ""
    echo "=========================================================="
    echo ""

else
    echo "[5/6] Database already initialized. Updating..."
    # Wait for database to be ready
    echo "Waiting for database to be ready..."
    sleep 15
    
    # Verify database connection
    echo "Verifying database connection..."
    if ! $COMPOSE exec -T app python -c "from app import create_app, db; app = create_app('production'); app.app_context().push(); db.engine.connect()" 2>/dev/null; then
        echo "ERROR: Cannot connect to database!"
        echo "Please check your .env file and ensure DATABASE_URL uses 'db' as hostname, not 'localhost'"
        echo "Example: DATABASE_URL=postgresql://postgres:password@db:5432/dokterteknoris"
        exit 1
    fi
    echo "Database connection successful."
    
    # Run migrations to ensure schema is up to date
    $COMPOSE exec -T app flask db upgrade

    # Ensure admin user exists
    $COMPOSE exec -T app python -c "
from app import create_app, db
from app.models import User
app = create_app('production')
with app.app_context():
    admin = User.query.filter_by(username='admin').first()
    if not admin:
        admin = User(username='admin', email='admin@dokterteknoris.local', full_name='Administrator', role='admin')
        admin.set_password('admin123')
        db.session.add(admin)
        db.session.commit()
        print('Admin user created: admin / admin123')
    else:
        print('Admin user already exists.')
"
fi


# 6. Cleanup
echo "[6/6] Cleaning up system..."
docker image prune -f

echo "========================================================"
echo "   DEPLOYMENT SUCCESSFUL"
echo "   Access: http://localhost:5001"
echo "========================================================"
