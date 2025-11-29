<?php
// includes/header.php - Main header with navigation and search
if (session_status() === PHP_SESSION_NONE) {
    session_start();
}
?>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description"
        content="UrwibutsoExpress - Pre-order your favorite products and have them ready when your bus arrives">
    <title><?php echo isset($page_title) ? $page_title . ' - UrwibutsoExpress' : 'UrwibutsoExpress'; ?></title>

    <!-- Global Styles -->
    <link rel="stylesheet" href="/urwibutso_exx/assets/css/global.css">
    <link rel="stylesheet" href="/urwibutso_exx/assets/css/header.css">
    <link rel="stylesheet" href="/urwibutso_exx/assets/css/navigation.css">
    <link rel="stylesheet" href="/urwibutso_exx/assets/css/ui-improvements.css">
</head>

<body>
    <!-- Header Top Bar -->
    <header class="header">
        <div class="header-top">
            <div class="container flex-between">
                <!-- Logo -->
                <div class="logo">
                    <a href="/urwibutso_exx/index.php" class="logo-link">
                        <span class="logo-icon">🚌</span>
                        <span class="logo-text">UrwibutsoExpress</span>
                    </a>
                </div>

                <!-- Desktop Navigation -->
                <nav class="nav-desktop hidden-mobile">
                    <a href="/urwibutso_exx/index.php" class="nav-link">Home</a>
                    <div class="nav-dropdown">
                        <button class="nav-link nav-dropdown-toggle">Menu <span>▼</span></button>
                        <div class="dropdown-menu">
                            <a href="/urwibutso_exx/products.php?category=breakfast" class="dropdown-item">Breakfast</a>
                            <a href="/urwibutso_exx/products.php?category=lunch" class="dropdown-item">Lunch</a>
                            <a href="/urwibutso_exx/products.php?category=snacks" class="dropdown-item">Snacks</a>
                            <a href="/urwibutso_exx/products.php?category=beverages" class="dropdown-item">Beverages</a>
                            <a href="/urwibutso_exx/products.php?popular=true" class="dropdown-item">Popular</a>
                        </div>
                    </div>
                    <a href="/urwibutso_exx/about.php" class="nav-link">About</a>
                    <a href="/urwibutso_exx/contact.php" class="nav-link">Contact</a>
                </nav>

                <!-- Right Actions -->
                <div class="header-actions">
                    <a href="/urwibutso_exx/preorder.php" class="btn btn-primary btn-sm preorder-btn">Pre-Order</a>
                    <a href="/urwibutso_exx/cart.php" class="cart-icon-container">
                        <svg class="cart-icon" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none"
                            stroke="currentColor" stroke-width="2">
                            <circle cx="9" cy="21" r="1"></circle>
                            <circle cx="20" cy="21" r="1"></circle>
                            <path d="M1 1h4l2.68 13.39a2 2 0 0 0 2 1.61h9.72a2 2 0 0 0 2-1.61L23 6H6"></path>
                        </svg>
                        <span class="cart-badge" id="cartBadge">0</span>
                    </a>
                    <!-- Mobile Menu Toggle -->
                    <button class="mobile-menu-toggle hidden-desktop" id="mobileMenuToggle">
                        <span></span>
                        <span></span>
                        <span></span>
                    </button>
                </div>
            </div>
        </div>

        <!-- Search Bar -->
        <div class="search-bar-container">
            <div class="container">
                <div class="search-bar">
                    <input type="text" class="search-input" id="searchInput" placeholder="Search products...">
                    <button class="search-btn" id="searchBtn">
                        <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor"
                            stroke-width="2">
                            <circle cx="11" cy="11" r="8"></circle>
                            <path d="m21 21-4.35-4.35"></path>
                        </svg>
                    </button>
                    <button class="filter-btn" id="filterBtn" title="Open filters">
                        <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor"
                            stroke-width="2">
                            <polygon points="22 3 2 3 10 12.46 10 19 14 21 14 12.46 22 3"></polygon>
                        </svg>
                    </button>
                </div>
            </div>
        </div>

        <!-- Mobile Navigation Menu -->
        <nav class="mobile-nav hidden-desktop" id="mobileNav">
            <a href="/urwibutso_exx/index.php" class="mobile-nav-link">Home</a>
            <button class="mobile-nav-link mobile-nav-dropdown-toggle" data-toggle="menuDropdown">
                Menu <span>▼</span>
            </button>
            <div id="menuDropdown" class="mobile-nav-dropdown hidden">
                <a href="/urwibutso_exx/products.php?category=breakfast" class="mobile-nav-item">Breakfast</a>
                <a href="/urwibutso_exx/products.php?category=lunch" class="mobile-nav-item">Lunch</a>
                <a href="/urwibutso_exx/products.php?category=snacks" class="mobile-nav-item">Snacks</a>
                <a href="/urwibutso_exx/products.php?category=beverages" class="mobile-nav-item">Beverages</a>
                <a href="/urwibutso_exx/products.php?popular=true" class="mobile-nav-item">Popular</a>
            </div>
            <a href="/urwibutso_exx/about.php" class="mobile-nav-link">About</a>
            <a href="/urwibutso_exx/contact.php" class="mobile-nav-link">Contact</a>
        </nav>
    </header>

    <!-- Page Content Container -->
    <main class="main-content">