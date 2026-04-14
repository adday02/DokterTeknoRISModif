#!/bin/bash
# Script untuk membuat admin user secara manual

echo "Creating admin user..."

# Coba dengan docker compose (V2)
if docker compose version &> /dev/null; then
    docker compose exec app flask create-admin
# Fallback ke docker-compose (V1)
elif docker-compose version &> /dev/null; then
    docker-compose exec app flask create-admin
else
    echo "ERROR: Docker Compose tidak ditemukan!"
    exit 1
fi

echo ""
echo "Verifying admin user..."
docker compose exec db psql -U postgres dokterteknoris -c "SELECT username, email, role FROM users WHERE username='admin';" 2>/dev/null || \
docker-compose exec db psql -U postgres dokterteknoris -c "SELECT username, email, role FROM users WHERE username='admin';"

echo ""
echo "Login credentials:"
echo "  Username: admin"
echo "  Password: admin123"
