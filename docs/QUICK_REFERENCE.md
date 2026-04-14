# DokterTeknoRIS - Quick Reference Card

## 🚀 Deployment (1 Command)

```bash
./deploy.sh
```

Tekan ENTER untuk semua prompt = gunakan default values.

---

## 🔐 Login Credentials

### Web Dashboard (http://localhost:5000)
```
Username: admin
Password: admin123
```

### Orthanc PACS (http://localhost:8042)
```
Username: orthanc
Password: orthanc
```

### Database (PostgreSQL)
```
Host: localhost:5432
Database: dokterteknoris
Username: postgres
Password: password_db_dummy (atau sesuai yang Anda input saat deploy)
```

---

## 🌐 Service URLs

| Service | URL | Credentials |
|---------|-----|-------------|
| **Web Dashboard** | http://localhost:5000 | admin / admin123 |
| **API Documentation** | http://localhost:5000/api/docs | - |
| **Orthanc PACS** | http://localhost:8042 | orthanc / orthanc |
| **Orthanc DICOM** | localhost:4242 | AET: ORTHANC |
| **DICOM Router** | http://localhost:8080 | - |
| **PostgreSQL** | localhost:5432 | postgres / password_db_dummy |

---

## 🛠️ Common Commands

### Container Management
```bash
# Lihat status
docker compose ps

# Lihat logs
docker compose logs -f app

# Restart aplikasi
docker compose restart app

# Stop semua
docker compose down

# Start semua
docker compose up -d
```

### Database Operations
```bash
# Backup database
docker exec dokterteknoris-db pg_dump -U postgres dokterteknoris > backup.sql

# Restore database
docker exec -i dokterteknoris-db psql -U postgres dokterteknoris < backup.sql

# Access database shell
docker exec -it dokterteknoris-db psql -U postgres dokterteknoris
```

### Application Commands
```bash
# Access Flask shell
docker compose exec app flask shell

# Run migrations
docker compose exec app flask db upgrade

# Create admin user
docker compose exec app flask create-admin
```

---

## 📝 First Time Setup Checklist

- [ ] Run `./deploy.sh`
- [ ] Access http://localhost:5000
- [ ] Login with admin/admin123
- [ ] **Change admin password** (Settings → User Management)
- [ ] Configure Satu Sehat credentials (if needed)
- [ ] Test Orthanc connection
- [ ] Create test patient & worklist
- [ ] Verify DICOM connectivity

---

## 🔧 Troubleshooting

### Cannot access http://localhost:5000
```bash
# Check if container is running
docker compose ps

# Check logs
docker compose logs app
```

### Database connection error
```bash
# Check .env file
cat .env | grep DATABASE_URL

# Should be: postgresql://postgres:password@db:5432/dokterteknoris
# NOT: postgresql://postgres:password@localhost:5432/dokterteknoris
```

### Forgot admin password
```bash
# Reset to default
docker compose exec app flask create-admin
```

---

## 📞 Support

- 📖 Full Documentation: `docs/`
- 🐛 Issues: GitHub Issues
- 💬 Discussions: GitHub Discussions
