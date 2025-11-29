/* ===========================
   CHECKOUT JAVASCRIPT
   =========================== */

let currentCheckoutStep = 'details';
let orderData = {
    firstName: '',
    lastName: '',
    phoneNumber: '',
    email: '',
    plateNumber: '',
    direction: '',
    estimatedArrival: '',
    paymentMethod: '',
    items: [],
    subtotal: 0,
    tax: 0,
    total: 0
};

document.addEventListener('DOMContentLoaded', function() {
    initializeCheckout();
    loadOrderSummary();
    restoreFormData();
    
    // Close modals
    document.querySelectorAll('.modal-close').forEach(btn => {
        btn.addEventListener('click', function() {
            this.closest('.modal').classList.remove('active');
        });
    });
    
    // Modal backdrop
    document.querySelectorAll('.modal-backdrop').forEach(backdrop => {
        backdrop.addEventListener('click', function() {
            this.closest('.modal').classList.remove('active');
        });
    });
    
    // Save form data on input changes
    document.querySelectorAll('input, select, textarea').forEach(field => {
        field.addEventListener('change', saveFormData);
        field.addEventListener('input', saveFormData);
    });
});

// Save form data to localStorage
function saveFormData() {
    const formData = {
        firstName: document.getElementById('firstName')?.value || '',
        lastName: document.getElementById('lastName')?.value || '',
        phoneNumber: document.getElementById('phoneNumber')?.value || '',
        email: document.getElementById('email')?.value || '',
        plateNumber: document.getElementById('plateNumber')?.value || '',
        direction: document.getElementById('direction')?.value || '',
        estimatedArrival: document.getElementById('estimatedArrival')?.value || '',
        paymentMethod: document.querySelector('input[name="paymentMethod"]:checked')?.value || ''
    };
    localStorage.setItem('checkoutFormData', JSON.stringify(formData));
}

// Restore form data from localStorage
function restoreFormData() {
    const savedData = localStorage.getItem('checkoutFormData');
    if (!savedData) return;
    
    try {
        const formData = JSON.parse(savedData);
        
        if (formData.firstName && document.getElementById('firstName')) {
            document.getElementById('firstName').value = formData.firstName;
            orderData.firstName = formData.firstName;
        }
        if (formData.lastName && document.getElementById('lastName')) {
            document.getElementById('lastName').value = formData.lastName;
            orderData.lastName = formData.lastName;
        }
        if (formData.phoneNumber && document.getElementById('phoneNumber')) {
            document.getElementById('phoneNumber').value = formData.phoneNumber;
            orderData.phoneNumber = formData.phoneNumber;
        }
        if (formData.email && document.getElementById('email')) {
            document.getElementById('email').value = formData.email;
            orderData.email = formData.email;
        }
        if (formData.plateNumber && document.getElementById('plateNumber')) {
            document.getElementById('plateNumber').value = formData.plateNumber;
            orderData.plateNumber = formData.plateNumber;
        }
        if (formData.direction && document.getElementById('direction')) {
            document.getElementById('direction').value = formData.direction;
            orderData.direction = formData.direction;
        }
        if (formData.estimatedArrival && document.getElementById('estimatedArrival')) {
            document.getElementById('estimatedArrival').value = formData.estimatedArrival;
            orderData.estimatedArrival = formData.estimatedArrival;
        }
        if (formData.paymentMethod) {
            const paymentInput = document.querySelector(`input[value="${formData.paymentMethod}"]`);
            if (paymentInput) {
                paymentInput.checked = true;
                selectPaymentMethod(formData.paymentMethod);
            }
        }
    } catch (e) {
        console.error('Error restoring form data:', e);
    }
}

function initializeCheckout() {
    // Set up payment method buttons
    document.querySelectorAll('.payment-method-btn').forEach(btn => {
        btn.addEventListener('click', function(e) {
            e.preventDefault();
            const input = this.previousElementSibling;
            input.checked = true;
            selectPaymentMethod(input.value);
        });
    });
}

