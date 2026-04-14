#!/bin/bash
# Script Install Docker & Docker Compose untuk DokterTeknoRIS
# Mendukung Ubuntu/Debian dan CentOS/RHEL/Fedora

set -e

echo "========================================================"
echo "   INSTALL DOCKER & DOCKER COMPOSE"
echo "========================================================"
date

# Cek apakah sudah jalan sebagai root
if [ "$EUID" -ne 0 ]; then
    echo "Script ini membutuhkan akses root."
    echo "Jalankan dengan: sudo bash install-docker.sh"
    exit 1
fi

# Deteksi OS
if [ -f /etc/os-release ]; then
    . /etc/os-release
    OS=$ID
    VERSION=$VERSION_ID
else
    echo "ERROR: Tidak dapat mendeteksi OS."
    exit 1
fi

echo "Detected OS: $OS $VERSION"

# ============================================================
# Fungsi Install untuk Ubuntu/Debian
# ============================================================
install_debian() {
    echo "[1/4] Menghapus package Docker lama (jika ada)..."
    apt-get remove -y docker docker-engine docker.io containerd runc 2>/dev/null || true

    echo "[2/4] Menginstall dependensi..."
    apt-get update
    apt-get install -y ca-certificates curl gnupg

    echo "[3/4] Menambahkan Docker GPG key dan repository..."
    install -m 0755 -d /etc/apt/keyrings

    # Linux Mint dan turunan Ubuntu lain harus pakai repo Ubuntu
    if [ -f /etc/upstream-release/lsb-release ]; then
        # Linux Mint menyimpan info upstream Ubuntu di sini
        DOCKER_OS="ubuntu"
        DOCKER_CODENAME=$(. /etc/upstream-release/lsb-release && echo "$DISTRIB_CODENAME")
    elif [ "$OS" = "ubuntu" ] || [ "$OS" = "debian" ]; then
        DOCKER_OS="$OS"
        DOCKER_CODENAME="$VERSION_CODENAME"
    else
        # Pop!_OS dan turunan lain: fallback ke Ubuntu
        DOCKER_OS="ubuntu"
        DOCKER_CODENAME="$UBUNTU_CODENAME"
        # Jika UBUNTU_CODENAME kosong, coba VERSION_CODENAME
        [ -z "$DOCKER_CODENAME" ] && DOCKER_CODENAME="$VERSION_CODENAME"
    fi

    echo "Menggunakan Docker repo: $DOCKER_OS ($DOCKER_CODENAME)"

    curl -fsSL "https://download.docker.com/linux/$DOCKER_OS/gpg" -o /etc/apt/keyrings/docker.asc
    chmod a+r /etc/apt/keyrings/docker.asc

    echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/$DOCKER_OS $DOCKER_CODENAME stable" \
        > /etc/apt/sources.list.d/docker.list

    echo "[4/4] Menginstall Docker Engine & Compose Plugin..."
    apt-get update
    apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
}

# ============================================================
# Fungsi Install untuk CentOS/RHEL/Fedora
# ============================================================
install_rhel() {
    echo "[1/4] Menghapus package Docker lama (jika ada)..."
    yum remove -y docker docker-client docker-client-latest docker-common \
        docker-latest docker-latest-logrotate docker-logrotate docker-engine 2>/dev/null || true

    echo "[2/4] Menginstall dependensi..."
    yum install -y yum-utils

    echo "[3/4] Menambahkan Docker repository..."
    yum-config-manager --add-repo https://download.docker.com/linux/centos/docker-ce.repo

    echo "[4/4] Menginstall Docker Engine & Compose Plugin..."
    yum install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
}

# ============================================================
# Jalankan instalasi sesuai OS
# ============================================================
case "$OS" in
    ubuntu|debian|linuxmint|pop)
        install_debian
        ;;
    centos|rhel|fedora|rocky|almalinux)
        install_rhel
        ;;
    *)
        echo "ERROR: OS '$OS' belum didukung oleh script ini."
        echo "Silakan install Docker secara manual: https://docs.docker.com/engine/install/"
        exit 1
        ;;
esac

# ============================================================
# Post-Install
# ============================================================
echo ""
echo "[Post-Install] Mengaktifkan dan menjalankan Docker..."
systemctl enable docker
systemctl start docker

# Tambahkan user saat ini ke group docker (agar tidak perlu sudo)
ACTUAL_USER="${SUDO_USER:-$USER}"
if [ "$ACTUAL_USER" != "root" ]; then
    echo "Menambahkan user '$ACTUAL_USER' ke group docker..."
    usermod -aG docker "$ACTUAL_USER"
    echo "CATATAN: Logout dan login kembali agar perubahan group berlaku."
    echo "Atau jalankan: newgrp docker"
fi

# ============================================================
# Verifikasi
# ============================================================
echo ""
echo "========================================================"
echo "   VERIFIKASI INSTALASI"
echo "========================================================"
echo -n "Docker Engine : " && docker --version
echo -n "Docker Compose: " && docker compose version
echo ""
echo "Menjalankan test container..."
docker run --rm hello-world 2>/dev/null && echo "Docker berfungsi dengan baik!" || echo "WARNING: Test container gagal."

echo ""
echo "========================================================"
echo "   INSTALASI DOCKER SELESAI"
echo "========================================================"
echo ""
echo "Selanjutnya jalankan: bash deploy.sh"
echo "========================================================"
