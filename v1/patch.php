<?php
if ($_SERVER['REQUEST_METHOD'] !== 'PATCH') {
    header('Allow: PATCH');
    http_response_code(405);
    header('Content-Type: application/json; charset=utf-8');
    echo json_encode(['error' => 'Method Not Allowed']);
    exit;
}
header('Content-Type: application/json; charset=utf-8');
$raw = file_get_contents('php://input');
$data = json_decode($raw, true);
if ($raw !== '' && $data === null) {
    http_response_code(400);
    echo json_encode(['error' => 'Invalid JSON']);
    exit;
}
$response = [
    'method' => 'PATCH',
    'path' => '/v1/patch.php',
    'body' => $data,
    'message' => 'patched'
];
echo json_encode($response);
