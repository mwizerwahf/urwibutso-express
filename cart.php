<?php
$page_title = "Shopping Cart";
include_once $_SERVER['DOCUMENT_ROOT'] . '/urwibutso_exx/database/config.php';
?>

<?php include $_SERVER['DOCUMENT_ROOT'] . '/urwibutso_exx/includes/header.php'; ?>

<link rel="stylesheet" href="/urwibutso_exx/assets/css/cart.css">

<div class="container">
    <!-- Page Header -->
    <div class="cart-page-header">
        <div>
            <h1 class="cart-page-title">Your Cart</h1>
            <p class="cart-page-subtitle" id="cartItemCount">0 items</p>
        </div>
        <button class="cart-header-clear" id="clearCartBtn" title="Clear all items">
            <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                <polyline points="3 6 5 6 21 6"></polyline>
                <path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2"></path>
                <line x1="10" y1="11" x2="10" y2="17"></line>
                <line x1="14" y1="11" x2="14" y2="17"></line>
            </svg>
            Clear Cart
        </button>
    </div>

    <div class="cart-page-container">
        <!-- Cart Items Section -->
        <div class="cart-items-section">
            <div id="cartItemsContainer" class="cart-items-list">
                <!-- Cart items loaded here -->
            </div>

            <div class="cart-continue-shopping">
                <a href="/urwibutso_exx/products.php" class="btn btn-outline btn-lg">
                    ← Continue Shopping
                </a>
            </div>
        </div>

        <!-- Order Summary Sidebar -->
        <aside class="order-summary-card">
            <div class="summary-header">
                <h3>Order Summary</h3>
                <div class="summary-badge" id="itemBadge">0</div>
            </div>

            <!-- Pricing Breakdown -->
            <div class="summary-breakdown">
                <div class="summary-row">
                    <span class="summary-label">Subtotal</span>
                    <span class="summary-value" id="subtotalPrice">RFr 0</span>
                </div>

                <div class="summary-row">
                    <span class="summary-label">Discount</span>
                    <span class="summary-value discount" id="discountPrice">-RFr 0</span>
                </div>

                <div class="summary-row">
                    <span class="summary-label">Tax (18%)</span>
                    <span class="summary-value" id="taxPrice">RFr 0</span>
                </div>

                <div class="summary-row total-row">
                    <span class="total-label">Total</span>
                    <span class="total-value" id="totalPrice">RFr 0</span>
                </div>
            </div>

            <!-- Promo Code Section -->
            <div class="promo-section">
                <div class="promo-input-group">
                    <input type="text" class="promo-input" id="promoCodeInput" placeholder="Promo code">
                    <button class="promo-apply-btn" id="applyPromoBtn">Apply</button>
                </div>
                <div id="promoMessage" class="promo-message"></div>
            </div>

            <!-- Checkout Button -->
            <button class="btn btn-primary btn-lg cart-checkout-btn" id="checkoutBtn" onclick="goToCheckout()">
                Proceed to Checkout
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                    <polyline points="9 18 15 12 9 6"></polyline>
                </svg>
            </button>

            <!-- Trust Badges -->
            <div class="trust-badges">
                <div class="badge">
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                        <path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"></path>
                    </svg>
                    Secure Payment
                </div>
                <div class="badge">
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                        <circle cx="12" cy="12" r="10"></circle>
                        <polyline points="12 6 12 12 16 14"></polyline>
                    </svg>
                    Fast Delivery
                </div>
            </div>
        </aside>
    </div>
</div>

<!-- Confirmation Modal -->
<div class="modal" id="clearCartModal">
    <div class="modal-backdrop"></div>
    <div class="modal-content" style="padding: var(--spacing-lg);">
        <button class="modal-close">✕</button>
        <h3>Clear Cart?</h3>
        <p>Are you sure you want to remove all items from your cart?</p>
        <div style="display: flex; gap: var(--spacing-md); margin-top: var(--spacing-lg);">
            <button class="btn btn-outline" style="flex: 1;" onclick="closeModal('clearCartModal')">Cancel</button>
            <button class="btn btn-primary" style="flex: 1;" onclick="confirmClearCart()">Clear</button>
        </div>
    </div>
</div>

