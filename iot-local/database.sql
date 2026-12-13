CREATE DATABASE IF NOT EXISTS iot_kampus
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;
USE iot_kampus;

CREATE TABLE IF NOT EXISTS pengukuran (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  perangkat VARCHAR(30) NOT NULL,
  suhu DECIMAL(5,2) NOT NULL,
  kelembapan DECIMAL(5,2) NOT NULL,
  waktu DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO pengukuran (perangkat, suhu, kelembapan, waktu) VALUES
  ('LAB-01', 27.5, 65.0, '2026-11-09 08:00:00'),
  ('LAB-01', 28.0, 64.5, '2026-11-09 08:00:10'),
  ('LAB-02', 29.2, 61.0, '2026-11-09 08:00:20');

-- Tabel​‌​​​‌‌​​‌‌​​​​‌​‌‌‌​​‌​​‌‌‌​‌​‌​‌‌‌​​​‌​​‌​​​​​​‌​​​​​‌​‌‌‌‌​‌​​‌‌​‌​​‌​‌‌‌‌​‌​​‌‌​​​​‌​‌‌​‌‌‌​​​‌​​​​​​‌​‌​​‌​​‌‌​‌​​‌​‌‌‌‌​​‌​‌‌​​​​‌​‌‌​‌‌‌​​‌‌‌​​‌‌​‌‌​​​​‌​​‌​​​​​​​‌‌​‌​‌​​‌‌​​​​​​‌‌​‌​​​​‌‌‌​​‌​​‌‌​​‌​​​‌‌​‌​‌​​‌‌​​​‌​​‌‌​​​​​​‌‌​‌​​​​‌‌​​‌‌ perintah LED: satu baris per perangkat, nyala = 0 (mati) atau 1 (menyala).
CREATE TABLE IF NOT EXISTS kontrol_led (
  perangkat VARCHAR(30) PRIMARY KEY,
  nyala TINYINT(1) NOT NULL DEFAULT 0
);

INSERT IGNORE INTO kontrol_led (perangkat, nyala)
VALUES ('LAB-01', 0), ('LAB-02', 0);
