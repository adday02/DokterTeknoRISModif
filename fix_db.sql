-- Script SQL untuk memperbaiki database di komputer lain
-- Simpan file ini sebagai fix_db.sql lalu jalankan.

-- 1. Tambahkan kolom menu_permissions ke tabel users
ALTER TABLE users ADD COLUMN IF NOT EXISTS menu_permissions JSON;

-- 2. Update versi migrasi agar sinkron (Opsional, agar flask db upgrade tidak bingung nantinya)
-- Ubah version_num ke ID revisi terbaru kita
UPDATE alembic_version SET version_num = '683049a2548f';