<script>
    document.addEventListener('DOMContentLoaded', function () {
        updateCartDisplay();

        // Clear cart button
        document.getElementById('clearCartBtn').addEventListener('click', function () {
            document.getElementById('clearCartModal').classList.add('active');
        });

        // Close modal
        document.querySelectorAll('.modal-close').forEach(btn => {
            btn.addEventListener('click', function () {
                this.closest('.modal').classList.remove('active');
            });
        });

        // Apply promo code
        document.getElementById('applyPromoBtn').addEventListener('click', applyPromoCode);
    });

    function updateCartDisplay() {
        const cart = getCartItems();
        const container = document.getElementById('cartItemsContainer');

        console.log('Cart items:', cart);

        if (cart.length === 0) {
            container.innerHTML = `
                <div class="empty-cart-state">
                    <div class="empty-cart-icon">🛒</div>
                    <h3>Your cart is empty</h3>
                    <p>Add items from our menu to get started!</p>
                    <a href="/urwibutso_exx/products.php" class="btn btn-primary">Browse Products</a>
                </div>
            `;
            document.getElementById('checkoutBtn').disabled = true;
            document.getElementById('cartItemCount').textContent = '0 items';
            document.getElementById('itemBadge').textContent = '0';
            return;
        }

        let html = '';
        let subtotal = 0;

        cart.forEach((item, index) => {
            const price = item.price || 0;
            const itemTotal = price * item.quantity;
            subtotal += itemTotal;
            const displayPrice = (price * item.quantity).toLocaleString();

            html += `
                <div class="cart-item-card" data-index="${index}">
                    <div class="item-image-wrapper">
                        <img src="/urwibutso_exx/assets/images/placeholder.svg" alt="Product ${item.productId}" class="item-image">
                    </div>
                    
                    <div class="item-content">
                        <div class="item-header">
                            <h4 class="item-name">Product ${item.productId}</h4>
                            <button class="item-remove-btn" onclick="removeItem(${index})" title="Remove item" type="button">
                                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                                    <line x1="18" y1="6" x2="6" y2="18"></line><line x1="6" y1="6" x2="18" y2="18"></line>
                                </svg>
                            </button>
                        </div>
                        
                        ${Object.keys(item.modifiers).length > 0 ? `
                            <div class="item-modifiers">
                                ${Object.entries(item.modifiers).map(([key, val]) => 
                                    `<span class="modifier-tag">${key}: ${val}</span>`
                                ).join('')}
                            </div>
                        ` : ''}
                        
                        <div class="item-footer">
                            <div class="item-price-section">
                                <span class="item-unit-price">RFr ${price.toLocaleString()}</span>
                                <span class="item-total-price">RFr ${displayPrice}</span>
                            </div>
                            
                            <div class="quantity-control">
                                <button class="qty-btn qty-minus" onclick="updateQuantity(${index}, -1)" type="button">−</button>
                                <input type="number" class="qty-input" value="${item.quantity}" readonly>
                                <button class="qty-btn qty-plus" onclick="updateQuantity(${index}, 1)" type="button">+</button>
                            </div>
                        </div>
                    </div>
                </div>
            `;
        });

        container.innerHTML = html;
        updatePrices(subtotal);
        document.getElementById('checkoutBtn').disabled = false;
        document.getElementById('cartItemCount').textContent = `${cart.length} item${cart.length !== 1 ? 's' : ''}`;
        document.getElementById('itemBadge').textContent = cart.length;
    }

    function updateQuantity(index, change) {
        const cart = getCartItems();
        if (cart[index]) {
            cart[index].quantity = Math.max(1, cart[index].quantity + change);
            saveCartItems(cart);
            updateCartDisplay();
        }
    }

    function removeItem(index) {
        const cart = getCartItems();
        cart.splice(index, 1);
        saveCartItems(cart);
        updateCartDisplay();
    }

    function confirmClearCart() {
        clearCart();
        updateCartDisplay();
        closeModal('clearCartModal');
    }

    function closeModal(id) {
        document.getElementById(id).classList.remove('active');
    }

    function updatePrices(subtotal) {
        const tax = Math.round(subtotal * 0.18); // 18% tax
        const discount = 0; // Calculate from promo if exists
        const total = subtotal + tax - discount;

        document.getElementById('subtotalPrice').textContent = `RFr ${Math.round(subtotal)}`;
        document.getElementById('discountPrice').textContent = `RFr ${discount}`;
        document.getElementById('taxPrice').textContent = `RFr ${tax}`;
        document.getElementById('totalPrice').textContent = `RFr ${Math.round(total)}`;
    }

    function applyPromoCode() {
        const code = document.getElementById('promoCodeInput').value.trim();
        const messageEl = document.getElementById('promoMessage');

        if (!code) {
            messageEl.textContent = 'Please enter a promo code';
            messageEl.style.color = 'var(--error)';
            return;
        }

        // Simulate promo code validation
        if (code.toUpperCase() === 'SAVE10') {
            messageEl.textContent = '✓ Promo code applied! You saved 10%';
            messageEl.style.color = 'var(--success)';
        } else {
            messageEl.textContent = '✗ Invalid promo code';
            messageEl.style.color = 'var(--error)';
        }
    }

    function goToCheckout() {
        const cart = getCartItems();
        if (cart.length === 0) {
            showNotification('Your cart is empty', 'error');
            return;
        }
        window.location.href = '/urwibutso_exx/checkout.php';
    }
</script>

<?php include $_SERVER['DOCUMENT_ROOT'] . '/urwibutso_exx/includes/footer.php'; ?>