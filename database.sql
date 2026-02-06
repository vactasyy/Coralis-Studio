-- 1. Membuat Database
CREATE DATABASE IF NOT EXISTS coralis_db;
USE coralis_db;

-- 2. Membuat Tabel Users
-- Kolom password dibuat 255 karena hasil enkripsi bcrypt itu panjang
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    email VARCHAR(255) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);