function loadOrderSummary() {
    const cart = getCartItems();
    orderData.items = cart;
    
    let subtotal = 0;
    let html = '';
    
    cart.forEach(item => {
        const itemTotal = item.price * item.quantity;
        subtotal += itemTotal;
        
        html += `
            <div class="order-item-summary">
                <div>
                    <div class="order-item-name">Product ${item.productId}</div>
                    <span class="order-item-qty">× ${item.quantity}</span>
                </div>
                <div class="order-item-price">RFr ${itemTotal}</div>
            </div>
        `;
    });
    
    const tax = Math.round(subtotal * 0.18);
    const total = subtotal + tax;
    
    orderData.subtotal = subtotal;
    orderData.tax = tax;
    orderData.total = total;
    
    document.getElementById('orderItemsSummary').innerHTML = html;
    document.getElementById('summarySubtotal').textContent = `RFr ${Math.round(subtotal)}`;
    document.getElementById('summaryTax').textContent = `RFr ${tax}`;
    document.getElementById('summaryTotal').textContent = `RFr ${Math.round(total)}`;
}

function goToPayment() {
    // Validate details
    const firstName = document.getElementById('firstName').value.trim();
    const lastName = document.getElementById('lastName').value.trim();
    const phoneNumber = document.getElementById('phoneNumber').value.trim();
    const plateNumber = document.getElementById('plateNumber').value.trim();
    const direction = document.getElementById('direction').value;
    
    if (!firstName || !lastName || !phoneNumber || !plateNumber || !direction) {
        showNotification('Please fill in all required fields', 'error');
        return;
    }
    
    if (!validatePhone(phoneNumber)) {
        showNotification('Please enter a valid phone number', 'error');
        return;
    }
    
    if (!validatePlateNumber(plateNumber)) {
        showNotification('Please enter a valid plate number (e.g., RAD 123 B)', 'error');
        return;
    }
    
    // Save details
    orderData.firstName = firstName;
    orderData.lastName = lastName;
    orderData.phoneNumber = phoneNumber;
    orderData.email = document.getElementById('email').value.trim();
    orderData.plateNumber = plateNumber.toUpperCase();
    orderData.direction = direction;
    orderData.estimatedArrival = document.getElementById('estimatedArrival').value;
    
    // Switch to payment step
    switchCheckoutStep('payment');
}

function selectPaymentMethod(method) {
    // Hide all payment fields
    document.querySelectorAll('.payment-fields').forEach(fields => {
        fields.classList.remove('active');
    });
    
    // Show selected payment fields
    document.getElementById(method + '_fields').classList.add('active');
    
    // Update button styles
    document.querySelectorAll('.payment-method-btn').forEach(btn => {
        btn.classList.remove('active');
    });
    
    document.querySelector(`input[value="${method}"]`).nextElementSibling.classList.add('active');
    
    // Update payment amount displays
    const formattedAmount = `RFr ${Math.round(orderData.total).toLocaleString()}`;
    const mtnAmountEl = document.getElementById('mtn_amount');
    const airtelAmountEl = document.getElementById('airtel_amount');
    
    if (mtnAmountEl) mtnAmountEl.textContent = formattedAmount;
    if (airtelAmountEl) airtelAmountEl.textContent = formattedAmount;
    
    orderData.paymentMethod = method;
}

function goToConfirmation() {
    const paymentMethod = document.querySelector('input[name="paymentMethod"]:checked');
    
    if (!paymentMethod) {
        showNotification('Please select a payment method', 'error');
        return;
    }
    
    // TODO: Validate payment fields based on method
    
    // Build confirmation display
    const confirmName = `${orderData.firstName} ${orderData.lastName}`;
    const confirmPhone = orderData.phoneNumber;
    const confirmPlate = orderData.plateNumber;
    const paymentMethodNames = {
        'mtn_momo': 'MTN MoMo',
        'airtel_money': 'Airtel Money',
        'card': 'Credit/Debit Card',
        'cash': 'Cash at Delivery'
    };
    
    // Fill confirmation modal
    document.getElementById('confirmName').textContent = confirmName;
    document.getElementById('confirmPhone').textContent = confirmPhone;
    document.getElementById('confirmPlate').textContent = confirmPlate;
    document.getElementById('confirmPayment').textContent = paymentMethodNames[orderData.paymentMethod];
    
    // Fill items list
    let itemsHtml = '';
    orderData.items.forEach(item => {
        const itemTotal = item.price * item.quantity;
        itemsHtml += `
            <div class="confirmation-item-line">
                <span>Product ${item.productId} × ${item.quantity}</span>
                <span>RFr ${itemTotal}</span>
            </div>
        `;
    });
    document.getElementById('confirmItemsList').innerHTML = itemsHtml;
    document.getElementById('confirmTotal').textContent = `RFr ${Math.round(orderData.total)}`;
    
    // Show confirmation modal
    document.getElementById('confirmationModal').classList.add('active');
}

