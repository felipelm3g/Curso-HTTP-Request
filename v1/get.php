<?php
if ($_SERVER['REQUEST_METHOD'] !== 'GET') {
    header('Allow: GET');
    http_response_code(405);
    header('Content-Type: application/json; charset=utf-8');
    echo json_encode(['error' => 'Method Not Allowed']);
    exit;
}
header('Content-Type: application/json; charset=utf-8');
$response = [
    'method' => 'GET',
    'path' => '/v1/get.php',
    'query' => $_GET,
    'message' => 'ok'
];
echo json_encode($response);
