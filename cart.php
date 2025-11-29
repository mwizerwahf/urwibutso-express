<?php
$page_title = "Shopping Cart";
include_once $_SERVER['DOCUMENT_ROOT'] . '/urwibutso_exx/database/config.php';
?>

<?php include $_SERVER['DOCUMENT_ROOT'] . '/urwibutso_exx/includes/header.php'; ?>

<link rel="stylesheet" href="/urwibutso_exx/assets/css/cart.css">

<div class="container">
    <div class="cart-page-container">
        <!-- Cart Items Section -->
        <div class="cart-items-section">
            <div class="cart-items-header">
                <h2 class="cart-items-title">Shopping Cart</h2>
                <button class="clear-cart-btn" id="clearCartBtn">Clear Cart</button>
            </div>

            <div id="cartItemsContainer">
                <!-- Cart items loaded here -->
            </div>

            <div class="mt-lg mb-lg">
                <a href="/urwibutso_exx/products.php" class="btn btn-outline" style="width: 100%;">
                    Continue Shopping
                </a>
            </div>
        </div>

        <!-- Order Summary Sidebar -->
        <aside class="order-summary">
            <h3 class="order-summary-title"
                style="font-size: var(--font-size-lg); font-weight: 700; margin-bottom: var(--spacing-lg);">Order
                Summary</h3>

            <div class="order-summary-row">
                <span class="order-summary-label">Subtotal:</span>
                <span class="order-summary-value" id="subtotalPrice">RFr 0</span>
            </div>

            <div class="order-summary-row">
                <span class="order-summary-label">Discount:</span>
                <span class="order-summary-value" id="discountPrice">RFr 0</span>
            </div>

            <div class="order-summary-row">
                <span class="order-summary-label">Tax:</span>
                <span class="order-summary-value" id="taxPrice">RFr 0</span>
            </div>

            <div class="order-summary-row total">
                <span>Total:</span>
                <span id="totalPrice">RFr 0</span>
            </div>

            <!-- Promo Code -->
            <div class="promo-code-section">
                <p style="font-size: var(--font-size-sm); margin-bottom: var(--spacing-md);">Have a promo code?</p>
                <div class="promo-code-input-group">
                    <input type="text" class="promo-code-input" id="promoCodeInput" placeholder="Enter code">
                    <button class="promo-code-btn" id="applyPromoBtn">Apply</button>
                </div>
                <div id="promoMessage" style="font-size: var(--font-size-sm); margin-top: var(--spacing-md);"></div>
            </div>

            <!-- Checkout -->
            <div class="checkout-section">
                <button class="btn btn-primary btn-lg" id="checkoutBtn" onclick="goToCheckout()">
                    Proceed to Checkout
                </button>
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

        if (cart.length === 0) {
            container.innerHTML = `
            <div class="empty-cart">
                <div class="empty-cart-icon">🛒</div>
                <p class="empty-cart-message">Your cart is empty</p>
                <a href="/urwibutso_exx/products.php" class="btn btn-primary">Start Shopping</a>
            </div>
        `;
            document.getElementById('checkoutBtn').disabled = true;
            return;
        }

        let html = '';
        let subtotal = 0;

        cart.forEach((item, index) => {
            // Fetch product details (in real scenario, would be done via API)
            const itemTotal = item.price * item.quantity;
            subtotal += itemTotal;

            html += `
            <div class="cart-item">
                <img src="/urwibutso_exx/assets/images/placeholder.svg" alt="Product" class="cart-item-image">
                <div class="cart-item-details">
                    <div class="cart-item-name">Product ${item.productId}</div>
                    <div class="cart-item-price">RFr ${item.price}</div>
                    ${Object.keys(item.modifiers).length > 0 ? `
                        <div class="cart-item-modifiers">
                            ${Object.entries(item.modifiers).map(([key, val]) =>
                `<span class="modifier-badge">${key}: ${val}</span>`
            ).join('')}
                        </div>
                    ` : ''}
                </div>
                <div class="cart-item-actions">
                    <div class="cart-item-quantity">
                        <button onclick="updateQuantity(${index}, -1)">−</button>
                        <input type="number" value="${item.quantity}" readonly>
                        <button onclick="updateQuantity(${index}, 1)">+</button>
                    </div>
                    <div class="cart-item-total">RFr ${itemTotal}</div>
                    <button class="cart-item-remove" onclick="removeItem(${index})" title="Remove item">✕</button>
                </div>
            </div>
        `;
        });

        container.innerHTML = html;
        updatePrices(subtotal);
        document.getElementById('checkoutBtn').disabled = false;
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