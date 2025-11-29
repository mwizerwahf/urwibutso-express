/* ===========================
   HOMEPAGE JAVASCRIPT
   =========================== */

document.addEventListener('DOMContentLoaded', function() {
    initializeHeroSlider();
    loadCategoryProducts();
    lazyLoadImages();
});

// Load products by category
async function loadCategoryProducts() {
    const categories = [
        { id: 'breakfast', name: 'Breakfast' },
        { id: 'snacks', name: 'Snacks' },
        { id: 'beverages', name: 'Beverages' }
    ];
    
    for (const category of categories) {
        try {
            const response = await fetch(`/urwibutso_exx/api/get_products.php?category=${category.id}&limit=6`);
            const data = await response.json();
            
            if (data.success && Array.isArray(data.products)) {
                renderProducts(category.id, data.products);
            }
        } catch (error) {
            console.error(`Error loading ${category.id} products:`, error);
        }
    }
    
    // Load popular products
    try {
        const response = await fetch('/urwibutso_exx/api/get_products.php?limit=6&sort=popular');
        const data = await response.json();
        
        if (data.success && Array.isArray(data.products)) {
            renderProducts('popular', data.products);
        }
    } catch (error) {
        console.error('Error loading popular products:', error);
    }
}

// Render products in grid
function renderProducts(categoryId, products) {
    const container = document.getElementById(categoryId + 'Products');
    if (!container) return;
    
    container.innerHTML = '';
    
    if (products.length === 0) {
        container.innerHTML = '<p style="grid-column: 1/-1; text-align: center; color: var(--gray-dark);">No products available</p>';
        return;
    }
    
    products.forEach(product => {
        const card = createProductCard(product);
        container.appendChild(card);
    });
}

// Create product card element
function createProductCard(product) {
    const card = document.createElement('div');
    card.className = 'product-card';
    card.dataset.productId = product.id;
    card.dataset.price = product.price;
    card.dataset.name = product.name;
    
    const imageUrl = product.primary_image || product.image_url || '/urwibutso_exx/assets/images/placeholder.svg';
    const hasDiscount = product.discount_percentage > 0;
    const discountedPrice = product.calculated_price || product.price;
    
    card.innerHTML = `
        <div class="product-image-container">
            ${hasDiscount ? `<span class="discount-badge">-${product.discount_percentage}%</span>` : ''}
            <button class="product-like-btn" data-product-id="${product.id}">♡</button>
            <img src="${imageUrl}" alt="${product.name}" class="product-image" loading="lazy">
        </div>
        <div class="product-info">
            <div class="product-category">${product.category || 'Product'}</div>
            <h3 class="product-name">${product.name}</h3>
            <div class="product-rating">
                <span class="rating-stars">★★★★★</span>
                <span class="rating-count">(${Math.floor(Math.random() * 300) + 50})</span>
            </div>
            <div class="product-price-section">
                <span class="product-price">RFr ${parseInt(discountedPrice).toLocaleString()}</span>
                ${hasDiscount ? `<span class="product-original-price">RFr ${parseInt(product.price).toLocaleString()}</span>` : ''}
                ${hasDiscount ? `<span class="product-savings">Save RFr ${parseInt(product.price - discountedPrice).toLocaleString()}</span>` : ''}
            </div>
            <button class="add-to-cart-btn" data-product-id="${product.id}">🛒 Add to Cart</button>
        </div>
    `;
    
    // Attach event listeners
    const likeBtn = card.querySelector('.product-like-btn');
    if (likeBtn) {
        likeBtn.addEventListener('click', function(e) {
            e.preventDefault();
            e.stopPropagation();
            this.classList.toggle('liked');
            this.textContent = this.classList.contains('liked') ? '❤️' : '♡';
        });
    }
    
    const cartBtn = card.querySelector('.add-to-cart-btn');
    if (cartBtn) {
        cartBtn.addEventListener('click', function(e) {
            e.preventDefault();
            const originalText = this.innerHTML;
            this.innerHTML = '✓ Added!';
            this.disabled = true;
            setTimeout(() => {
                this.innerHTML = originalText;
                this.disabled = false;
            }, 2000);
        });
    }
    
    return card;
}

// Hero Slider
function initializeHeroSlider() {
    const slides = document.querySelectorAll('.hero-slide');
    const indicators = document.querySelectorAll('.hero-indicator');
    
    if (slides.length === 0) return;
    
    let currentSlide = 0;
    const slideInterval = 5000; // 5 seconds
    
    function showSlide(index) {
        slides.forEach(slide => slide.classList.remove('active'));
        indicators.forEach(indicator => indicator.classList.remove('active'));
        
        slides[index].classList.add('active');
        indicators[index].classList.add('active');
    }
    
    function nextSlide() {
        currentSlide = (currentSlide + 1) % slides.length;
        showSlide(currentSlide);
    }
    
    // Auto-rotate slides
    setInterval(nextSlide, slideInterval);
    
    // Indicator click
    indicators.forEach((indicator, index) => {
        indicator.addEventListener('click', () => {
            currentSlide = index;
            showSlide(currentSlide);
        });
    });
    
    // Show first slide
    showSlide(0);
}
