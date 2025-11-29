<?php
$page_title = "Checkout";
include_once $_SERVER['DOCUMENT_ROOT'] . '/urwibutso_exx/database/config.php';
if (session_status() === PHP_SESSION_NONE) {
    session_start();
}
?>

<?php include $_SERVER['DOCUMENT_ROOT'] . '/urwibutso_exx/includes/header.php'; ?>

<link rel="stylesheet" href="/urwibutso_exx/assets/css/checkout.css">

<div class="container">
    <!-- Checkout Steps -->
    <div class="checkout-steps">
        <div class="checkout-step active" data-step="details">
            <div class="checkout-step-number">1</div>
            <span class="checkout-step-label">Details</span>
        </div>
        <div class="checkout-step" data-step="payment">
            <div class="checkout-step-number">2</div>
            <span class="checkout-step-label">Payment</span>
        </div>
        <div class="checkout-step" data-step="confirmation">
            <div class="checkout-step-number">✓</div>
            <span class="checkout-step-label">Confirm</span>
        </div>
    </div>

    <div class="checkout-container">
        <!-- Main Checkout Form -->
        <div>
            <!-- Step 1: Order Details -->
            <form id="checkoutForm" class="checkout-section" data-step="details">
                <h2>Your Details</h2>

                <div class="form-two-columns">
                    <div class="form-group">
                        <label for="firstName">First Name *</label>
                        <input type="text" id="firstName" name="firstName" required>
                    </div>
                    <div class="form-group">
                        <label for="lastName">Last Name *</label>
                        <input type="text" id="lastName" name="lastName" required>
                    </div>
                </div>

                <div class="form-group form-full-width">
                    <label for="phoneNumber">Phone Number *</label>
                    <input type="tel" id="phoneNumber" name="phoneNumber" placeholder="+250 7XX XXX XXX" required>
                </div>

                <div class="form-group form-full-width">
                    <label for="email">Email Address</label>
                    <input type="email" id="email" name="email" placeholder="your@email.com">
                </div>

                <div class="form-group form-full-width">
                    <label for="plateNumber">Vehicle Plate Number *</label>
                    <input type="text" id="plateNumber" name="plateNumber" placeholder="e.g. RAD 123 B" required>
                </div>

                <div class="form-two-columns form-full-width">
                    <div class="form-group">
                        <label for="direction">Direction *</label>
                        <select id="direction" name="direction" required>
                            <option value="">Select direction</option>
                            <option value="kigali_to_musanze">Kigali → Musanze</option>
                            <option value="musanze_to_kigali">Musanze → Kigali</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label for="estimatedArrival">Estimated Arrival Time</label>
                        <input type="time" id="estimatedArrival" name="estimatedArrival">
                    </div>
                </div>

                <div class="checkout-actions">
                    <a href="/urwibutso_exx/cart.php" class="btn btn-outline">Back to Cart</a>
                    <button type="button" class="btn btn-primary" onclick="goToPayment()">Continue to Payment</button>
                </div>
            </form>

            <!-- Step 2: Payment -->
            <div class="checkout-section" id="paymentSection" data-step="payment" style="display: none;">
                <h2>Payment Method</h2>
                <p style="color: var(--gray-dark); margin-bottom: var(--spacing-md);">Select your preferred payment
                    method</p>

                <div class="payment-methods">
                    <label class="payment-method">
                        <input type="radio" name="paymentMethod" value="mtn_momo" class="payment-method-input"
                            onchange="selectPaymentMethod('mtn_momo')">
                        <button type="button" class="payment-method-btn">
                            <div class="payment-method-icon">📱</div>
                            <div class="payment-method-name">MTN MoMo</div>
                        </button>
                    </label>

                    <label class="payment-method">
                        <input type="radio" name="paymentMethod" value="airtel_money" class="payment-method-input"
                            onchange="selectPaymentMethod('airtel_money')">
                        <button type="button" class="payment-method-btn">
                            <div class="payment-method-icon">📱</div>
                            <div class="payment-method-name">Airtel Money</div>
                        </button>
                    </label>

                    <label class="payment-method">
                        <input type="radio" name="paymentMethod" value="card" class="payment-method-input"
                            onchange="selectPaymentMethod('card')">
                        <button type="button" class="payment-method-btn">
                            <div class="payment-method-icon">💳</div>
                            <div class="payment-method-name">Card</div>
                        </button>
                    </label>
                </div>

                <!-- MTN MoMo Fields -->
                <div class="payment-fields" id="mtn_momo_fields">
                    <h4>MTN MoMo Payment</h4>
                    <div class="payment-info-box">
                        <p><strong>To complete your payment:</strong></p>
                        <ol>
                            <li>Dial <strong>*182#</strong> on your MTN phone</li>
                            <li>Select <strong>My Wallet</strong></li>
                            <li>Enter the amount shown below</li>
                            <li>Complete the transaction</li>
                        </ol>
                        <div class="amount-display">
                            <span>Amount to pay:</span>
                            <strong id="mtn_amount">RFr 0</strong>
                        </div>
                    </div>
                    <div class="payment-input-group form-full-width">
                        <label>Phone Number (for confirmation)</label>
                        <input type="tel" placeholder="+250712345678" required>
                    </div>
                </div>

                <!-- Airtel Money Fields -->
                <div class="payment-fields" id="airtel_money_fields">
                    <h4>Airtel Money Payment</h4>
                    <div class="payment-info-box">
                        <p><strong>To complete your payment:</strong></p>
                        <ol>
                            <li>Dial <strong>*143#</strong> on your Airtel phone</li>
                            <li>Select <strong>Money</strong></li>
                            <li>Enter the amount shown below</li>
                            <li>Complete the transaction</li>
                        </ol>
                        <div class="amount-display">
                            <span>Amount to pay:</span>
                            <strong id="airtel_amount">RFr 0</strong>
                        </div>
                    </div>
                    <div class="payment-input-group form-full-width">
                        <label>Phone Number (for confirmation)</label>
                        <input type="tel" placeholder="+250712345678" required>
                    </div>
                </div>

                <!-- Card Fields -->
                <div class="payment-fields" id="card_fields">
                    <h4>Card Payment</h4>
                    <div class="payment-info-box">
                        <p><strong>Your payment is secure.</strong> You will be redirected to our secure payment gateway
                            to complete the transaction.</p>
                    </div>
                    <div class="payment-input-group form-full-width">
                        <label>Cardholder Name</label>
                        <input type="text" placeholder="John Doe" required>
                    </div>
                    <div class="payment-input-group form-full-width">
                        <label>Email Address</label>
                        <input type="email" placeholder="john@example.com" required>
                    </div>
                </div>

                <div class="checkout-actions">
                    <button type="button" class="btn btn-outline" onclick="goToDetails()">Back</button>
                    <button type="button" class="btn btn-primary" onclick="goToConfirmation()">Review Order</button>
                </div>
            </div>

            <!-- Step 3: Confirmation -->
            <div class="checkout-section" id="confirmationSection" data-step="confirmation" style="display: none;">
                <h2>Confirm Your Order</h2>
                <div id="confirmationDetails"></div>

                <div class="checkout-actions">
                    <button type="button" class="btn btn-outline" onclick="goToPayment()">Back</button>
                    <button type="button" class="btn btn-primary" onclick="completePayment()">Pay Now</button>
                </div>
            </div>

            <!-- Processing -->
            <div class="checkout-section" id="processingSection" style="display: none;">
                <div class="processing-screen">
                    <div class="processing-spinner"></div>
                    <h3 class="processing-title">Processing Payment</h3>
                    <p class="processing-message">Please wait while we process your payment...</p>
                </div>
            </div>

            <!-- Success -->
            <div class="checkout-section" id="successSection" style="display: none;">
                <div class="success-screen">
                    <div class="success-icon">✅</div>
                    <h2 class="success-title">Order Confirmed!</h2>
                    <p class="success-message">Your order has been placed successfully.</p>
                    <div class="order-number" id="orderNumberDisplay"></div>
                    <p style="color: var(--gray-dark); margin-bottom: var(--spacing-xl);">
                        Your items will be prepared and ready when your bus arrives at Nyirangarama stop.
                    </p>
                    <div class="success-actions">
                        <a href="/urwibutso_exx/index.php" class="btn btn-primary">Back to Home</a>
                        <a href="/urwibutso_exx/products.php" class="btn btn-outline">Continue Shopping</a>
                    </div>
                </div>
            </div>
        </div>

        <!-- Order Summary Sidebar -->
        <aside class="order-summary-card">
            <h3>Order Summary</h3>
            <div id="orderItemsSummary"></div>

            <div class="order-summary-totals">
                <div class="order-summary-row">
                    <span>Subtotal:</span>
                    <span id="summarySubtotal">RFr 0</span>
                </div>
                <div class="order-summary-row">
                    <span>Tax (18%):</span>
                    <span id="summaryTax">RFr 0</span>
                </div>
                <div class="order-summary-row total">
                    <span>Total:</span>
                    <span id="summaryTotal">RFr 0</span>
                </div>
            </div>
        </aside>
    </div>
