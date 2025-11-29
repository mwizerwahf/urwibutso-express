<?php
/**
 * CARD INTEGRATION GUIDE
 * 
 * This file shows you how to integrate the new premium card designs
 * into your existing PHP product display systems.
 * 
 * Copy and adapt these examples to your product.php, index.php, 
 * search.php, and other pages.
 */
?>

<!-- ===========================
     PRODUCT CARD - SIMPLE
     For product grids
     =========================== -->

<?php
// Example: Rendering a single product from database
$product = [
    'id' => 1,
    'name' => 'Premium Arabica Coffee',
    'category' => 'Beverages',
    'price' => 24.99,
    'original_price' => 31.99,
    'image' => '/urwibutso_exx/assets/images/coffee.jpg',
    'rating' => 4.8,
    'rating_count' => 245,
    'discount' => 20
];
?>

<div class="product-card">
    <div class="product-image-container">
        <img src="<?php echo htmlspecialchars($product['image']); ?>" 
             alt="<?php echo htmlspecialchars($product['name']); ?>" 
             class="product-image">
        
        <?php if ($product['discount'] > 0): ?>
            <span class="discount-badge">-<?php echo $product['discount']; ?>%</span>
        <?php endif; ?>
        
        <button class="product-like-btn" data-product-id="<?php echo $product['id']; ?>">♡</button>
    </div>
    
    <div class="product-info">
        <div class="product-category"><?php echo htmlspecialchars($product['category']); ?></div>
        
        <h3 class="product-name">
            <a href="/urwibutso_exx/products.php?id=<?php echo $product['id']; ?>">
                <?php echo htmlspecialchars($product['name']); ?>
            </a>
        </h3>
        
        <div class="product-rating">
            <span class="rating-stars">
                <?php 
                // Display star rating
                $stars = round($product['rating']);
                echo str_repeat('★', $stars) . str_repeat('☆', 5 - $stars);
                ?>
            </span>
            <span class="rating-count">(<?php echo $product['rating_count']; ?>)</span>
        </div>
        
        <div class="product-price-section">
            <span class="product-price">
                $<?php echo number_format($product['price'], 2); ?>
            </span>
            
            <?php if ($product['original_price'] > $product['price']): ?>
                <span class="product-original-price">
                    $<?php echo number_format($product['original_price'], 2); ?>
                </span>
                <span class="product-savings">
                    Save $<?php echo number_format($product['original_price'] - $product['price'], 2); ?>
                </span>
            <?php endif; ?>
        </div>
        
        <button class="add-to-cart-btn" data-product-id="<?php echo $product['id']; ?>">
            🛒 Add to Cart
        </button>
    </div>
</div>

<!-- ===========================
     PRODUCT GRID - LOOP EXAMPLE
     For multiple products
     =========================== -->

<?php
// Example: Loop through products from database
$products = [
    [
        'id' => 1,
        'name' => 'Premium Coffee',
        'category' => 'Beverages',
        'price' => 24.99,
        'original_price' => 31.99,
        'image' => '/urwibutso_exx/assets/images/coffee.jpg',
        'rating' => 4.8,
        'rating_count' => 245,
        'discount' => 20
    ],
    [
        'id' => 2,
        'name' => 'Fresh Croissant',
        'category' => 'Breakfast',
        'price' => 8.99,
        'original_price' => 10.99,
        'image' => '/urwibutso_exx/assets/images/croissant.jpg',
        'rating' => 4.6,
        'rating_count' => 128,
        'discount' => 15
    ],
    // Add more products...
];
?>

