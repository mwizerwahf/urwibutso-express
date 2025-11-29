<?php
$page_title = "Pre-Order";
include_once $_SERVER['DOCUMENT_ROOT'] . '/urwibutso_exx/database/config.php';
?>

<?php include $_SERVER['DOCUMENT_ROOT'] . '/urwibutso_exx/includes/header.php'; ?>

<style>
    .preorder-container {
        max-width: 600px;
        margin: var(--spacing-2xl) auto;
        background: var(--white);
        border-radius: var(--radius-lg);
        box-shadow: var(--shadow-lg);
        padding: var(--spacing-2xl);
    }

    .preorder-header {
        text-align: center;
        margin-bottom: var(--spacing-2xl);
    }

    .preorder-header h1 {
        font-size: var(--font-size-2xl);
        margin-bottom: var(--spacing-md);
    }

    .preorder-steps {
        display: grid;
        grid-template-columns: repeat(3, 1fr);
        gap: var(--spacing-lg);
        margin-bottom: var(--spacing-2xl);
    }

    .preorder-step {
        text-align: center;
    }

    .preorder-step-icon {
        font-size: 32px;
        margin-bottom: var(--spacing-md);
    }

    .preorder-step h3 {
        font-size: var(--font-size-base);
        margin-bottom: var(--spacing-sm);
    }

    .preorder-step p {
        font-size: var(--font-size-sm);
        color: var(--gray-dark);
    }

    .preorder-form {
        display: flex;
        flex-direction: column;
        gap: var(--spacing-lg);
    }

    .preorder-cta {
        width: 100%;
        padding: var(--spacing-lg) var(--spacing-xl);
        font-size: var(--font-size-lg);
    }
</style>

<div class="container">
    <div class="preorder-container">
        <div class="preorder-header">
            <h1>🚌 Quick Pre-Order</h1>
            <p style="color: var(--gray-dark);">Get your favorite products ready before your bus arrives</p>
        </div>

        <div class="preorder-steps">
            <div class="preorder-step">
                <div class="preorder-step-icon">🚌</div>
                <h3>Enter Plate</h3>
                <p>Your vehicle plate number</p>
            </div>
            <div class="preorder-step">
                <div class="preorder-step-icon">🛒</div>
                <h3>Select Items</h3>
                <p>Browse & add products</p>
            </div>
            <div class="preorder-step">
                <div class="preorder-step-icon">✅</div>
                <h3>Pay & Order</h3>
                <p>Order confirmed!</p>
            </div>
        </div>

        <div class="preorder-form">
            <div class="form-group">
                <label for="quickPlate">Vehicle Plate Number *</label>
                <input type="text" id="quickPlate" placeholder="e.g. RAD 123 B" required>
            </div>

            <div class="form-group">
                <label for="quickDirection">Direction *</label>
                <select id="quickDirection" required>
                    <option value="">Select direction</option>
                    <option value="kigali">Kigali → Musanze</option>
                    <option value="musanze">Musanze → Kigali</option>
                </select>
            </div>

            <a href="/urwibutso_exx/products.php" class="btn btn-primary btn-lg preorder-cta"
                onclick="saveQuickPlate()">
                Start Shopping
            </a>

            <p style="text-align: center; color: var(--gray-dark); font-size: var(--font-size-sm);">
                No account needed • Save time • Fresh products
            </p>
        </div>
    </div>
</div>

<script>
    function saveQuickPlate() {
        const plate = document.getElementById('quickPlate').value.trim();
        const direction = document.getElementById('quickDirection').value;

        if (!plate || !validatePlateNumber(plate) || !direction) {
            showNotification('Please fill in all fields correctly', 'error');
            return false;
        }

        // Save to session
        sessionStorage.setItem('quick_plate', plate.toUpperCase());
        sessionStorage.setItem('quick_direction', direction);
        return true;
    }
</script>

<?php include $_SERVER['DOCUMENT_ROOT'] . '/urwibutso_exx/includes/footer.php'; ?>