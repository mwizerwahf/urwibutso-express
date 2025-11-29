<?php
$page_title = "Search Results";
include_once $_SERVER['DOCUMENT_ROOT'] . '/urwibutso_exx/database/config.php';
?>

<?php include $_SERVER['DOCUMENT_ROOT'] . '/urwibutso_exx/includes/header.php'; ?>

<link rel="stylesheet" href="/urwibutso_exx/assets/css/cards.css">
<link rel="stylesheet" href="/urwibutso_exx/assets/css/card-variations.css">
<link rel="stylesheet" href="/urwibutso_exx/assets/css/products.css">

<div class="container">
    <div class="products-page-container">
        <!-- Sidebar with Filters -->
        <aside class="sidebar">
            <div class="sidebar-header">
                <h3 class="sidebar-title">Filters</h3>
                <button class="sidebar-close">✕</button>
            </div>

            <!-- Price Filter -->
            <div class="filter-section">
                <h4 class="filter-title">Price Range</h4>
                <div class="filter-content">
                    <div class="price-inputs">
                        <input type="number" class="price-input" id="priceMin" placeholder="Min" value="0" min="0">
                        <input type="number" class="price-input" id="priceMax" placeholder="Max" value="100000" min="0">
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
            <!-- Search Header -->
            <div class="products-header">
                <div class="products-count">
                    Search results for "<strong id="searchQuery"></strong>"
                </div>
            </div>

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
    // Get search query from URL
    const urlParams = new URLSearchParams(window.location.search);
    const searchQuery = urlParams.get('q') || '';
    document.getElementById('searchQuery').textContent = searchQuery;

    // Override products.js to search instead
    let currentFilters = {
        search: searchQuery,
        priceMin: 0,
        priceMax: 100000,
        sort: 'popular'
    };

    function loadProducts(page = 1) {
        currentPage = page;
        const container = document.querySelector('.products-display');

        if (!container) return;

        // Show loading
        container.innerHTML = '<div class="products-loading"><div class="spinner"></div></div>';

        // Build API URL with search
        const params = new URLSearchParams();
        params.set('search', currentFilters.search);
        params.set('priceMin', currentFilters.priceMin);
        params.set('priceMax', currentFilters.priceMax);
        params.set('sort', currentFilters.sort);
        params.set('limit', 12);
        params.set('offset', (page - 1) * 12);

        // Fetch products
        fetch(`/urwibutso_exx/api/get_products.php?${params.toString()}`)
            .then(response => response.json())
            .then(data => {
                if (data.success && data.products.length > 0) {
                    displayProducts(data.products, container);
                } else {
                    container.innerHTML = `
                    <div class="no-results">
                        <div class="no-results-icon">🔍</div>
                        <h3 class="no-results-title">No Products Found</h3>
                        <p class="no-results-description">Try adjusting your search or filters.</p>
                        <a href="/urwibutso_exx/products.php" class="btn btn-primary" style="margin-top: var(--spacing-lg);">Browse All Products</a>
                    </div>
                `;
                }
            })
            .catch(error => {
                console.error('Error:', error);
                container.innerHTML = '<div class="no-results">Error loading results</div>';
            });
    }

    // Initialize and load
    document.addEventListener('DOMContentLoaded', function () {
        loadProducts(1);

        // Setup filters
        document.querySelector('.apply-filters-btn').addEventListener('click', () => {
            currentFilters.priceMin = parseInt(document.getElementById('priceMin').value);
            currentFilters.priceMax = parseInt(document.getElementById('priceMax').value);
            currentFilters.sort = document.getElementById('sortSelect').value;
            loadProducts(1);
        });

        document.querySelector('.reset-filters-btn').addEventListener('click', () => {
            document.getElementById('priceMin').value = 0;
            document.getElementById('priceMax').value = 100000;
            document.getElementById('sortSelect').value = 'popular';
            currentFilters = { search: searchQuery, priceMin: 0, priceMax: 100000, sort: 'popular' };
            loadProducts(1);
        });
    });

    // Use product display function from products.js
    function displayProducts(products, container) {
        if (products.length === 0) {
            container.innerHTML = '<div class="no-results">No products found</div>';
            return;
        }

        let html = '';
        products.forEach(product => {
            const discountedPrice = product.calculated_price;
            const showDiscount = product.discount_percentage > 0;

            html += `
            <div class="product-card" data-product-id="${product.id}" data-price="${product.price}">
                <div class="product-image-container">
                    ${showDiscount ? `<div class="discount-badge">-${product.discount_percentage}%</div>` : ''}
                    <img class="product-image" src="${product.primary_image || '/urwibutso_exx/assets/images/placeholder.svg'}" alt="${product.name}" loading="lazy">
                </div>
                <div class="product-info">
                    <h3 class="product-name">${product.name}</h3>
                    <div class="product-price">
                        RFr ${discountedPrice.toFixed(0)}
                        ${showDiscount ? `<span class="product-original-price">RFr ${product.price.toFixed(0)}</span>` : ''}
                    </div>
                    <div class="product-footer">
                        <div class="quantity-control">
                            <button class="qty-btn" data-action="decrease">−</button>
                            <input type="number" class="quantity-input" value="1" min="1" max="99">
                            <button class="qty-btn" data-action="increase">+</button>
                        </div>
                        <button class="btn-add-to-cart">Add</button>
                    </div>
                </div>
            </div>
        `;
        });

        container.innerHTML = html;
        lazyLoadImages();
    }
</script>

<?php include $_SERVER['DOCUMENT_ROOT'] . '/urwibutso_exx/includes/footer.php'; ?>