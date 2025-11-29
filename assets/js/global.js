/* ===========================
   GLOBAL JAVASCRIPT
   =========================== */

document.addEventListener('DOMContentLoaded', function() {
    initializeHeader();
    initializeNavigation();
    updateCartBadge();
});

// Header scroll effect
function initializeHeader() {
    const header = document.querySelector('.header');
    let lastScrollTop = 0;
    
    window.addEventListener('scroll', function() {
        const scrollTop = window.pageYOffset || document.documentElement.scrollTop;
        
        if (scrollTop > 50) {
            header.classList.add('scrolled');
        } else {
            header.classList.remove('scrolled');
        }
        
        lastScrollTop = scrollTop <= 0 ? 0 : scrollTop;
    });
}

// Mobile Navigation
function initializeNavigation() {
    const mobileMenuToggle = document.getElementById('mobileMenuToggle');
    const mobileNav = document.getElementById('mobileNav');
    const mobileNavLinks = document.querySelectorAll('.mobile-nav-link');
    const mobileNavDropdownToggles = document.querySelectorAll('.mobile-nav-dropdown-toggle');
    
    // Toggle mobile menu
    if (mobileMenuToggle) {
        mobileMenuToggle.addEventListener('click', function() {
            this.classList.toggle('active');
            mobileNav.classList.toggle('active');
        });
    }
    
    // Close menu when clicking on a link
    mobileNavLinks.forEach(link => {
        link.addEventListener('click', function(e) {
            if (!this.classList.contains('mobile-nav-dropdown-toggle')) {
                mobileMenuToggle.classList.remove('active');
                mobileNav.classList.remove('active');
            }
        });
    });
    
    // Handle dropdown toggles
    mobileNavDropdownToggles.forEach(toggle => {
        toggle.addEventListener('click', function(e) {
            e.preventDefault();
            const dropdownId = this.getAttribute('data-toggle');
            const dropdown = document.getElementById(dropdownId);
            
            if (dropdown) {
                dropdown.classList.toggle('hidden');
                this.classList.toggle('active');
            }
        });
    });
}

// Update cart badge
function updateCartBadge() {
    const cartItems = getCartItems();
    const badge = document.getElementById('cartBadge');
    if (badge) {
        const count = cartItems.reduce((sum, item) => sum + item.quantity, 0);
        badge.textContent = count;
    }
}

// Cart management functions
function getCartItems() {
    const cart = localStorage.getItem('urwibutso_cart');
    return cart ? JSON.parse(cart) : [];
}

function saveCartItems(items) {
    localStorage.setItem('urwibutso_cart', JSON.stringify(items));
    updateCartBadge();
}

function addToCart(productId, quantity = 1, modifiers = {}, price = 0) {
    let cart = getCartItems();
    const existingItem = cart.find(item => 
        item.productId === productId && 
        JSON.stringify(item.modifiers) === JSON.stringify(modifiers)
    );
    
    if (existingItem) {
        existingItem.quantity += quantity;
    } else {
        cart.push({
            productId,
            quantity,
            modifiers,
            price: price || 0
        });
    }
    
    saveCartItems(cart);
    showNotification('Added to cart!', 'success');
}

function removeFromCart(productId, modifiers = {}) {
    let cart = getCartItems();
    cart = cart.filter(item => 
        !(item.productId === productId && 
          JSON.stringify(item.modifiers) === JSON.stringify(modifiers))
    );
    saveCartItems(cart);
}

function updateCartItem(productId, quantity, modifiers = {}) {
    let cart = getCartItems();
    const item = cart.find(item => 
        item.productId === productId && 
        JSON.stringify(item.modifiers) === JSON.stringify(modifiers)
    );
    
    if (item) {
        if (quantity > 0) {
            item.quantity = quantity;
        } else {
            removeFromCart(productId, modifiers);
        }
    }
    
    saveCartItems(cart);
}

function clearCart() {
    localStorage.removeItem('urwibutso_cart');
    updateCartBadge();
}

// Notification system
function showNotification(message, type = 'info') {
    // Create notification element
    const notification = document.createElement('div');
    notification.className = `notification notification-${type} animate-fade`;
    notification.textContent = message;
    
    // Add to page
    document.body.appendChild(notification);
    
    // Add styles if not already present
    if (!document.getElementById('notificationStyles')) {
        const style = document.createElement('style');
        style.id = 'notificationStyles';
        style.textContent = `
            .notification {
                position: fixed;
                bottom: 20px;
                right: 20px;
                max-width: 300px;
                padding: 12px 16px;
                border-radius: 8px;
                font-weight: 500;
                z-index: 9999;
                animation: slideInRight 0.3s ease-out;
            }
            
            .notification-info {
                background-color: #3498DB;
                color: white;
            }
            
            .notification-success {
                background-color: #27AE60;
                color: white;
            }
            
            .notification-error {
                background-color: #E74C3C;
                color: white;
            }
            
            .notification-warning {
                background-color: #F39C12;
                color: white;
            }
        `;
        document.head.appendChild(style);
    }
    
    // Remove after 3 seconds
    setTimeout(() => {
        notification.style.animation = 'slideOutRight 0.3s ease-out forwards';
        setTimeout(() => notification.remove(), 300);
    }, 3000);
}

// Input validation helpers
function validateEmail(email) {
    const re = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    return re.test(email);
}

function validatePhone(phone) {
    const re = /^[\d\s\-\+\(\)]{10,}$/;
    return re.test(phone);
}

function validatePlateNumber(plate) {
    // Basic validation for format like "RAD 123 B" or "RAD123B"
    const re = /^[A-Z]{2,3}\s?\d{3}\s?[A-Z]$/i;
    return re.test(plate.trim().toUpperCase());
}

// Format currency
function formatCurrency(amount) {
    return new Intl.NumberFormat('en-US', {
        style: 'currency',
        currency: 'RWF'
    }).format(amount).replace('RWF', 'RFr').trim();
}

// Format date
function formatDate(date) {
    return new Date(date).toLocaleDateString('en-US', {
        year: 'numeric',
        month: 'short',
        day: 'numeric'
    });
}

// Lazy load images
function lazyLoadImages() {
    const images = document.querySelectorAll('img[data-src]');
    
    if ('IntersectionObserver' in window) {
        const imageObserver = new IntersectionObserver((entries, observer) => {
            entries.forEach(entry => {
                if (entry.isIntersecting) {
                    const img = entry.target;
                    img.src = img.dataset.src;
                    img.removeAttribute('data-src');
                    observer.unobserve(img);
                }
            });
        });
        
        images.forEach(img => imageObserver.observe(img));
    } else {
        images.forEach(img => {
            img.src = img.dataset.src;
            img.removeAttribute('data-src');
        });
    }
}

// Close all modals
function closeAllModals() {
    document.querySelectorAll('.modal.active').forEach(modal => {
        modal.classList.remove('active');
    });
}

// Add modal to page on first use
document.addEventListener('click', function(e) {
    if (e.target.classList.contains('modal-close')) {
        const modal = e.target.closest('.modal');
        if (modal) {
            modal.classList.remove('active');
        }
    }
    
    if (e.target.classList.contains('modal-backdrop')) {
        e.target.closest('.modal').classList.remove('active');
    }
});

// Prevent body scroll when modal is open
function toggleBodyScroll(disabled) {
    if (disabled) {
        document.body.style.overflow = 'hidden';
    } else {
        document.body.style.overflow = '';
    }
}

// Debounce function for search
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