<div class="products-display">
    <?php foreach ($products as $product): ?>
        <div class="product-card">
            <div class="product-image-container">
                <img src="<?php echo htmlspecialchars($product['image']); ?>" 
                     alt="<?php echo htmlspecialchars($product['name']); ?>" 
                     class="product-image">
                
                <?php if (isset($product['discount']) && $product['discount'] > 0): ?>
                    <span class="discount-badge">-<?php echo $product['discount']; ?>%</span>
                <?php endif; ?>
                
                <button class="product-like-btn" data-product-id="<?php echo $product['id']; ?>">♡</button>
            </div>
            
            <div class="product-info">
                <div class="product-category">
                    <?php echo htmlspecialchars($product['category']); ?>
                </div>
                
                <h3 class="product-name">
                    <a href="/urwibutso_exx/products.php?id=<?php echo $product['id']; ?>">
                        <?php echo htmlspecialchars($product['name']); ?>
                    </a>
                </h3>
                
                <?php if (isset($product['rating'])): ?>
                    <div class="product-rating">
                        <span class="rating-stars">
                            <?php 
                            $stars = round($product['rating']);
                            echo str_repeat('★', $stars) . str_repeat('☆', 5 - $stars);
                            ?>
                        </span>
                        <span class="rating-count">(<?php echo $product['rating_count']; ?>)</span>
                    </div>
                <?php endif; ?>
                
                <div class="product-price-section">
                    <span class="product-price">
                        $<?php echo number_format($product['price'], 2); ?>
                    </span>
                    
                    <?php if (isset($product['original_price']) && $product['original_price'] > $product['price']): ?>
                        <span class="product-original-price">
                            $<?php echo number_format($product['original_price'], 2); ?>
                        </span>
                        <span class="product-savings">
                            Save $<?php echo number_format($product['original_price'] - $product['price'], 2); ?>
                        </span>
                    <?php endif; ?>
                </div>
                
                <button class="add-to-cart-btn" data-product-id="<?php echo $product['id']; ?>">
                    🛒 Add to Cart
                </button>
            </div>
        </div>
    <?php endforeach; ?>
</div>

<!-- ===========================
     FEATURED PRODUCT CARD
     For hero/highlighted products
     =========================== -->

<?php
$featured = [
    'name' => 'Gourmet Signature Platter',
    'label' => '🏆 Chef\'s Special',
    'description' => 'Experience our most popular dish, crafted with premium ingredients.',
    'price' => 34.99,
    'original_price' => 44.99,
    'image' => '/urwibutso_exx/assets/images/featured.jpg',
    'specs' => [
        ['icon' => '⏱️', 'text' => 'Ready in 25 mins'],
        ['icon' => '👥', 'text' => 'Serves 2-3'],
        ['icon' => '⭐', 'text' => '4.9/5 Rating']
    ]
];
?>

<div class="featured-product-card">
    <div class="featured-image-container">
        <img src="<?php echo htmlspecialchars($featured['image']); ?>" 
             alt="<?php echo htmlspecialchars($featured['name']); ?>" 
             class="featured-image">
    </div>
    
    <div class="featured-product-info">
        <span class="featured-label"><?php echo $featured['label']; ?></span>
        
        <h2 class="featured-name"><?php echo htmlspecialchars($featured['name']); ?></h2>
        
        <p class="featured-description"><?php echo htmlspecialchars($featured['description']); ?></p>
        
        <div class="featured-specs">
            <?php foreach ($featured['specs'] as $spec): ?>
                <div class="spec-item">
                    <span class="spec-icon"><?php echo $spec['icon']; ?></span>
                    <span><?php echo htmlspecialchars($spec['text']); ?></span>
                </div>
            <?php endforeach; ?>
        </div>
        
        <div class="featured-price-section">
            <div>
                <span class="featured-price">
                    $<?php echo number_format($featured['price'], 2); ?>
                </span>
                <span class="featured-original-price">
                    $<?php echo number_format($featured['original_price'], 2); ?>
                </span>
            </div>
        </div>
        
        <button class="featured-cta-button">
            🛒 Order Now
            <span>→</span>
        </button>
    </div>
</div>

<!-- ===========================
     CATEGORY CARDS
     For category navigation
     =========================== -->

<?php
$categories = [
    ['name' => 'Breakfast', 'icon' => '🌅', 'count' => 24, 'image' => '/urwibutso_exx/assets/images/breakfast.jpg'],
    ['name' => 'Lunch', 'icon' => '🍱', 'count' => 38, 'image' => '/urwibutso_exx/assets/images/lunch.jpg'],
    ['name' => 'Snacks', 'icon' => '🍟', 'count' => 42, 'image' => '/urwibutso_exx/assets/images/snacks.jpg'],
    ['name' => 'Beverages', 'icon' => '🥤', 'count' => 18, 'image' => '/urwibutso_exx/assets/images/beverages.jpg'],
];
?>

