-- Perbaikan Database Lengkap (Robust)

-- 1. Tambahkan kolom menu_permissions (Inti masalah error aplikasi)
ALTER TABLE users ADD COLUMN IF NOT EXISTS menu_permissions JSON;

-- 2. Buat tabel tracking migrasi jika belum ada (Mengatasi error 'relation does not exist')
CREATE TABLE IF NOT EXISTS alembic_version (
    version_num VARCHAR(32) NOT NULL,
    CONSTRAINT alembic_version_pkc PRIMARY KEY (version_num)
);

-- 3. Kunci versi database ke revisi terbaru
DELETE FROM alembic_version;
INSERT INTO alembic_version (version_num) VALUES ('683049a2548f');
