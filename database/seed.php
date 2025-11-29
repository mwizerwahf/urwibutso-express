<?php
// database/seed.php - Sample data insertion script
// Run once to populate the database with test data

require_once __DIR__ . '/config.php';

echo "<h1>UrwibutsoExpress Database Seeding</h1>";

// Insert Categories
$categories = [
    ['name' => 'breakfast', 'emoji' => '🌅'],
    ['name' => 'lunch', 'emoji' => '🍱'],
    ['name' => 'snacks', 'emoji' => '🍟'],
    ['name' => 'beverages', 'emoji' => '🥤'],
];

foreach ($categories as $cat) {
    $query = "INSERT INTO categories (name, description, image_url, display_order) 
              VALUES ('{$cat['name']}', '{$cat['emoji']} {$cat['name']}', '', 0)
              ON DUPLICATE KEY UPDATE id=id";
    $conn->query($query);
}

echo "<p>✓ Categories added</p>";

// Insert Products
$products = [
    // Breakfast
    ['name' => 'Akabanga', 'category' => 'breakfast', 'price' => 2000, 'desc' => 'Fresh Rwandan bread'],
    ['name' => 'Egg & Bread', 'category' => 'breakfast', 'price' => 3000, 'desc' => 'Boiled eggs with warm bread'],
    ['name' => 'Fruit Platter', 'category' => 'breakfast', 'price' => 4000, 'desc' => 'Mix of fresh fruits'],

    // Lunch
    ['name' => 'Rice & Beans', 'category' => 'lunch', 'price' => 4500, 'desc' => 'Traditional mix'],
    ['name' => 'Ugali & Greens', 'category' => 'lunch', 'price' => 3500, 'desc' => 'Maize & leafy greens'],
    ['name' => 'Chicken Rolex', 'category' => 'lunch', 'price' => 5500, 'desc' => 'Grilled chicken wrap'],

    // Snacks
    ['name' => 'Agashya', 'category' => 'snacks', 'price' => 1500, 'desc' => 'Sweet corn snack'],
    ['name' => 'Samosa', 'category' => 'snacks', 'price' => 1000, 'desc' => 'Crispy triangles'],
    ['name' => 'Doughnut', 'category' => 'snacks', 'price' => 1200, 'desc' => 'Fresh fried doughnuts'],

    // Beverages
    ['name' => 'Juice', 'category' => 'beverages', 'price' => 1800, 'desc' => 'Fresh fruit juice'],
    ['name' => 'Water', 'category' => 'beverages', 'price' => 500, 'desc' => 'Bottled water'],
    ['name' => 'Soda', 'category' => 'beverages', 'price' => 2000, 'desc' => 'Cold carbonated drink'],
    ['name' => 'Tea', 'category' => 'beverages', 'price' => 1500, 'desc' => 'Hot tea with milk'],
];

foreach ($products as $product) {
    // Get category ID
    $catResult = $conn->query("SELECT id FROM categories WHERE name = '{$product['category']}'");
    $catId = $catResult->fetch_assoc()['id'];

    $query = "INSERT INTO products (category_id, name, description, price, discount_percentage, preparation_time, is_active)
              VALUES ($catId, '{$product['name']}', '{$product['desc']}', {$product['price']}, 0, 15, TRUE)";
    $conn->query($query);
}

echo "<p>✓ Products added</p>";

// Add placeholder images to products
$productsResult = $conn->query("SELECT id FROM products");
while ($row = $productsResult->fetch_assoc()) {
    $query = "INSERT INTO product_images (product_id, image_url, is_primary)
              VALUES ({$row['id']}, '/urwibutso_exx/assets/images/placeholder.svg', TRUE)";
    $conn->query($query);
}

echo "<p>✓ Product images added</p>";

// Insert some sample transport plates
$plates = ['RAD 123 A', 'RAD 123 B', 'KGL 456 C', 'UGN 789 D', 'KGL 321 E'];
foreach ($plates as $plate) {
    $query = "INSERT INTO transport_plates (plate_number, vehicle_model)
              VALUES ('$plate', 'Bus') ON DUPLICATE KEY UPDATE id=id";
    $conn->query($query);
}

echo "<p>✓ Transport plates added</p>";

echo "<h2 style='color: green; margin-top: 20px;'>✅ Database seeding complete!</h2>";
echo "<p><a href='/urwibutso_exx/index.php'>← Back to homepage</a></p>";
?>