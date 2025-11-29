<?php
// api/get_products.php
header('Content-Type: application/json');
session_start();

require_once $_SERVER['DOCUMENT_ROOT'] . '/urwibutso_exx/database/config.php';

$category = isset($_GET['category']) ? sanitize($_GET['category']) : null;
$search = isset($_GET['search']) ? sanitize($_GET['search']) : null;
$popular = isset($_GET['popular']) ? true : false;
$sort = isset($_GET['sort']) ? sanitize($_GET['sort']) : 'popular';
$priceMin = isset($_GET['priceMin']) ? floatval($_GET['priceMin']) : 0;
$priceMax = isset($_GET['priceMax']) ? floatval($_GET['priceMax']) : 999999;
$limit = isset($_GET['limit']) ? intval($_GET['limit']) : 12;
$offset = isset($_GET['offset']) ? intval($_GET['offset']) : 0;

// Build query
$query = "SELECT p.*, c.name as category_name, 
          (SELECT image_url FROM product_images WHERE product_id = p.id AND is_primary = TRUE LIMIT 1) as primary_image
          FROM products p
          LEFT JOIN categories c ON p.category_id = c.id
          WHERE p.is_active = TRUE AND p.price BETWEEN $priceMin AND $priceMax";

// Add filters
if ($category) {
    $query .= " AND c.name = '$category'";
}

if ($search) {
    $query .= " AND (p.name LIKE '%$search%' OR p.description LIKE '%$search%')";
}

// Add sorting
switch ($sort) {
    case 'price_asc':
        $query .= " ORDER BY p.price ASC";
        break;
    case 'price_desc':
        $query .= " ORDER BY p.price DESC";
        break;
    case 'name_asc':
        $query .= " ORDER BY p.name ASC";
        break;
    case 'name_desc':
        $query .= " ORDER BY p.name DESC";
        break;
    case 'newest':
        $query .= " ORDER BY p.created_at DESC";
        break;
    case 'popular':
    default:
        $query .= " ORDER BY p.discount_percentage DESC, p.created_at DESC";
        break;
}

$query .= " LIMIT $limit OFFSET $offset";

// Execute query
$result = $conn->query($query);

if (!$result) {
    echo json_encode(['success' => false, 'message' => 'Query error: ' . $conn->error]);
    exit;
}

$products = [];
while ($row = $result->fetch_assoc()) {
    // Get all images
    $imagesResult = $conn->query("SELECT image_url FROM product_images WHERE product_id = {$row['id']} ORDER BY is_primary DESC");
    $images = [];
    while ($imgRow = $imagesResult->fetch_assoc()) {
        $images[] = $imgRow['image_url'];
    }

    $row['images'] = $images;
    $row['calculated_price'] = $row['price'] * (1 - $row['discount_percentage'] / 100);

    $products[] = $row;
}

echo json_encode([
    'success' => true,
    'products' => $products,
    'count' => count($products)
]);
?>