</div>

<!-- Confirmation Modal -->
<div class="modal" id="confirmationModal">
    <div class="modal-backdrop"></div>
    <div class="modal-content confirmation-modal">
        <button class="modal-close">✕</button>
        <div class="confirmation-modal-header">
            <div class="confirmation-modal-icon">🚌</div>
            <div>
                <h3>Confirm Your Order</h3>
                <p style="color: var(--gray-dark); font-size: var(--font-size-sm);">Please review before payment</p>
            </div>
        </div>

        <div class="confirmation-details">
            <div class="confirmation-detail">
                <div class="confirmation-detail-label">Name</div>
                <div class="confirmation-detail-value" id="confirmName">-</div>
            </div>
            <div class="confirmation-detail">
                <div class="confirmation-detail-label">Phone</div>
                <div class="confirmation-detail-value" id="confirmPhone">-</div>
            </div>
            <div class="confirmation-detail">
                <div class="confirmation-detail-label">Plate</div>
                <div class="confirmation-detail-value" id="confirmPlate">-</div>
            </div>
            <div class="confirmation-detail">
                <div class="confirmation-detail-label">Payment</div>
                <div class="confirmation-detail-value" id="confirmPayment">-</div>
            </div>
        </div>

        <div class="confirmation-items">
            <div class="confirmation-items-title">Items</div>
            <div id="confirmItemsList"></div>
            <div class="confirmation-total">
                <span>Total:</span>
                <span id="confirmTotal">RFr 0</span>
            </div>
        </div>

        <div class="confirmation-actions">
            <button class="btn btn-outline modal-close" style="width: 100%;">Cancel</button>
            <button class="btn btn-primary" style="width: 100%;" onclick="proceedToPayment()">Pay Now</button>
        </div>
    </div>
</div>

<script src="/urwibutso_exx/assets/js/checkout.js"></script>

<?php include $_SERVER['DOCUMENT_ROOT'] . '/urwibutso_exx/includes/footer.php'; ?>