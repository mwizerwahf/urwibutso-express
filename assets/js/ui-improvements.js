/* ===========================
   UI/UX IMPROVEMENTS JAVASCRIPT
   Enhanced interactions, notifications, cart functionality
   =========================== */

// ===========================
// TOAST NOTIFICATION SYSTEM
// ===========================

class Toast {
    static show(message, type = 'success', duration = 3000) {
        // Create container if not exists
        let container = document.querySelector('.toast-container');
        if (!container) {
            container = document.createElement('div');
            container.className = 'toast-container';
            document.body.appendChild(container);
        }

        // Create toast element
        const toast = document.createElement('div');
        toast.className = `toast ${type}`;
        
        const icons = {
            success: '✓',
            error: '✕',
            info: 'ℹ'
        };

        toast.innerHTML = `
            <span class="toast-icon">${icons[type]}</span>
            <span>${message}</span>
        `;

        container.appendChild(toast);

        // Auto remove
        setTimeout(() => {
            toast.remove();
        }, duration);
    }

    static success(message) {
        this.show(message, 'success');
    }

    static error(message) {
        this.show(message, 'error');
    }

    static info(message) {
        this.show(message, 'info');
    }
}

// ===========================
// CART MANAGEMENT
// ===========================

class Cart {
    static init() {
        this.loadCart();
        this.updateBadge();
    }

    static loadCart() {
        const cart = localStorage.getItem('cart');
        return cart ? JSON.parse(cart) : [];
    }

    static saveCart(items) {
        localStorage.setItem('cart', JSON.stringify(items));
        this.updateBadge();
    }

    static addItem(productId, productName, price) {
        const cart = this.loadCart();
        const existingItem = cart.find(item => item.id === productId);

        if (existingItem) {
            existingItem.quantity += 1;
        } else {
            cart.push({
                id: productId,
                name: productName,
                price: price,
                quantity: 1,
                addedAt: new Date().toISOString()
            });
        }

        this.saveCart(cart);
        return cart;
    }

    static removeItem(productId) {
        let cart = this.loadCart();
        cart = cart.filter(item => item.id !== productId);
        this.saveCart(cart);
        return cart;
    }

    static updateQuantity(productId, quantity) {
        const cart = this.loadCart();
        const item = cart.find(item => item.id === productId);
        if (item) {
            item.quantity = Math.max(1, quantity);
            this.saveCart(cart);
        }
        return cart;
    }

    static getCartTotal() {
        const cart = this.loadCart();
        return cart.reduce((total, item) => total + (item.price * item.quantity), 0);
    }

    static getCartItemCount() {
        const cart = this.loadCart();
        return cart.reduce((count, item) => count + item.quantity, 0);
    }

    static updateBadge() {
        const badge = document.getElementById('cartBadge');
        if (badge) {
            const count = this.getCartItemCount();
            badge.textContent = count > 0 ? count : '0';
            badge.style.display = count > 0 ? 'flex' : 'none';
        }
    }

    static clear() {
        localStorage.removeItem('cart');
        this.updateBadge();
    }
}

// ===========================
// BUTTON ENHANCEMENTS
// ===========================

class ButtonEnhancer {
    static init() {
        this.enhanceAddToCartButtons();
        this.enhanceLikeButtons();
    }

    static enhanceAddToCartButtons() {
        document.addEventListener('click', function(e) {
            const btn = e.target.closest('.add-to-cart-btn');
            if (!btn) return;

            const productCard = btn.closest('.product-card');
            const productId = btn.dataset.productId;
            const productName = productCard?.querySelector('.product-name')?.textContent || 'Product';
            const priceText = productCard?.querySelector('.product-price')?.textContent || 'RFr 0';
            const price = parseInt(priceText.replace(/\D/g, '')) || 0;

            // Add to cart
            Cart.addItem(productId, productName, price);
            
            // Visual feedback
            const originalText = btn.innerHTML;
            btn.innerHTML = '✓ Added!';
            btn.disabled = true;
            btn.classList.add('loading');

            setTimeout(() => {
                btn.innerHTML = originalText;
                btn.disabled = false;
                btn.classList.remove('loading');
            }, 2000);

            // Show toast
            Toast.success(`${productName} added to cart!`);
        });
    }

