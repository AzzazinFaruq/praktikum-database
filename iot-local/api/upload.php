<?php
// API​‌​​​‌‌​​‌‌​​​​‌​‌‌‌​​‌​​‌‌‌​‌​‌​‌‌‌​​​‌​​‌​​​​​​‌​​​​​‌​‌‌‌‌​‌​​‌‌​‌​​‌​‌‌‌‌​‌​​‌‌​​​​‌​‌‌​‌‌‌​​​‌​​​​​​‌​‌​​‌​​‌‌​‌​​‌​‌‌‌‌​​‌​‌‌​​​​‌​‌‌​‌‌‌​​‌‌‌​​‌‌​‌‌​​​​‌​​‌​​​​​​​‌‌​‌​‌​​‌‌​​​​​​‌‌​‌​​​​‌‌‌​​‌​​‌‌​​‌​​​‌‌​‌​‌​​‌‌​​​‌​​‌‌​​​​​​‌‌​‌​​​​‌‌​​‌‌ kirim data pengukuran dari perangkat.
const API_KEY = 'lab-key-change-me';
header('Content-Type: application/json; charset=utf-8');

function reply(int $status, array $body): void {
    http_response_code($status);
    echo json_encode($body);
    exit;
}

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    header('Allow: POST');
    reply(405, ['ok' => false, 'error' => 'Use POST']);
}
$key = $_SERVER['HTTP_X_API_KEY'] ?? '';
if (!hash_equals(API_KEY, $key)) {
    reply(401, ['ok' => false, 'error' => 'Invalid key']);
}
$type = strtolower(trim(explode(';',
    $_SERVER['CONTENT_TYPE'] ?? '')[0]));
if ($type !== 'application/json') {
    reply(415, ['ok' => false, 'error' => 'Use JSON']);
}
try {
    $data = json_decode(file_get_contents('php://input'),
        true, 512, JSON_THROW_ON_ERROR);
} catch (JsonException $e) {
    reply(400, ['ok' => false, 'error' => 'Invalid JSON']);
}
if (!is_array($data)) {
    reply(400, ['ok' => false, 'error' => 'Invalid body']);
}
$device = $data['perangkat'] ?? null;
$t = $data['suhu'] ?? null;
$h = $data['kelembapan'] ?? null;
$valid = is_string($device)
    && preg_match('/\A[A-Za-z0-9_-]{1,30}\z/', $device)
    && (is_int($t) || is_float($t))
    && (is_int($h) || is_float($h));
if (!$valid || $t < -40 || $t > 125 || $h < 0 || $h > 100) {
    reply(422, ['ok' => false, 'error' => 'Invalid values']);
}
try {
    $c = require __DIR__ . '/config.php';
    $dsn = "mysql:host={$c['host']};port={$c['port']};"
         . "dbname={$c['database']};charset=utf8mb4";
    $pdo = new PDO($dsn, $c['user'], $c['password'], [
        PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
        PDO::ATTR_EMULATE_PREPARES => false
    ]);
    $pdo->exec("SET time_zone = '+07:00'");
    $stmt = $pdo->prepare(
        'INSERT INTO pengukuran
         (perangkat, suhu, kelembapan, waktu)
         VALUES (?, ?, ?, NOW())'
    );
    $stmt->execute([$device, $t, $h]);
    reply(201, ['ok' => true,
        'id' => (int) $pdo->lastInsertId()]);
} catch (Throwable $e) {
    error_log($e->getMessage());
    reply(500, ['ok' => false, 'error' => 'Server error']);
}
