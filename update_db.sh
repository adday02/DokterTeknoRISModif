#!/bin/bash
# Script Khusus Update Database DokterTeknoRIS
# Gunakan ini jika deploy.sh sudah jalan tapi database belum terupdate atau error.

set -e

echo "========================================================"
echo "   DATABASE UPDATE DOKTERTEKNORIS"
echo "========================================================"

# 1. Detect Docker Compose
if docker compose version &> /dev/null; then
    COMPOSE="docker compose"
elif docker-compose version &> /dev/null; then
    COMPOSE="docker-compose"
else
    echo "ERROR: Docker Compose tidak ditemukan!"
    exit 1
fi

echo "Using: $COMPOSE"

# 2. Try Standard Migration (Flask-Migrate)
echo "[1/2] Menjalankan Standard Migration..."
if $COMPOSE exec -T app flask db upgrade; then
    echo "✅ Database berhasil diupdate via Flask Migrate."
    exit 0
else
    echo "⚠️ Standard migration gagal/bermasalah."
    echo "   Mencoba perbaikan manual (Emergency Fix)..."
fi

# 3. Emergency Fix (Manual SQL) jika standard gagal
# Ini menangani kasus:
# - Tabel alembic_version hilang
# - Kolom menu_permissions belum ada
echo "[2/2] Menjalankan Emergency Fix (Manual SQL)..."

# Jalankan command SQL langsung ke container DB
docker exec -i dokterteknoris-db psql -U postgres -d dokterteknoris -c "
    -- 1. Pastikan kolom menu_permissions ada
    ALTER TABLE users ADD COLUMN IF NOT EXISTS menu_permissions JSON;

    -- 2. Buat tabel versioning jika hilang
    CREATE TABLE IF NOT EXISTS alembic_version (
        version_num VARCHAR(32) NOT NULL,
        CONSTRAINT alembic_version_pkc PRIMARY KEY (version_num)
    );

    -- 3. Reset versi ke yang terbaru (sesuai kode saat ini)
    DELETE FROM alembic_version;
    INSERT INTO alembic_version (version_num) VALUES ('683049a2548f');
"

echo "✅ Database berhasil diperbaiki secara manual."
echo "   Kolom 'menu_permissions' telah ditambahkan."
echo "   Versi database diset ke: 683049a2548f"