<div class="category-grid">
    <?php foreach ($categories as $category): ?>
        <div class="category-card">
            <div class="category-image-wrapper">
                <img src="<?php echo htmlspecialchars($category['image']); ?>" 
                     alt="<?php echo htmlspecialchars($category['name']); ?>" 
                     class="category-image">
                <div class="category-overlay"></div>
                <div class="category-content">
                    <div class="category-count"><?php echo $category['count']; ?> items</div>
                    <h3 class="category-name">
                        <?php echo $category['icon']; ?> <?php echo htmlspecialchars($category['name']); ?>
                        <span class="category-arrow">→</span>
                    </h3>
                </div>
            </div>
        </div>
    <?php endforeach; ?>
</div>

<!-- ===========================
     TESTIMONIAL CARDS
     For reviews/feedback
     =========================== -->

<?php
$testimonials = [
    [
        'text' => 'The quality of food here is exceptional! Fresh ingredients and outstanding service.',
        'author' => 'Sarah Johnson',
        'role' => 'Food Enthusiast',
        'avatar' => '/urwibutso_exx/assets/images/avatar1.jpg',
        'rating' => 5
    ],
    [
        'text' => 'Perfect for busy professionals! The pre-order system is convenient and healthy.',
        'author' => 'Michael Chen',
        'role' => 'Busy Professional',
        'avatar' => '/urwibutso_exx/assets/images/avatar2.jpg',
        'rating' => 5
    ],
];
?>

<div class="testimonial-grid">
    <?php foreach ($testimonials as $testimonial): ?>
        <div class="testimonial-card">
            <span class="testimonial-quote">"</span>
            <p class="testimonial-text"><?php echo htmlspecialchars($testimonial['text']); ?></p>
            
            <div class="testimonial-author">
                <img src="<?php echo htmlspecialchars($testimonial['avatar']); ?>" 
                     alt="<?php echo htmlspecialchars($testimonial['author']); ?>" 
                     class="testimonial-avatar">
                <div class="testimonial-author-info">
                    <div class="testimonial-author-name">
                        <?php echo htmlspecialchars($testimonial['author']); ?>
                    </div>
                    <div class="testimonial-author-role">
                        <?php echo htmlspecialchars($testimonial['role']); ?>
                    </div>
                    <div class="testimonial-rating">
                        <?php echo str_repeat('★', $testimonial['rating']) . str_repeat('☆', 5 - $testimonial['rating']); ?>
                    </div>
                </div>
            </div>
        </div>
    <?php endforeach; ?>
</div>

<!-- ===========================
     DEAL/PROMO CARDS
     For special offers
     =========================== -->

<?php
$deals = [
    [
        'label' => '⏰ Limited Time',
        'title' => 'Weekend Special',
        'description' => 'Get amazing discounts on all breakfast items this weekend!',
        'discount' => 50,
        'cta' => 'Shop Now'
    ],
    [
        'label' => '🔥 Flash Sale',
        'title' => 'Bundle Bonanza',
        'description' => 'Buy 2 meals, get 1 free! Offer valid for 48 hours.',
        'countdown' => ['days' => 1, 'hours' => 18, 'mins' => 42],
        'cta' => 'Grab Deal'
    ],
];
?>

<div class="deal-grid">
    <?php foreach ($deals as $deal): ?>
        <div class="deal-card">
            <div class="deal-content">
                <span class="deal-label"><?php echo $deal['label']; ?></span>
                <h3 class="deal-title"><?php echo htmlspecialchars($deal['title']); ?></h3>
                <p class="deal-description"><?php echo htmlspecialchars($deal['description']); ?></p>
                
                <?php if (isset($deal['discount'])): ?>
                    <div class="deal-discount">
                        <span class="discount-percentage"><?php echo $deal['discount']; ?>%</span>
                        <span class="discount-text">OFF</span>
                    </div>
                <?php endif; ?>
                
                <?php if (isset($deal['countdown'])): ?>
                    <div class="deal-countdown">
                        <div class="countdown-item">
                            <span class="countdown-number">
                                <?php echo str_pad($deal['countdown']['days'], 2, '0', STR_PAD_LEFT); ?>
                            </span>
                            Days
                        </div>
                        <div class="countdown-item">
                            <span class="countdown-number">
                                <?php echo str_pad($deal['countdown']['hours'], 2, '0', STR_PAD_LEFT); ?>
                            </span>
                            Hours
                        </div>
                        <div class="countdown-item">
                            <span class="countdown-number">
                                <?php echo str_pad($deal['countdown']['mins'], 2, '0', STR_PAD_LEFT); ?>
                            </span>
                            Mins
                        </div>
                    </div>
                <?php endif; ?>
                
                <button class="deal-cta"><?php echo htmlspecialchars($deal['cta']); ?></button>
            </div>
        </div>
    <?php endforeach; ?>