function proceedToPayment() {
    document.getElementById('confirmationModal').classList.remove('active');
    switchCheckoutStep('confirmation');
    
    // Hide the "Pay Now" button and show success message
    const payNowButton = document.querySelector('.confirmation-actions .btn-primary');
    const cancelButton = document.querySelector('.confirmation-actions .btn-outline');
    
    if (payNowButton) {
        payNowButton.style.display = 'none';
    }
    if (cancelButton) {
        cancelButton.style.display = 'none';
    }
    
    // Show confirmation section
    const confirmationDetails = `
        <div class="confirmation-items">
            <div class="confirmation-items-title">Order Details</div>
            <div class="confirmation-detail">
                <span style="color: var(--gray-dark);">Name:</span>
                <strong>${orderData.firstName} ${orderData.lastName}</strong>
            </div>
            <div class="confirmation-detail">
                <span style="color: var(--gray-dark);">Phone:</span>
                <strong>${orderData.phoneNumber}</strong>
            </div>
            <div class="confirmation-detail">
                <span style="color: var(--gray-dark);">Plate Number:</span>
                <strong>${orderData.plateNumber}</strong>
            </div>
            <div class="confirmation-detail">
                <span style="color: var(--gray-dark);">Payment Method:</span>
                <strong>${getPaymentMethodName()}</strong>
            </div>
        </div>
    `;
    
    document.getElementById('confirmationDetails').innerHTML = confirmationDetails;
    
    // Show success notification
    showNotification('Order confirmed successfully!', 'success');
}

function getPaymentMethodName() {
    const names = {
        'mtn_momo': 'MTN MoMo',
        'airtel_money': 'Airtel Money',
        'card': 'Credit/Debit Card'
    };
    return names[orderData.paymentMethod] || 'Unknown';
}

function completePayment() {
    // Show processing screen
    document.getElementById('confirmationSection').style.display = 'none';
    document.getElementById('processingSection').style.display = 'block';
    
    // Simulate payment processing
    setTimeout(() => {
        // In a real app, this would make an API call to process the payment
        processPayment();
    }, 2000);
}

function processPayment() {
    // Generate order ID
    const orderId = generateOrderId();
    
    // Save order to localStorage (for demo)
    // In production, this would be saved to the database
    const order = {
        id: orderId,
        ...orderData,
        createdAt: new Date().toISOString()
    };
    
    localStorage.setItem('lastOrder', JSON.stringify(order));
    
    // Clear cart
    clearCart();
    
    // Show success screen
    document.getElementById('processingSection').style.display = 'none';
    document.getElementById('successSection').style.display = 'block';
    document.getElementById('orderNumberDisplay').textContent = `Order #${orderId}`;
    
    // Update step indicator
    switchCheckoutStep('confirmation', true);
}

function generateOrderId() {
    const name = orderData.firstName.substring(0, 3).toUpperCase();
    const date = new Date().toISOString().slice(0, 10).replace(/-/g, '');
    const random = Math.floor(Math.random() * 1000).toString().padStart(3, '0');
    return `${name}${date}${random}`;
}

function goToDetails() {
    switchCheckoutStep('details');
}

function switchCheckoutStep(step, completed = false) {
    currentCheckoutStep = step;
    
    // Hide all sections
    document.querySelectorAll('[data-step]').forEach(section => {
        if (section.classList.contains('checkout-section') || section.classList.contains('checkout-step')) {
            if (section.getAttribute('data-step') !== step) {
                section.style.display = 'none';
            }
        }
    });
    
    // Show current section
    const section = document.querySelector(`.checkout-section[data-step="${step}"]`);
    if (section) {
        section.style.display = 'block';
    }
    
    // Update step indicators
    document.querySelectorAll('.checkout-step').forEach(stepEl => {
        stepEl.classList.remove('active', 'completed');
        
        if (stepEl.getAttribute('data-step') === step) {
            stepEl.classList.add('active');
        }
        
        if (completed && stepEl.getAttribute('data-step') === 'confirmation') {
            stepEl.classList.add('completed');
        }
    });
    
    // Scroll to top
    window.scrollTo({ top: 0, behavior: 'smooth' });
}
