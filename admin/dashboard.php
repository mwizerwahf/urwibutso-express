<?php
// admin/dashboard.php
session_start();

if (!isset($_SESSION['admin'])) {
    header('Location: /urwibutso_exx/admin/login.php');
    exit;
}

require_once $_SERVER['DOCUMENT_ROOT'] . '/urwibutso_exx/database/config.php';

// Get statistics
$ordersResult = $conn->query("SELECT COUNT(*) as count FROM orders");
$ordersCount = $ordersResult->fetch_assoc()['count'];

$productsResult = $conn->query("SELECT COUNT(*) as count FROM products");
$productsCount = $productsResult->fetch_assoc()['count'];

// Get recent orders
$recentOrders = $conn->query("SELECT * FROM orders ORDER BY created_at DESC LIMIT 5");
?>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - UrwibutsoExpress</title>
    <link rel="stylesheet" href="/urwibutso_exx/assets/css/global.css">
    <style>
        body {
            background-color: var(--light);
        }

        .admin-header {
            background: var(--white);
            padding: var(--spacing-lg);
            box-shadow: var(--shadow-md);
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: var(--spacing-xl);
        }

        .admin-header h1 {
            font-size: var(--font-size-2xl);
        }

        .admin-header a {
            color: var(--primary);
            font-weight: 600;
        }

        .dashboard-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: var(--spacing-lg);
            margin-bottom: var(--spacing-2xl);
        }

        .stat-card {
            background: var(--white);
            padding: var(--spacing-lg);
            border-radius: var(--radius-lg);
            box-shadow: var(--shadow-md);
            text-align: center;
        }

        .stat-icon {
            font-size: 32px;
            margin-bottom: var(--spacing-md);
        }

        .stat-value {
            font-size: var(--font-size-3xl);
            font-weight: 700;
            color: var(--primary);
        }

        .stat-label {
            color: var(--gray-dark);
            margin-top: var(--spacing-sm);
        }

        .admin-section {
            background: var(--white);
            border-radius: var(--radius-lg);
            box-shadow: var(--shadow-md);
            padding: var(--spacing-lg);
        }

        .admin-section h2 {
            margin-bottom: var(--spacing-lg);
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        table th {
            background-color: var(--light);
            padding: var(--spacing-md);
            text-align: left;
            font-weight: 600;
            border-bottom: 1px solid var(--gray-light);
        }

        table td {
            padding: var(--spacing-md);
            border-bottom: 1px solid var(--gray-light);
        }

        .status-badge {
            display: inline-block;
            padding: 4px 12px;
            border-radius: 12px;
            font-size: var(--font-size-sm);
            font-weight: 600;
        }

        .status-pending {
            background-color: rgba(243, 156, 18, 0.1);
            color: var(--warning);
        }

        .status-preparing {
            background-color: rgba(52, 152, 219, 0.1);
            color: var(--info);
        }

        .status-ready {
            background-color: rgba(39, 174, 96, 0.1);
            color: var(--success);
        }
    </style>
</head>

<body>
    <div class="admin-header">
        <h1>📊 Admin Dashboard</h1>
        <div>
            <span style="margin-right: var(--spacing-lg);">Welcome, <?php echo $_SESSION['admin_email']; ?></span>
            <a href="/urwibutso_exx/admin/logout.php">Logout</a>
        </div>
    </div>

    <div class="container">
        <!-- Statistics -->
        <div class="dashboard-grid">
            <div class="stat-card">
                <div class="stat-icon">📦</div>
                <div class="stat-value"><?php echo $productsCount; ?></div>
                <div class="stat-label">Products</div>
            </div>
            <div class="stat-card">
                <div class="stat-icon">🛒</div>
                <div class="stat-value"><?php echo $ordersCount; ?></div>
                <div class="stat-label">Total Orders</div>
            </div>
            <div class="stat-card">
                <div class="stat-icon">⭐</div>
                <div class="stat-value">4.8</div>
                <div class="stat-label">Avg Rating</div>
            </div>
            <div class="stat-card">
                <div class="stat-icon">💰</div>
                <div class="stat-value">RFr 2.5M</div>
                <div class="stat-label">Revenue</div>
            </div>
        </div>

        <!-- Management Links -->
        <div class="admin-section" style="margin-bottom: var(--spacing-xl);">
            <h3>Quick Actions</h3>
            <div style="display: flex; gap: var(--spacing-lg); flex-wrap: wrap;">
                <a href="/urwibutso_exx/admin/products.php" class="btn btn-primary">Manage Products</a>
                <a href="/urwibutso_exx/admin/categories.php" class="btn btn-outline">Manage Categories</a>
                <a href="/urwibutso_exx/admin/orders.php" class="btn btn-outline">View Orders</a>
                <a href="/urwibutso_exx/index.php" class="btn btn-outline">View Site</a>
            </div>
        </div>

        <!-- Recent Orders -->
        <div class="admin-section">
            <h2>Recent Orders</h2>
            <table>
                <thead>
                    <tr>
                        <th>Order ID</th>
                        <th>Plate Number</th>
                        <th>Customer</th>
                        <th>Status</th>
                        <th>Total</th>
                        <th>Date</th>
                    </tr>
                </thead>
                <tbody>
                    <?php while ($order = $recentOrders->fetch_assoc()): ?>
                        <tr>
                            <td><strong><?php echo substr($order['order_id'], 0, 10); ?></strong></td>
                            <td><?php echo $order['plate_number']; ?></td>
                            <td><?php echo $order['customer_name']; ?></td>
                            <td>
                                <span class="status-badge status-<?php echo $order['status']; ?>">
                                    <?php echo ucfirst($order['status']); ?>
                                </span>
                            </td>
                            <td>RFr <?php echo number_format($order['total_amount']); ?></td>
                            <td><?php echo date('M d, Y', strtotime($order['created_at'])); ?></td>
                        </tr>
                    <?php endwhile; ?>
                </tbody>
            </table>
        </div>
    </div>
</body>

</html>