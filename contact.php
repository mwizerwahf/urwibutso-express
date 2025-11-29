<?php
$page_title = "Contact";
include_once $_SERVER['DOCUMENT_ROOT'] . '/urwibutso_exx/database/config.php';
?>

<?php include $_SERVER['DOCUMENT_ROOT'] . '/urwibutso_exx/includes/header.php'; ?>

<style>
    .contact-container {
        max-width: 600px;
        margin: var(--spacing-2xl) auto;
    }

    .contact-section {
        background: var(--white);
        border-radius: var(--radius-lg);
        box-shadow: var(--shadow-md);
        padding: var(--spacing-2xl);
        margin-bottom: var(--spacing-xl);
    }

    .contact-info-grid {
        display: grid;
        grid-template-columns: 1fr;
        gap: var(--spacing-lg);
    }

    @media (min-width: 576px) {
        .contact-info-grid {
            grid-template-columns: repeat(2, 1fr);
        }
    }

    .contact-info-item {
        text-align: center;
    }

    .contact-info-icon {
        font-size: 32px;
        margin-bottom: var(--spacing-md);
    }

    .contact-info-label {
        color: var(--gray-dark);
        font-size: var(--font-size-sm);
        margin-bottom: var(--spacing-sm);
    }

    .contact-info-value {
        font-weight: 700;
        font-size: var(--font-size-lg);
    }
</style>

<div class="container">
    <div class="contact-container">
        <div class="contact-section">
            <h2 style="text-align: center; margin-bottom: var(--spacing-lg);">Get In Touch</h2>
            <p style="text-align: center; color: var(--gray-dark); margin-bottom: var(--spacing-2xl);">Have questions?
                We'd love to hear from you!</p>

            <form id="contactForm">
                <div class="form-group">
                    <label for="contactName">Your Name</label>
                    <input type="text" id="contactName" name="name" required>
                </div>

                <div class="form-group">
                    <label for="contactEmail">Email Address</label>
                    <input type="email" id="contactEmail" name="email" required>
                </div>

                <div class="form-group">
                    <label for="contactMessage">Message</label>
                    <textarea id="contactMessage" name="message" rows="5" required></textarea>
                </div>

                <button type="submit" class="btn btn-primary btn-lg" style="width: 100%;">Send Message</button>
            </form>
        </div>

        <div class="contact-section">
            <h3 style="text-align: center; margin-bottom: var(--spacing-lg);">Contact Information</h3>
            <div class="contact-info-grid">
                <div class="contact-info-item">
                    <div class="contact-info-icon">📍</div>
                    <div class="contact-info-label">Location</div>
                    <div class="contact-info-value">Nyirangarama Stop</div>
                </div>
                <div class="contact-info-item">
                    <div class="contact-info-icon">📞</div>
                    <div class="contact-info-label">Phone</div>
                    <div class="contact-info-value">+250 XXX XXX XXX</div>
                </div>
                <div class="contact-info-item">
                    <div class="contact-info-icon">📧</div>
                    <div class="contact-info-label">Email</div>
                    <div class="contact-info-value">info@urwibutsoexpress.rw</div>
                </div>
                <div class="contact-info-item">
                    <div class="contact-info-icon">🕐</div>
                    <div class="contact-info-label">Hours</div>
                    <div class="contact-info-value">24/7</div>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
    document.getElementById('contactForm').addEventListener('submit', function (e) {
        e.preventDefault();
        showNotification('Message sent! We\'ll get back to you soon.', 'success');
        this.reset();
    });
</script>

<?php include $_SERVER['DOCUMENT_ROOT'] . '/urwibutso_exx/includes/footer.php'; ?>