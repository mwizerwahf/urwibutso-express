<?php
// api/get_categories.php
header('Content-Type: application/json');

require_once $_SERVER['DOCUMENT_ROOT'] . '/urwibutso_exx/database/config.php';

$query = "SELECT * FROM categories ORDER BY display_order ASC, name ASC";
$result = $conn->query($query);

if (!$result) {
    echo json_encode(['success' => false, 'message' => 'Query error']);
    exit;
}

$categories = [];
while ($row = $result->fetch_assoc()) {
    $categories[] = $row;
}

echo json_encode([
    'success' => true,
    'categories' => $categories
]);
?>