</div>

<!-- ===========================
     JAVASCRIPT FOR INTERACTIVITY
     Add to your page
     =========================== -->

<script>
document.addEventListener('DOMContentLoaded', function() {
    
    // Like/Wishlist button functionality
    document.querySelectorAll('.product-like-btn').forEach(btn => {
        btn.addEventListener('click', function(e) {
            e.preventDefault();
            e.stopPropagation();
            this.classList.toggle('liked');
            this.textContent = this.classList.contains('liked') ? '❤️' : '♡';
            
            // Optional: Send to backend
            const productId = this.dataset.productId;
            if (this.classList.contains('liked')) {
                // Add to wishlist
                console.log('Added to wishlist:', productId);
            } else {
                // Remove from wishlist
                console.log('Removed from wishlist:', productId);
            }
        });
    });
    
    // Add to cart button feedback
    document.querySelectorAll('.add-to-cart-btn').forEach(btn => {
        btn.addEventListener('click', function(e) {
            e.preventDefault();
            const productId = this.dataset.productId;
            const originalText = this.innerHTML;
            
            this.innerHTML = '✓ Added!';
            this.disabled = true;
            
            // Optional: Send to backend
            console.log('Added to cart:', productId);
            
            setTimeout(() => {
                this.innerHTML = originalText;
                this.disabled = false;
            }, 2000);
        });
    });
    
    // Deal CTA button feedback
    document.querySelectorAll('.deal-cta').forEach(btn => {
        btn.addEventListener('click', function() {
            const originalText = this.textContent;
            this.textContent = '✓ Success!';
            this.disabled = true;
            
            setTimeout(() => {
                this.textContent = originalText;
                this.disabled = false;
            }, 2000);
        });
    });
    
    // Featured CTA button feedback
    document.querySelectorAll('.featured-cta-button').forEach(btn => {
        btn.addEventListener('click', function() {
            const originalHTML = this.innerHTML;
            this.innerHTML = '✓ Added to Cart!';
            this.disabled = true;
            
            setTimeout(() => {
                this.innerHTML = originalHTML;
                this.disabled = false;
            }, 2000);
        });
    });
    
    // Category card navigation
    document.querySelectorAll('.category-card').forEach(card => {
        card.addEventListener('click', function() {
            const categoryName = this.querySelector('.category-name').textContent.trim();
            console.log('Navigate to category:', categoryName);
            // window.location.href = '/products.php?category=' + categoryName;
        });
    });
    
    // Testimonial card hover effect (optional)
    document.querySelectorAll('.testimonial-card').forEach(card => {
        card.addEventListener('mouseenter', function() {
            this.style.cursor = 'pointer';
        });
    });
});
</script>

<!-- ===========================
     NOTES FOR INTEGRATION
     =========================== -->

<!--
INTEGRATION CHECKLIST:

1. DATABASE QUERIES
   - Ensure your database queries return all necessary fields:
     * id, name, category, price, original_price, image, rating, rating_count, discount
   - Add missing fields or calculate them (e.g., discount percentage)

2. IMAGE PATHS
   - Update image paths to match your project structure
   - Store images in /urwibutso_exx/assets/images/
   - Use htmlspecialchars() for security

3. UPDATE API RESPONSES
   - Modify get_products.php and get_categories.php to return JSON
   - Include all fields needed for card rendering

4. JAVASCRIPT
   - Update event handlers to match your backend endpoints
   - Ensure CSRF tokens are included for POST requests
   - Add error handling

5. CSS LINKING
   - Add cards.css to your includes/header.php:
     <link rel="stylesheet" href="/urwibutso_exx/assets/css/cards.css">

6. RESPONSIVE TESTING
   - Test on mobile (320px), tablet (768px), desktop (1200px)
   - Verify all hover effects work on touch devices

7. ACCESSIBILITY
   - Use semantic HTML (buttons, links)
   - Add aria-labels where needed
   - Test with keyboard navigation

8. PERFORMANCE
   - Optimize images (use WebP format)
   - Implement lazy loading for cards
   - Minify CSS and JavaScript
-->
