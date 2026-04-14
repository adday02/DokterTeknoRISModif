#!/bin/bash

# Script Instalasi DokterTeknoRIS (Production)
# Jalankan script ini dari dalam folder 'deployment'

set -e

echo "========================================================"
echo "   INSTALASI DOKTERTEKNORIS (PRODUCTION)"
echo "========================================================"

# 1. Cek Posisi Script
if [ ! -f "docker-compose.prod.yml" ]; then
    echo "ERROR: Harap jalankan script ini dari dalam folder 'deployment'."
    echo "Contoh: cd deployment && ./install.sh"
    exit 1
fi

# 2. Cek Docker
echo "[1/4] Memeriksa instalasi Docker..."
if ! command -v docker &> /dev/null; then
    echo "ERROR: Docker belum terinstall. Mohon install Docker terlebih dahulu."
    exit 1
fi

# 3. Setup Environment Variables
echo "[2/4] Menyiapkan konfigurasi environment..."
if [ ! -f .env ]; then
    echo "Menyalin konfigurasi default dari .env.prod ke .env..."
    cp .env.prod .env
    echo "PENTING: Silakan edit file 'deployment/.env' untuk mengubah password dan konfigurasi rahasia."
else
    echo "File .env sudah ada. Menggunakan konfigurasi yang sudah ada."
fi

# 4. Buat Direktori Kerja (jika belum ada)
echo "[3/4] Menyiapkan direktori penyimpanan..."
mkdir -p ../worklists
mkdir -p ../postgres-data
mkdir -p ../orthanc-db

# 5. Jalankan Container
echo "[4/4] Menjalankan aplikasi..."
docker compose -f docker-compose.prod.yml up -d --build

echo "========================================================"
echo "   INSTALASI SELESAI"
echo "========================================================"
echo "Aplikasi berjalan di:"
echo "API/Dashboard: http://localhost:5000"
echo "Orthanc PACS:  http://localhost:8042"
echo ""
echo "Untuk melihat log: docker compose -f docker-compose.prod.yml logs -f"
echo "Untuk mematikan:   docker compose -f docker-compose.prod.yml down"