    static enhanceLikeButtons() {
        document.addEventListener('click', function(e) {
            const btn = e.target.closest('.product-like-btn');
            if (!btn) return;

            e.preventDefault();
            e.stopPropagation();

            btn.classList.toggle('liked');
            btn.textContent = btn.classList.contains('liked') ? '❤️' : '♡';

            const productId = btn.dataset.productId;
            const isLiked = btn.classList.contains('liked');
            
            // Save to wishlist
            const wishlist = JSON.parse(localStorage.getItem('wishlist') || '[]');
            if (isLiked) {
                if (!wishlist.includes(productId)) {
                    wishlist.push(productId);
                }
                Toast.success('Added to wishlist!');
            } else {
                const index = wishlist.indexOf(productId);
                if (index > -1) {
                    wishlist.splice(index, 1);
                }
                Toast.info('Removed from wishlist');
            }
            localStorage.setItem('wishlist', JSON.stringify(wishlist));
        });
    }
}

// ===========================
// FILTER IMPROVEMENTS
// ===========================

class FilterUI {
    static init() {
        this.setupFilterCollapsibles();
        this.setupFilterDisplay();
    }

    static setupFilterCollapsibles() {
        document.querySelectorAll('.filter-title').forEach(title => {
            title.addEventListener('click', function() {
                this.classList.toggle('collapsed');
                const content = this.nextElementSibling;
                if (content && content.classList.contains('filter-content')) {
                    content.classList.toggle('collapsed');
                }
            });
        });
    }

    static setupFilterDisplay() {
        // Display active filters
        const container = document.getElementById('activeFilters');
        if (!container) return;

        const updateActiveFilters = () => {
            const filters = this.getActiveFilters();
            container.innerHTML = '';

            if (filters.length === 0) {
                container.style.display = 'none';
                return;
            }

            container.style.display = 'flex';
            filters.forEach(filter => {
                const chip = document.createElement('div');
                chip.className = 'filter-chip';
                chip.innerHTML = `
                    ${filter.label}
                    <span class="filter-chip-remove" data-filter="${filter.id}">×</span>
                `;
                container.appendChild(chip);

                chip.querySelector('.filter-chip-remove').addEventListener('click', () => {
                    this.removeFilter(filter.id);
                    updateActiveFilters();
                });
            });
        };

        // Update on filter changes
        document.querySelectorAll('.category-filter-item input, #priceMin, #priceMax, #sortSelect').forEach(el => {
            el.addEventListener('change', updateActiveFilters);
        });

        updateActiveFilters();
    }

    static getActiveFilters() {
        const filters = [];
        
        // Get selected categories
        document.querySelectorAll('.category-filter-item input:checked').forEach(cb => {
            const label = cb.nextElementSibling?.textContent || cb.value;
            filters.push({ id: `cat-${cb.value}`, label: label });
        });

        // Get price range if custom
        const priceMin = document.getElementById('priceMin')?.value;
        const priceMax = document.getElementById('priceMax')?.value;
        if (priceMin && priceMin !== '0') {
            filters.push({ id: 'price-min', label: `Min: RFr ${priceMin}` });
        }
        if (priceMax && priceMax !== '100000') {
            filters.push({ id: 'price-max', label: `Max: RFr ${priceMax}` });
        }

        return filters;
    }

    static removeFilter(filterId) {
        if (filterId.startsWith('cat-')) {
            const category = filterId.replace('cat-', '');
            const checkbox = document.querySelector(`input[value="${category}"]`);
            if (checkbox) checkbox.checked = false;
        }
    }
}

// ===========================
// LOADING ANIMATIONS
// ===========================

class LoadingUI {
    static showSkeletonLoaders(container, count = 4) {
        container.innerHTML = '';
        for (let i = 0; i < count; i++) {
            const skeleton = document.createElement('div');
            skeleton.className = 'product-card skeleton-product-card';
            container.appendChild(skeleton);
        }
    }

    static showSpinner(container) {
        container.innerHTML = '<div class="products-loading"><div class="spinner"></div></div>';
    }
}

// ===========================
// MOBILE MENU ENHANCEMENT
// ===========================

