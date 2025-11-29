/* ===========================
   CART JAVASCRIPT
   =========================== */

// Initialize cart functionality
document.addEventListener('DOMContentLoaded', function() {
    initializeQuantityControls();
    updateCartBadge();
});

// Quantity selector (+ and - buttons)
function initializeQuantityControls() {
    document.addEventListener('click', function(e) {
        // Add to cart button
        if (e.target.classList.contains('btn-add-to-cart')) {
            const productCard = e.target.closest('.product-card');
            const productId = productCard.dataset.productId;
            const price = parseFloat(productCard.dataset.price) || 0;
            const quantityInput = productCard.querySelector('.quantity-input');
            const quantity = parseInt(quantityInput.value) || 1;
            
            console.log('Adding to cart:', { productId, price, quantity });
            
            addToCart(productId, quantity, {}, price);
            
            // Visual feedback
            e.target.classList.add('btn-loading');
            setTimeout(() => {
                e.target.classList.remove('btn-loading');
            }, 1000);
        }
        
        // Quantity increase/decrease
        if (e.target.classList.contains('qty-btn')) {
            const direction = e.target.dataset.action;
            const input = e.target.parentElement.querySelector('.quantity-input') || 
                          e.target.parentElement.querySelector('.qty-input');
            
            // Skip if input not found (e.g., cart.php uses different selectors)
            if (!input) return;
            
            let value = parseInt(input.value) || 1;
            
            if (direction === 'increase') {
                value++;
            } else if (direction === 'decrease' && value > 1) {
                value--;
            }
            
            input.value = value;
            updateLivePrice(input);
        }
    });
}

// Update price based on quantity and modifiers
function updateLivePrice(quantityInput) {
    const productCard = quantityInput.closest('.product-card');
    const basePrice = parseFloat(productCard.dataset.price) || 0;
    const quantity = parseInt(quantityInput.value) || 1;
    
    // Calculate modifiers cost
    let modifiersTotal = 0;
    productCard.querySelectorAll('input[name="modifier"]:checked').forEach(modifier => {
        modifiersTotal += parseFloat(modifier.dataset.price) || 0;
    });
    
    const totalPrice = (basePrice + modifiersTotal) * quantity;
    const priceDisplay = productCard.querySelector('.product-total-price');
    
    if (priceDisplay) {
        priceDisplay.textContent = formatCurrency(totalPrice);
    }
}

// Product modification popup
function openProductModifier(productId, productName, basePrice) {
    // Create modal if doesn't exist
    let modal = document.getElementById('modifierModal');
    
    if (!modal) {
        modal = document.createElement('div');
        modal.id = 'modifierModal';
        modal.className = 'modal';
        modal.innerHTML = `
            <div class="modal-backdrop"></div>
            <div class="modal-content modifier-modal">
                <button class="modal-close">✕</button>
                <h3 id="modifierTitle"></h3>
                <div id="modifierOptions"></div>
                <div class="modifier-price-section">
                    <p>Price: <span id="modifierPrice" class="text-primary">RFr 0</span></p>
                </div>
                <div class="modifier-quantity">
                    <label>Quantity:</label>
                    <div class="quantity-control">
                        <button class="qty-btn" data-action="decrease">−</button>
                        <input type="number" class="quantity-input" value="1" min="1" max="99">
                        <button class="qty-btn" data-action="increase">+</button>
                    </div>
                </div>
                <div class="modifier-actions">
                    <button class="btn btn-outline" id="modifierCancel">Cancel</button>
                    <button class="btn btn-primary" id="modifierSave">Add to Cart</button>
                </div>
            </div>
        `;
        document.body.appendChild(modal);
        
        // Event listeners for modal
        modal.querySelector('.modal-backdrop').addEventListener('click', () => {
            modal.classList.remove('active');
            toggleBodyScroll(false);
        });
        
        modal.querySelector('.modal-close').addEventListener('click', () => {
            modal.classList.remove('active');
            toggleBodyScroll(false);
        });
        
        modal.querySelector('#modifierCancel').addEventListener('click', () => {
            modal.classList.remove('active');
            toggleBodyScroll(false);
        });
        
        modal.querySelector('#modifierSave').addEventListener('click', () => {
            saveModifiedProduct(modal, productId);
        });
    }
    
    // Populate modal
    document.getElementById('modifierTitle').textContent = productName;
    document.getElementById('modifierPrice').textContent = formatCurrency(basePrice);
    
    // Fetch and populate modifiers (would be via API)
    // For now, show empty
    document.getElementById('modifierOptions').innerHTML = '<p>Select options below</p>';
    
    // Show modal
    modal.classList.add('active');
    toggleBodyScroll(true);
}

function saveModifiedProduct(modal, productId) {
    const quantity = parseInt(modal.querySelector('.quantity-input').value) || 1;
    
    // Collect selected modifiers
    const modifiers = {};
    // Implementation would collect from checkboxes
    
    addToCart(productId, quantity, modifiers);
    
    modal.classList.remove('active');
    toggleBodyScroll(false);
}
