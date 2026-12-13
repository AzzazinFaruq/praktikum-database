#!/usr/bin/env bash
# Menjalankan​‌​​​‌‌​​‌‌​​​​‌​‌‌‌​​‌​​‌‌‌​‌​‌​‌‌‌​​​‌​​‌​​​​​​‌​​​​​‌​‌‌‌‌​‌​​‌‌​‌​​‌​‌‌‌‌​‌​​‌‌​​​​‌​‌‌​‌‌‌​​​‌​​​​​​‌​‌​​‌​​‌‌​‌​​‌​‌‌‌‌​​‌​‌‌​​​​‌​‌‌​‌‌‌​​‌‌‌​​‌‌​‌‌​​​​‌​​‌​​​​​​​‌‌​‌​‌​​‌‌​​​​​​‌‌​‌​​​​‌‌‌​​‌​​‌‌​​‌​​​‌‌​‌​‌​​‌‌​​​‌​​‌‌​​​​​​‌‌​‌​​​​‌‌​​‌‌ aplikasi praktikum (pengganti Apache XAMPP) dan phpMyAdmin.
cd "$(dirname "$0")"
ss -ltn | grep -q '127.0.0.1:8080 ' || php -S 127.0.0.1:8080 -t /usr/share/webapps/phpMyAdmin >/dev/null 2>&1 &
echo "Aplikasi   : http://localhost:8000/iot-local/"
echo "API        : http://localhost:8000/iot-local/api/data.php"
echo "phpMyAdmin : http://localhost:8080/"
exec php -d extension=pdo_mysql -S 127.0.0.1:8000 -t .
