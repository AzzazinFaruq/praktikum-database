# Praktikum Database — Monitoring Suhu Ruang Lab

Aplikasi web sederhana (PHP + MariaDB/MySQL) untuk menyimpan dan menampilkan data suhu/kelembapan
dari perangkat IoT, serta mengirim perintah LED ke perangkat.

## Isi

| Berkas | Keterangan |
|---|---|
| `iot-local/database.sql` | Skema database `iot_kampus` (tabel `pengukuran`, `kontrol_led`) + data contoh |
| `iot-local/api/config.php` | Pengaturan koneksi database |
| `iot-local/api/data.php` | API baca data (JSON) dan baca/ubah status LED |
| `iot-local/api/upload.php` | API kirim data pengukuran (POST JSON, header `X-API-Key`) |
| `iot-local/index.html`, `app.js`, `style.css` | Dashboard |
| `cadangan/iot_kampus_2026-12-14.sql` | Cadangan (dump) database hasil praktikum |
| `jalankan.sh` | Menjalankan server PHP bawaan dan phpMyAdmin |

## Menjalankan

```bash
mysql -u root < iot-local/database.sql   # buat database dan tabel
./jalankan.sh                            # http://localhost:8000/iot-local/
```

Sesuaikan `iot-local/api/config.php` bila akun/port database berbeda, dan ganti `API_KEY` di
`iot-local/api/upload.php` sebelum dipakai di luar lab.
