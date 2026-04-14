# DokterTeknoRIS - Deployment Quick Guide

## Prerequisites

1. Docker and Docker Compose installed
2. Git installed
3. Sufficient disk space (minimum 10GB recommended)

## Deployment Steps

### 1. Clone Repository

```bash
git clone <repository-url>
cd DokterTeknoRIS
```

### 2. Configure Environment

The deployment script will automatically create a `.env` file if it doesn't exist. You'll be prompted to enter:

- **Database Password** (default: `password_db_dummy`)
- **Database Name** (default: `dokterteknoris`)
- **Orthanc Username** (default: `orthanc`)
- **Orthanc Password** (default: `orthanc`)
- **Satu Sehat Credentials** (optional)

Just press ENTER to use the default values shown in brackets.

**Manual Configuration (Optional):**

If you prefer to configure manually before deployment:

```bash
# Copy environment template
cp .env.example .env

# Edit .env file
nano .env
```

### 3. Deploy Application

```bash
# Make deploy script executable
chmod +x deploy.sh

# Run deployment
./deploy.sh
```

The script will:
- Check Docker Compose version
- Pull latest code (if using git)
- Validate environment configuration
- Build and start all containers
- Initialize/update database
- Clean up unused images

### 4. Access Application

Once deployment completes, access the application at:
- **Web Interface**: http://localhost:5000
- **Orthanc PACS**: http://localhost:8042
- **DICOM Router**: http://localhost:8080

Default credentials:
- Username: `admin`
- Password: `admin123`

## Common Issues & Solutions

### Database Connection Error

**Error Message:**
```
psycopg2.OperationalError: connection to server at "localhost" failed
```

**Solution:**

This error occurs when `DATABASE_URL` in `.env` uses `localhost` instead of `db`. 

**Fix:**
1. Edit your `.env` file:
   ```bash
   nano .env
   ```

2. Change the `DATABASE_URL` line to:
   ```
   DATABASE_URL=postgresql://postgres:password_db_dummy@db:5432/dokterteknoris
   ```
   
   The key change: `@localhost` → `@db`

3. Restart containers:
   ```bash
   docker compose down
   docker compose up -d
   ```

> [!NOTE]
> As of the latest update, `docker-compose.yml` now includes a DATABASE_URL override that automatically uses the correct hostname, so this issue should not occur even if `.env` has the wrong value.

### Docker Compose Not Found

**Error Message:**
```
docker-compose: command not found
```

**Solution:**

Try using Docker Compose V2 (plugin version):
```bash
docker compose version
```

If that works, the deploy script will automatically detect and use it.

### Port Already in Use

**Error Message:**
```
Bind for 0.0.0.0:5000 failed: port is already allocated
```

**Solution:**

Stop the conflicting service or change the port in `docker-compose.yml`:
```yaml
ports:
  - "5001:5000"  # Change 5000 to 5001 or another available port
```

## Updating the Application

To update to the latest version:

```bash
./deploy.sh
```

The script handles:
- Pulling latest code
- Rebuilding containers
- Running database migrations
- Restarting services

## Manual Database Operations

### Create Database Backup

```bash
docker exec dokterteknoris-db pg_dump -U postgres dokterteknoris > backup_$(date +%Y%m%d_%H%M%S).sql
```

### Restore Database Backup

```bash
docker exec -i dokterteknoris-db psql -U postgres dokterteknoris < backup_file.sql
```

### Reset Database (Fresh Install)

```bash
# Stop containers
docker compose down -v

# Remove initialization flag
rm .db_initialized

# Restart
./deploy.sh
```

## Container Management

### View Logs

```bash
# All containers
docker compose logs -f

# Specific container
docker compose logs -f app
docker compose logs -f db
docker compose logs -f orthanc
```

### Restart Containers

```bash
# All containers
docker compose restart

# Specific container
docker compose restart app
```

### Stop Application

```bash
docker compose down
```

### Stop and Remove All Data

```bash
docker compose down -v
```

## Verification Checklist

After deployment, verify:

- [ ] Web interface accessible at http://localhost:5000
- [ ] Can login with admin credentials
- [ ] Orthanc accessible at http://localhost:8042
- [ ] Database connection successful (check app logs)
- [ ] All containers running: `docker compose ps`

## Support

For issues not covered here, check:
1. Container logs: `docker compose logs`
2. Database connectivity: `docker compose exec app flask shell`
3. Orthanc status: http://localhost:8042/app/explorer.html
