<?php
$page_title = "About Us";
include_once $_SERVER['DOCUMENT_ROOT'] . '/urwibutso_exx/database/config.php';
?>

<?php include $_SERVER['DOCUMENT_ROOT'] . '/urwibutso_exx/includes/header.php'; ?>

<style>
    .about-hero {
        background: linear-gradient(135deg, var(--primary), var(--primary-light));
        color: var(--white);
        padding: var(--spacing-2xl) 0;
        margin-bottom: var(--spacing-2xl);
        border-radius: var(--radius-lg);
    }

    .about-content {
        max-width: 800px;
        margin: 0 auto;
    }

    .about-section {
        background: var(--white);
        border-radius: var(--radius-lg);
        padding: var(--spacing-2xl);
        box-shadow: var(--shadow-md);
        margin-bottom: var(--spacing-2xl);
    }

    .about-section h2 {
        color: var(--primary);
        margin-bottom: var(--spacing-lg);
    }

    .about-values {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
        gap: var(--spacing-lg);
        margin-top: var(--spacing-lg);
    }

    .value-card {
        background: var(--light);
        padding: var(--spacing-lg);
        border-radius: var(--radius-lg);
        text-align: center;
    }

    .value-icon {
        font-size: 32px;
        margin-bottom: var(--spacing-md);
    }
</style>

<div class="container">
    <div class="about-hero">
        <div class="about-content" style="text-align: center; padding: var(--spacing-2xl) 0;">
            <h1 style="margin-bottom: var(--spacing-md);">About UrwibutsoExpress</h1>
            <p style="font-size: var(--font-size-lg);">Revolutionizing the passenger experience through smart
                pre-ordering</p>
        </div>
    </div>

    <div class="about-section">
        <h2>Our Mission</h2>
        <p>UrwibutsoExpress is on a mission to eliminate the frustration of shopping delays at transport stations. We
            believe passengers deserve convenience, quality, and speed.</p>
    </div>

    <div class="about-section">
        <h2>How It Works</h2>
        <p>While traveling on public transport, passengers can pre-order their favorite products through our platform.
            By simply entering their vehicle plate number, they ensure their order is prepared and ready when they
            arrive at Nyirangarama stop—no waiting, no hassle.</p>
    </div>

    <div class="about-section">
        <h2>Our Values</h2>
        <div class="about-values">
            <div class="value-card">
                <div class="value-icon">⚡</div>
                <h3>Speed</h3>
                <p>Fast ordering and instant delivery</p>
            </div>
            <div class="value-card">
                <div class="value-icon">🌟</div>
                <h3>Quality</h3>
                <p>Fresh products, every time</p>
            </div>
            <div class="value-card">
                <div class="value-icon">🤝</div>
                <h3>Reliability</h3>
                <p>Always on time, always ready</p>
            </div>
            <div class="value-card">
                <div class="value-icon">💚</div>
                <h3>Community</h3>
                <p>Supporting local businesses</p>
            </div>
        </div>
    </div>

    <div class="about-section">
        <h2>Contact Us</h2>
        <p>📍 Nyirangarama Stop, Kigali, Rwanda</p>
        <p>📞 +250 XXX XXX XXX</p>
        <p>📧 info@urwibutsoexpress.rw</p>
        <p>⏰ Open 24/7 for your convenience</p>
    </div>
</div>

<?php include $_SERVER['DOCUMENT_ROOT'] . '/urwibutso_exx/includes/footer.php'; ?>