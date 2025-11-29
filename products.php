<?php
$page_title = "Products";
include_once $_SERVER['DOCUMENT_ROOT'] . '/urwibutso_exx/database/config.php';
?>

<?php include $_SERVER['DOCUMENT_ROOT'] . '/urwibutso_exx/includes/header.php'; ?>

<link rel="stylesheet" href="/urwibutso_exx/assets/css/products.css">
<link rel="stylesheet" href="/urwibutso_exx/assets/css/cards.css">

<div class="container">
    <div class="products-page-container">
        <!-- Sidebar with Filters -->
        <aside class="sidebar">
            <div class="sidebar-header">
                <h3 class="sidebar-title">Filters</h3>
                <button class="sidebar-close">✕</button>
            </div>

            <!-- Category Filter -->
            <div class="filter-section">
                <h4 class="filter-title">Categories</h4>
                <div class="filter-content">
                    <div class="category-filter-item">
                        <input type="checkbox" id="cat-breakfast" name="category" value="breakfast">
                        <label for="cat-breakfast">🌅 Breakfast</label>
                    </div>
                    <div class="category-filter-item">
                        <input type="checkbox" id="cat-lunch" name="category" value="lunch">
                        <label for="cat-lunch">🍱 Lunch</label>
                    </div>
                    <div class="category-filter-item">
                        <input type="checkbox" id="cat-snacks" name="category" value="snacks">
                        <label for="cat-snacks">🍟 Snacks</label>
                    </div>
                    <div class="category-filter-item">
                        <input type="checkbox" id="cat-beverages" name="category" value="beverages">
                        <label for="cat-beverages">🥤 Beverages</label>
                    </div>
                </div>
            </div>

            <!-- Price Filter -->
            <div class="filter-section">
                <h4 class="filter-title">Price Range</h4>
                <div class="filter-content">
                    <div class="price-inputs">
                        <input type="number" class="price-input" id="priceMin" placeholder="Min" value="0" min="0">
                        <input type="number" class="price-input" id="priceMax" placeholder="Max" value="100000" min="0">
                    </div>
                    <div class="price-display">
                        <span>RFr <span id="priceMinDisplay">0</span></span>
                        <span>RFr <span id="priceMaxDisplay">100,000</span></span>
                    </div>
                </div>
            </div>

            <!-- Sorting -->
            <div class="filter-section">
                <h4 class="filter-title">Sort By</h4>
                <div class="filter-content">
                    <select class="sort-select" id="sortSelect">
                        <option value="popular">Popular</option>
                        <option value="newest">Newest</option>
                        <option value="price_asc">Price: Low to High</option>
                        <option value="price_desc">Price: High to Low</option>
                        <option value="name_asc">Name: A to Z</option>
                        <option value="name_desc">Name: Z to A</option>
                    </select>
                </div>
            </div>

            <!-- Filter Buttons -->
            <div class="filter-buttons">
                <button class="btn btn-outline reset-filters-btn">Reset</button>
                <button class="btn btn-primary apply-filters-btn">Apply</button>
            </div>
        </aside>

        <!-- Main Products Area -->
        <div class="products-main">
            <!-- Products Header -->
            <div class="products-header">
                <div class="products-count">
                    Showing <span id="productCount">12</span> products
                </div>
                <div class="products-toolbar">
                    <div class="sort-desktop">
                        <select class="sort-select" id="sortSelectDesktop" onchange="updateSort(this)">
                            <option value="popular">Popular</option>
                            <option value="newest">Newest</option>
                            <option value="price_asc">Price: Low to High</option>
                            <option value="price_desc">Price: High to Low</option>
                            <option value="name_asc">Name: A to Z</option>
                            <option value="name_desc">Name: Z to A</option>
                        </select>
                    </div>
                    <button class="filter-toggle-mobile btn btn-primary">
                        <span>Filters</span>
                    </button>
                </div>
            </div>

            <!-- Active Filters Display -->
            <div class="active-filters" id="activeFilters"></div>

            <!-- Products Grid -->
            <div class="products-display card-variant-modern">
                <!-- Products loaded here -->
            </div>

            <!-- Pagination -->
            <div class="pagination"></div>
        </div>
    </div>
</div>

<!-- Filter Overlay (mobile) -->
<div class="filter-overlay"></div>

<script>
    function updateSort(select) {
        const value = select.value;
        document.getElementById('sortSelect').value = value;
        document.getElementById('sortSelectDesktop').value = value;

        // Trigger apply filters with new sort
        const applyBtn = document.querySelector('.apply-filters-btn');
        if (applyBtn) applyBtn.click();
    }

    // Update price display on input
    document.addEventListener('DOMContentLoaded', function () {
        const priceMin = document.getElementById('priceMin');
        const priceMax = document.getElementById('priceMax');
        const priceMinDisplay = document.getElementById('priceMinDisplay');
        const priceMaxDisplay = document.getElementById('priceMaxDisplay');

        function updateDisplay() {
            if (priceMinDisplay) priceMinDisplay.textContent = (parseInt(priceMin.value) || 0).toLocaleString();
            if (priceMaxDisplay) priceMaxDisplay.textContent = (parseInt(priceMax.value) || 100000).toLocaleString();
        }

        priceMin.addEventListener('input', updateDisplay);
        priceMax.addEventListener('input', updateDisplay);
    });
</script>

<script src="/urwibutso_exx/assets/js/products.js"></script>

<?php include $_SERVER['DOCUMENT_ROOT'] . '/urwibutso_exx/includes/footer.php'; ?>