/* ===========================
   PRODUCTS PAGE JAVASCRIPT
   =========================== */

let currentPage = 1;
let currentFilters = {
    categories: [],
    priceMin: 0,
    priceMax: 100000,
    sort: 'popular'
};

document.addEventListener('DOMContentLoaded', function() {
    initializeProductsPage();
    loadProducts();
});

function initializeProductsPage() {
    // Filter toggle
    const filterToggle = document.querySelector('.filter-toggle-mobile');
    const sidebar = document.querySelector('.sidebar');
    const filterOverlay = document.querySelector('.filter-overlay');
    const sidebarClose = document.querySelector('.sidebar-close');
    
    if (filterToggle) {
        filterToggle.addEventListener('click', () => {
            sidebar.classList.add('active');
            filterOverlay.classList.add('active');
        });
    }
    
    if (sidebarClose) {
        sidebarClose.addEventListener('click', () => {
            sidebar.classList.remove('active');
            filterOverlay.classList.remove('active');
        });
    }
    
    if (filterOverlay) {
        filterOverlay.addEventListener('click', () => {
            sidebar.classList.remove('active');
            filterOverlay.classList.remove('active');
        });
    }
    
    // Filter collapsible sections
    document.querySelectorAll('.filter-title').forEach(title => {
        title.addEventListener('click', function() {
            this.classList.toggle('collapsed');
            this.nextElementSibling.classList.toggle('collapsed');
        });
    });
    
    // Apply filters button
    const applyFiltersBtn = document.querySelector('.apply-filters-btn');
    if (applyFiltersBtn) {
        applyFiltersBtn.addEventListener('click', applyFilters);
    }
    
    // Reset filters button
    const resetFiltersBtn = document.querySelector('.reset-filters-btn');
    if (resetFiltersBtn) {
        resetFiltersBtn.addEventListener('click', resetFilters);
    }
    
    // Get initial filters from URL
    const params = new URLSearchParams(window.location.search);
    if (params.has('categories')) {
        currentFilters.categories = params.get('categories').split(',');
    }
    if (params.has('priceMin')) {
        currentFilters.priceMin = parseFloat(params.get('priceMin'));
    }
    if (params.has('priceMax')) {
        currentFilters.priceMax = parseFloat(params.get('priceMax'));
    }
    if (params.has('sort')) {
        currentFilters.sort = params.get('sort');
    }
}

function loadProducts(page = 1) {
    currentPage = page;
    const container = document.querySelector('.products-display');
    
    if (!container) return;
    
    // Show loading
    container.innerHTML = '<div class="products-loading"><div class="spinner"></div></div>';
    
    // Build API URL
    const params = new URLSearchParams();
    if (currentFilters.categories.length > 0) {
        params.set('categories', currentFilters.categories.join(','));
    }
    params.set('priceMin', currentFilters.priceMin);
    params.set('priceMax', currentFilters.priceMax);
    params.set('sort', currentFilters.sort);
    params.set('limit', 12);
    params.set('offset', (page - 1) * 12);
    
    // Fetch products
    fetch(`/urwibutso_exx/api/get_products.php?${params.toString()}`)
        .then(response => response.json())
        .then(data => {
            if (data.success) {
                displayProducts(data.products, container);
                updatePagination(data.count);
            } else {
                container.innerHTML = `
                    <div class="no-results">
                        <div class="no-results-icon">😟</div>
                        <h3 class="no-results-title">Oops! Something went wrong</h3>
                        <p class="no-results-description">${data.message}</p>
                    </div>
                `;
            }
        })
        .catch(error => {
            console.error('Error:', error);
            container.innerHTML = `
                <div class="no-results">
                    <div class="no-results-icon">⚠️</div>
                    <h3 class="no-results-title">Connection Error</h3>
                    <p class="no-results-description">Failed to load products. Please try again.</p>
                </div>
            `;
        });
}

function displayProducts(products, container) {
    if (products.length === 0) {
        container.innerHTML = `
            <div class="no-results">
                <div class="no-results-icon">🔍</div>
                <h3 class="no-results-title">No Products Found</h3>
                <p class="no-results-description">Try adjusting your filters or search criteria.</p>
            </div>
        `;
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
                    <img class="product-image" src="${product.primary_image || '/urwibutso_exx/assets/images/placeholder.svg'}" 
                         alt="${product.name}" loading="lazy">
                </div>
                
                ${product.images.length > 1 ? `
                    <div class="product-thumbnails">
                        ${product.images.map((img, i) => `
                            <img class="thumbnail ${i === 0 ? 'active' : ''}" src="${img}" alt="View ${i+1}">
                        `).join('')}
                    </div>
                ` : ''}
                
                <div class="product-info">
                    <h3 class="product-name">${product.name}</h3>
                    <div class="product-price">
                        RFr ${discountedPrice.toFixed(0)}
                        ${showDiscount ? `<span class="product-original-price">RFr ${product.price.toFixed(0)}</span>` : ''}
                    </div>
                    
                    ${product.description ? `
                        <p class="product-description">${product.description}</p>
                    ` : ''}
                    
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

function updatePagination(totalCount) {
    const totalPages = Math.ceil(totalCount / 12);
    const paginationContainer = document.querySelector('.pagination');
    
    if (!paginationContainer || totalPages <= 1) return;
    
    let html = '';
    
    if (currentPage > 1) {
        html += `<button class="pagination-btn" onclick="loadProducts(${currentPage - 1})">← Previous</button>`;
    }
    
    for (let i = Math.max(1, currentPage - 2); i <= Math.min(totalPages, currentPage + 2); i++) {
        html += `<button class="pagination-btn ${i === currentPage ? 'active' : ''}" onclick="loadProducts(${i})">${i}</button>`;
    }
    
    if (currentPage < totalPages) {
        html += `<button class="pagination-btn" onclick="loadProducts(${currentPage + 1})">Next →</button>`;
    }
    
    paginationContainer.innerHTML = html;
}

function applyFilters() {
    // Collect filters
    currentFilters.categories = Array.from(
        document.querySelectorAll('input[name="category"]:checked')
    ).map(el => el.value);
    
    currentFilters.priceMin = parseFloat(document.getElementById('priceMin')?.value || 0);
    currentFilters.priceMax = parseFloat(document.getElementById('priceMax')?.value || 100000);
    currentFilters.sort = document.getElementById('sortSelect')?.value || 'popular';
    
    // Close sidebar on mobile
    const sidebar = document.querySelector('.sidebar');
    const filterOverlay = document.querySelector('.filter-overlay');
    if (sidebar) sidebar.classList.remove('active');
    if (filterOverlay) filterOverlay.classList.remove('active');
    
    // Reload products
    loadProducts(1);
}

function resetFilters() {
    // Reset checkboxes
    document.querySelectorAll('input[name="category"]').forEach(el => el.checked = false);
    
    // Reset price
    document.getElementById('priceMin').value = 0;
    document.getElementById('priceMax').value = 100000;
    document.getElementById('sortSelect').value = 'popular';
    
    // Reset current filters
    currentFilters = {
        categories: [],
        priceMin: 0,
        priceMax: 100000,
        sort: 'popular'
    };
    
    // Reload
    loadProducts(1);
}
