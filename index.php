<?php
$page_title = "Home";
include_once $_SERVER['DOCUMENT_ROOT'] . '/urwibutso_exx/database/config.php';
?>

<?php include $_SERVER['DOCUMENT_ROOT'] . '/urwibutso_exx/includes/header.php'; ?>

<link rel="stylesheet" href="/urwibutso_exx/assets/css/homepage.css">
<link rel="stylesheet" href="/urwibutso_exx/assets/css/cards.css">

<div class="container">
    <!-- Hero Section with Auto-Looping Slideshow -->
    <section class="hero-section">
        <div class="hero-slides">
            <div class="hero-slide active"
                style="background-image: url('data:image/svg+xml,<svg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 1200 600%22><rect fill=%22%23FF6B35%22 width=%221200%22 height=%22600%22/></svg>');">
                <div class="hero-content">
                    <h1 class="hero-title">Pre-Order Your Favorites</h1>
                    <p class="hero-subtitle">Order before your bus arrives. Be ready when you board.</p>
                    <a href="/urwibutso_exx/preorder.php" class="btn btn-primary btn-lg hero-cta">Start Pre-Ordering</a>
                </div>
            </div>

            <div class="hero-slide"
                style="background-image: url('data:image/svg+xml,<svg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 1200 600%22><rect fill=%22%23004E89%22 width=%221200%22 height=%22600%22/></svg>');">
                <div class="hero-content">
                    <h1 class="hero-title">Fresh & Fast Delivery</h1>
                    <p class="hero-subtitle">Your prepared order awaits at Nyirangarama stop.</p>
                    <a href="/urwibutso_exx/products.php" class="btn btn-primary btn-lg hero-cta">Browse Products</a>
                </div>
            </div>

            <div class="hero-slide"
                style="background-image: url('data:image/svg+xml,<svg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 1200 600%22><rect fill=%22%23FFB800%22 width=%221200%22 height=%22600%22/></svg>');">
                <div class="hero-content">
                    <h1 class="hero-title">Zero Waiting Time</h1>
                    <p class="hero-subtitle">Just enter your plate number. Done!</p>
                    <a href="/urwibutso_exx/preorder.php" class="btn btn-primary btn-lg hero-cta">Order Now</a>
                </div>
            </div>
        </div>

        <div class="hero-indicators">
            <button class="hero-indicator active"></button>
            <button class="hero-indicator"></button>
            <button class="hero-indicator"></button>
        </div>
    </section>

    <!-- Breakfast Category -->
    <section class="category-section">
        <div class="category-header">
            <h2 class="category-title">🌅 Breakfast</h2>
            <a href="/urwibutso_exx/products.php?category=breakfast" class="view-all-link">View All</a>
        </div>
        <div class="products-grid card-variant-luxury" id="breakfastProducts">
            <!-- Products loaded dynamically -->
            <div class="product-card skeleton-product-card"></div>
            <div class="product-card skeleton-product-card"></div>
            <div class="product-card skeleton-product-card"></div>
            <div class="product-card skeleton-product-card"></div>
        </div>
    </section>

    <!-- Snacks Category -->
    <section class="category-section">
        <div class="category-header">
            <h2 class="category-title">🍟 Snacks</h2>
            <a href="/urwibutso_exx/products.php?category=snacks" class="view-all-link">View All</a>
        </div>
        <div class="products-grid card-variant-playful" id="snacksProducts">
            <!-- Products loaded dynamically -->
            <div class="product-card skeleton-product-card"></div>
            <div class="product-card skeleton-product-card"></div>
            <div class="product-card skeleton-product-card"></div>
            <div class="product-card skeleton-product-card"></div>
        </div>
    </section>

    <!-- Beverages Category -->
    <section class="category-section">
        <div class="category-header">
            <h2 class="category-title">🥤 Beverages</h2>
            <a href="/urwibutso_exx/products.php?category=beverages" class="view-all-link">View All</a>
        </div>
        <div class="products-grid card-variant-modern" id="beveragesProducts">
            <!-- Products loaded dynamically -->
            <div class="product-card skeleton-product-card"></div>
            <div class="product-card skeleton-product-card"></div>
            <div class="product-card skeleton-product-card"></div>
            <div class="product-card skeleton-product-card"></div>
        </div>
    </section>

    <!-- Popular Items -->
    <section class="category-section">
        <div class="category-header">
            <h2 class="category-title">⭐ Popular Items</h2>
            <a href="/urwibutso_exx/products.php?popular=true" class="view-all-link">View All</a>
        </div>
        <div class="products-grid card-variant-bold" id="popularProducts">
            <!-- Products loaded dynamically -->
            <div class="product-card skeleton-product-card"></div>
            <div class="product-card skeleton-product-card"></div>
            <div class="product-card skeleton-product-card"></div>
            <div class="product-card skeleton-product-card"></div>
        </div>
    </section>

    <!-- Why Choose Us Section -->
    <section class="why-choose-us mb-lg mt-lg">
        <h2 class="text-center mb-lg">Why Choose UrwibutsoExpress?</h2>
        <div class="features-grid">
            <div class="feature-card">
                <div class="feature-icon">⚡</div>
                <h3>Super Fast</h3>
                <p>Pre-order ahead and get your products instantly when you board.</p>
            </div>
            <div class="feature-card">
                <div class="feature-icon">🔒</div>
                <h3>Secure Ordering</h3>
                <p>Safe payment options including mobile money and cash-at-delivery.</p>
            </div>
            <div class="feature-card">
                <div class="feature-icon">🚌</div>
                <h3>Easy Tracking</h3>
                <p>Just enter your plate number and we'll have it ready for you.</p>
            </div>
            <div class="feature-card">
                <div class="feature-icon">✅</div>
                <h3>Variety</h3>
                <p>Fresh breakfast, snacks, beverages and more. Something for everyone!</p>
            </div>
        </div>
    </section>
</div>

<script src="/urwibutso_exx/assets/js/homepage.js"></script>

<style>
    .features-grid {
        display: grid;
        grid-template-columns: 1fr;
        gap: var(--spacing-lg);
        margin-bottom: var(--spacing-2xl);
    }

    @media (min-width: 576px) {
        .features-grid {
            grid-template-columns: repeat(2, 1fr);
        }
    }

    @media (min-width: 1024px) {
        .features-grid {
            grid-template-columns: repeat(4, 1fr);
        }
    }

    .feature-card {
        background: var(--white);
        padding: var(--spacing-lg);
        border-radius: var(--radius-lg);
        box-shadow: var(--shadow-md);
        text-align: center;
        transition: all var(--transition-base);
    }

    .feature-card:hover {
        transform: translateY(-4px);
        box-shadow: var(--shadow-lg);
    }

    .feature-icon {
        font-size: var(--font-size-3xl);
        margin-bottom: var(--spacing-md);
    }

    .feature-card h3 {
        font-size: var(--font-size-lg);
        margin-bottom: var(--spacing-md);
    }

    .feature-card p {
        font-size: var(--font-size-sm);
        color: var(--gray-dark);
    }
</style>

<?php include $_SERVER['DOCUMENT_ROOT'] . '/urwibutso_exx/includes/footer.php'; ?>