<?php
// admin/login.php
session_start();

if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    $email = $_POST['email'] ?? '';
    $password = $_POST['password'] ?? '';

    // Demo credentials - in production, verify against database
    if ($email === 'admin@urwibutso.rw' && $password === 'admin123') {
        $_SESSION['admin'] = true;
        $_SESSION['admin_email'] = $email;
        header('Location: /urwibutso_exx/admin/dashboard.php');
        exit;
    } else {
        $error = 'Invalid credentials';
    }
}
?>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Login - UrwibutsoExpress</title>
    <link rel="stylesheet" href="/urwibutso_exx/assets/css/global.css">
    <style>
        body {
            background: linear-gradient(135deg, var(--primary), var(--primary-light));
            display: flex;
            align-items: center;
            justify-content: center;
            min-height: 100vh;
        }

        .login-container {
            background: var(--white);
            padding: var(--spacing-2xl);
            border-radius: var(--radius-lg);
            box-shadow: var(--shadow-xl);
            max-width: 400px;
            width: 90%;
        }

        .login-header {
            text-align: center;
            margin-bottom: var(--spacing-2xl);
        }

        .login-icon {
            font-size: 48px;
            margin-bottom: var(--spacing-md);
        }

        .login-header h1 {
            font-size: var(--font-size-2xl);
            margin-bottom: var(--spacing-sm);
        }

        .error {
            background-color: rgba(231, 76, 60, 0.1);
            color: var(--error);
            padding: var(--spacing-md);
            border-radius: var(--radius-md);
            margin-bottom: var(--spacing-lg);
        }
    </style>
</head>

<body>
    <div class="login-container">
        <div class="login-header">
            <div class="login-icon">🔐</div>
            <h1>Admin Login</h1>
            <p style="color: var(--gray-dark);">UrwibutsoExpress Control Panel</p>
        </div>

        <?php if (isset($error)): ?>
            <div class="error"><?php echo $error; ?></div>
        <?php endif; ?>

        <form method="POST">
            <div class="form-group">
                <label for="email">Email</label>
                <input type="email" id="email" name="email" required>
            </div>

            <div class="form-group">
                <label for="password">Password</label>
                <input type="password" id="password" name="password" required>
            </div>

            <button type="submit" class="btn btn-primary btn-lg" style="width: 100%; margin-top: var(--spacing-lg);">
                Login
            </button>
        </form>

        <p
            style="text-align: center; margin-top: var(--spacing-lg); color: var(--gray-dark); font-size: var(--font-size-sm);">
            Demo: admin@urwibutso.rw / admin123
        </p>
    </div>
</body>

</html>