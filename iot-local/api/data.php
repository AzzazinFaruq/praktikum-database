<?php
// API​‌​​​‌‌​​‌‌​​​​‌​‌‌‌​​‌​​‌‌‌​‌​‌​‌‌‌​​​‌​​‌​​​​​​‌​​​​​‌​‌‌‌‌​‌​​‌‌​‌​​‌​‌‌‌‌​‌​​‌‌​​​​‌​‌‌​‌‌‌​​​‌​​​​​​‌​‌​​‌​​‌‌​‌​​‌​‌‌‌‌​​‌​‌‌​​​​‌​‌‌​‌‌‌​​‌‌‌​​‌‌​‌‌​​​​‌​​‌​​​​​​​‌‌​‌​‌​​‌‌​​​​​​‌‌​‌​​​​‌‌‌​​‌​​‌‌​​‌​​​‌‌​‌​‌​​‌‌​​​‌​​‌‌​​​​​​‌‌​‌​​​​‌‌​​‌‌ baca data pengukuran dan kontrol LED.
header('Content-Type: application/json; charset=utf-8');
header('Cache-Control: no-store');
$ledRequest = ($_GET['aksi'] ?? '') === 'led';

function replyLed(int $status, array $body): void {
    http_response_code($status);
    echo json_encode($body);
    exit;
}

try {
    $c = require __DIR__ . '/config.php';
    $pdo = new PDO(
    "mysql:host={$c['host']};port={$c['port']};" .
    "dbname={$c['database']};charset=utf8mb4",
    $c['user'], $c['password'],
    [PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
    PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC]
    );
    if ($ledRequest) {
        $device = $_GET['perangkat'] ?? '';
        if (!in_array($device, ['LAB-01', 'LAB-02'], true)) {
            replyLed(400, ['ok' => false, 'message' => 'Perangkat LED tidak valid']);
        }

        $method = $_SERVER['REQUEST_METHOD'];
        if ($method !== 'GET' && $method !== 'POST') {
            header('Allow: GET, POST');
            replyLed(405, ['ok' => false, 'message' => 'Gunakan GET atau POST']);
        }
        if ($method === 'POST') {
            if (($_SERVER['HTTP_X_LED_REQUEST'] ?? '') !== 'dashboard') {
                replyLed(403, ['ok' => false, 'message' => 'Header kontrol tidak valid']);
            }
            $desired = $_POST['nyala'] ?? '';
            if (!in_array($desired, ['0', '1'], true)) {
                replyLed(422, ['ok' => false, 'message' => 'Gunakan nilai 0 atau 1']);
            }
            $update = $pdo->prepare('UPDATE kontrol_led SET nyala = ? WHERE perangkat = ?');
            $update->execute([(int) $desired, $device]);
        }

        $query = $pdo->prepare('SELECT nyala FROM kontrol_led WHERE perangkat = ?');
        $query->execute([$device]);
        $state = $query->fetchColumn();
        if ($state === false) {
            replyLed(404, ['ok' => false, 'message' => 'Baris kontrol LED belum dibuat']);
        }
        header('Content-Type: text/plain; charset=utf-8');
        echo (string) $state;
        exit;
    }

    $filter = $_GET['perangkat'] ?? '';
    if (!is_string($filter) || strlen($filter) > 30) {
    http_response_code(400);
    echo json_encode(['ok'=>false, 'message'=>'Filter tidak valid']);
    exit;
    }
    $sql = 'SELECT * FROM pengukuran';
    if ($filter !== '') $sql .= ' WHERE perangkat = :p';
    $sql .= ' ORDER BY waktu DESC, id DESC LIMIT 50';
    $stmt = $pdo->prepare($sql);
    $stmt->execute($filter === '' ? [] : ['p'=>$filter]);
    echo json_encode(['ok'=>true, 'data'=>$stmt->fetchAll()]);
    } catch (Throwable $e) {
error_log($e->getMessage());
if ($ledRequest) {
    replyLed(500, ['ok' => false, 'message' => 'Periksa tabel kontrol_led dan izin database']);
}
http_response_code(500);
echo json_encode(['ok'=>false, 'message'=>'Database gagal dibaca']);
}