class MobileMenu {
    static init() {
        const toggle = document.getElementById('mobileMenuToggle');
        const menu = document.getElementById('mobileNav');
        
        if (!toggle || !menu) return;

        toggle.addEventListener('click', () => {
            toggle.classList.toggle('active');
            menu.classList.toggle('active');
        });

        // Close menu when clicking links
        menu.querySelectorAll('a').forEach(link => {
            link.addEventListener('click', () => {
                toggle.classList.remove('active');
                menu.classList.remove('active');
            });
        });
    }
}

// ===========================
// SEARCH FUNCTIONALITY
// ===========================

class SearchUI {
    static init() {
        const searchInput = document.getElementById('searchInput');
        const searchBtn = document.getElementById('searchBtn');

        if (!searchInput || !searchBtn) return;

        searchBtn.addEventListener('click', () => this.handleSearch());
        searchInput.addEventListener('keypress', (e) => {
            if (e.key === 'Enter') this.handleSearch();
        });
    }

    static handleSearch() {
        const searchInput = document.getElementById('searchInput');
        const query = searchInput.value.trim();

        if (!query) {
            Toast.error('Please enter a search term');
            return;
        }

        window.location.href = `/urwibutso_exx/search.php?q=${encodeURIComponent(query)}`;
    }
}

// ===========================
// ANIMATIONS & SCROLL EFFECTS
// ===========================

class ScrollAnimations {
    static init() {
        this.observeElements();
        this.setupScrollListener();
    }

    static observeElements() {
        const observer = new IntersectionObserver((entries) => {
            entries.forEach(entry => {
                if (entry.isIntersecting) {
                    entry.target.classList.add('in-view');
                }
            });
        }, { threshold: 0.1 });

        document.querySelectorAll('.category-section, .product-card').forEach(el => {
            observer.observe(el);
        });
    }

    static setupScrollListener() {
        let lastScrollTop = 0;
        const header = document.querySelector('header');

        window.addEventListener('scroll', () => {
            const scrollTop = window.scrollY;
            
            if (header) {
                if (scrollTop > 100) {
                    header.classList.add('scrolled');
                } else {
                    header.classList.remove('scrolled');
                }
            }

            lastScrollTop = scrollTop;
        });
    }
}

// ===========================
// KEYBOARD NAVIGATION
// ===========================

class KeyboardNav {
    static init() {
        document.addEventListener('keydown', (e) => {
            // Search focus (Ctrl/Cmd + K)
            if ((e.ctrlKey || e.metaKey) && e.key === 'k') {
                e.preventDefault();
                const searchInput = document.getElementById('searchInput');
                if (searchInput) searchInput.focus();
            }

            // Escape closes modals
            if (e.key === 'Escape') {
                const modal = document.querySelector('.sidebar.active');
                if (modal) modal.classList.remove('active');
            }
        });
    }
}

// ===========================
// INITIALIZATION
// Run on DOM Ready
// ===========================

document.addEventListener('DOMContentLoaded', function() {
    // Initialize all features
    Cart.init();
    ButtonEnhancer.init();
    FilterUI.init();
    MobileMenu.init();
    SearchUI.init();
    ScrollAnimations.init();
    KeyboardNav.init();

    // Add global error handler
    window.addEventListener('error', function(e) {
        console.error('Global error:', e);
        Toast.error('Something went wrong. Please refresh the page.');
    });
});

// ===========================
// UTILITY FUNCTIONS
// ===========================

// Lazy load images
function lazyLoadImages() {
    if ('IntersectionObserver' in window) {
        const imageObserver = new IntersectionObserver((entries, observer) => {
            entries.forEach(entry => {
                if (entry.isIntersecting) {
                    const img = entry.target;
                    img.src = img.dataset.src || img.src;
                    img.classList.add('loaded');
                    observer.unobserve(img);
                }
            });
        });

        document.querySelectorAll('img[data-src]').forEach(img => {
            imageObserver.observe(img);
        });
    }
}

// Format currency
function formatCurrency(amount) {
    return `RFr ${parseInt(amount).toLocaleString()}`;
}

// Debounce function
function debounce(func, wait) {
    let timeout;
    return function executedFunction(...args) {
        const later = () => {
            clearTimeout(timeout);
            func(...args);
        };
        clearTimeout(timeout);
        timeout = setTimeout(later, wait);
    };
}
