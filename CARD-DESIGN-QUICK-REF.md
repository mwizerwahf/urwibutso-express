# ⚡ CARD DESIGN QUICK REFERENCE

## 🎯 ONE-PAGE CHEAT SHEET

### 📌 Setup (Copy-Paste Ready)

**Step 1: Add to includes/header.php**

```html
<link rel="stylesheet" href="/urwibutso_exx/assets/css/cards.css" />
<link rel="stylesheet" href="/urwibutso_exx/assets/css/card-variations.css" />
```

---

## 🎨 Card Types & Quick Markup

### 1. PRODUCT CARD

```html
<div class="product-card">
  <div class="product-image-container">
    <img src="product.jpg" alt="Product" class="product-image" />
    <span class="discount-badge">-20%</span>
    <button class="product-like-btn">♡</button>
  </div>
  <div class="product-info">
    <div class="product-category">Category</div>
    <h3 class="product-name">Product Name</h3>
    <div class="product-rating">
      <span class="rating-stars">★★★★★</span>
      <span class="rating-count">(123)</span>
    </div>
    <div class="product-price-section">
      <span class="product-price">$19.99</span>
      <span class="product-original-price">$29.99</span>
      <span class="product-savings">Save $10</span>
    </div>
    <button class="add-to-cart-btn">🛒 Add to Cart</button>
  </div>
</div>
```

**Use for:** Product listings, search results

---

### 2. FEATURED PRODUCT CARD

```html
<div class="featured-product-card">
  <div class="featured-image-container">
    <img src="featured.jpg" alt="Featured" class="featured-image" />
  </div>
  <div class="featured-product-info">
    <span class="featured-label">🏆 Special</span>
    <h2 class="featured-name">Product Name</h2>
    <p class="featured-description">Description...</p>
    <div class="featured-specs">
      <div class="spec-item">
        <span class="spec-icon">⏱️</span> Ready in 25 mins
      </div>
    </div>
    <div class="featured-price-section">
      <span class="featured-price">$34.99</span>
      <span class="featured-original-price">$44.99</span>
    </div>
    <button class="featured-cta-button">🛒 Order Now →</button>
  </div>
</div>
```

**Use for:** Homepage hero, featured sections

---

### 3. CATEGORY CARD

```html
<div class="category-card">
  <div class="category-image-wrapper">
    <img src="category.jpg" alt="Category" class="category-image" />
    <div class="category-overlay"></div>
    <div class="category-content">
      <div class="category-count">24 items</div>
      <h3 class="category-name">🌅 Breakfast →</h3>
    </div>
  </div>
</div>
```

**Use for:** Category browsing, navigation

---

### 4. TESTIMONIAL CARD

```html
<div class="testimonial-card">
  <span class="testimonial-quote">"</span>
  <p class="testimonial-text">Great product and service!</p>
  <div class="testimonial-author">
    <img src="avatar.jpg" alt="User" class="testimonial-avatar" />
    <div class="testimonial-author-info">
      <div class="testimonial-author-name">John Doe</div>
      <div class="testimonial-author-role">Customer</div>
      <div class="testimonial-rating">★★★★★</div>
    </div>
  </div>
</div>
```

**Use for:** Reviews, testimonials, social proof

---

### 5. DEAL CARD

```html
<div class="deal-card">
  <div class="deal-content">
    <span class="deal-label">🔥 Flash Sale</span>
    <h3 class="deal-title">Weekend Special</h3>
    <p class="deal-description">50% off all items!</p>
    <div class="deal-discount">
      <span class="discount-percentage">50%</span>
      <span class="discount-text">OFF</span>
    </div>
    <button class="deal-cta">Shop Now</button>
  </div>
</div>
```

**Use for:** Promotions, flash sales, special offers

---

## 🎭 Card Variations (9 Styles)

Apply to container to change all cards inside:

```html
<!-- Minimal & Professional -->
<div class="products-display card-variant-minimal">...</div>

<!-- Bold & Eye-Catching -->
<div class="products-display card-variant-bold">...</div>

<!-- Dark Mode -->
<div class="products-display card-variant-dark">...</div>

<!-- Luxury Premium -->
<div class="products-display card-variant-luxury">...</div>

<!-- Modern & Clean -->
<div class="products-display card-variant-modern">...</div>

<!-- Playful & Fun -->
<div class="products-display card-variant-playful">...</div>

<!-- Shadow Depth -->
<div class="products-display card-variant-shadow">...</div>

<!-- Borderless Clean -->
<div class="products-display card-variant-borderless">...</div>

<!-- Gradient Border -->
<div class="products-display card-variant-gradient-border">...</div>
```

---

## 🎯 CSS Classes Reference

### Product Card Classes

- `.product-card` - Main card container
- `.product-image-container` - Image wrapper
- `.product-image` - Image element
- `.discount-badge` - Discount label
- `.product-like-btn` - Wishlist button
- `.product-info` - Info section
- `.product-category` - Category label
- `.product-name` - Product title
- `.product-rating` - Rating display
- `.product-price-section` - Price area
- `.product-price` - Current price
- `.product-original-price` - Original price
- `.product-savings` - Savings text
- `.add-to-cart-btn` - Cart button

### Featured Card Classes

- `.featured-product-card` - Main container
- `.featured-image-container` - Image wrapper
- `.featured-image` - Image
- `.featured-product-info` - Info section
- `.featured-label` - Badge/label
- `.featured-name` - Title
- `.featured-description` - Description
- `.featured-specs` - Specifications
- `.featured-price-section` - Price area
- `.featured-cta-button` - CTA button

### Other Card Classes

- `.category-card` - Category container
- `.testimonial-card` - Review container
- `.deal-card` - Deal/promo container

---

## 🔧 Quick Customizations

### Change Primary Color

```css
/* In global.css */
:root {
  --primary: #ff6b35; /* Change this */
}
```

### Adjust Hover Effect

```css
.product-card:hover {
  transform: translateY(-12px) scale(1.02); /* Stronger effect */
}
```

### Change Border Radius

```css
.product-card {
  border-radius: 20px; /* More rounded (was 16px) */
}
```

### Speed Up Animations

```css
.product-image {
  transition: transform 0.2s ease-out; /* Faster (was 0.4s) */
}
```

---

## 📱 Responsive Grid Sizes

Default CSS handles all breakpoints:

- **Mobile:** Single column (auto)
- **Tablet:** 2-3 columns (576px+)
- **Desktop:** 3-4 columns (1024px+)

---

## 💻 PHP Loop Example

```php
<?php foreach ($products as $product): ?>
  <div class="product-card">
    <div class="product-image-container">
      <img src="<?php echo $product['image']; ?>" alt="<?php echo $product['name']; ?>" class="product-image">
      <?php if ($product['discount']): ?>
        <span class="discount-badge">-<?php echo $product['discount']; ?>%</span>
      <?php endif; ?>
      <button class="product-like-btn">♡</button>
    </div>
    <div class="product-info">
      <div class="product-category"><?php echo $product['category']; ?></div>
      <h3 class="product-name"><?php echo $product['name']; ?></h3>
      <div class="product-rating">
        <span class="rating-stars">★★★★★</span>
        <span class="rating-count">(<?php echo $product['rating_count']; ?>)</span>
      </div>
      <div class="product-price-section">
        <span class="product-price">$<?php echo $product['price']; ?></span>
      </div>
      <button class="add-to-cart-btn">🛒 Add to Cart</button>
    </div>
  </div>
<?php endforeach; ?>
```

---

## 🎯 JavaScript for Interactivity

```javascript
// Like Button
document.querySelectorAll(".product-like-btn").forEach((btn) => {
  btn.addEventListener("click", function (e) {
    e.stopPropagation();
    this.classList.toggle("liked");
    this.textContent = this.classList.contains("liked") ? "❤️" : "♡";
  });
});

// Add to Cart
document.querySelectorAll(".add-to-cart-btn").forEach((btn) => {
  btn.addEventListener("click", function () {
    const originalText = this.innerHTML;
    this.innerHTML = "✓ Added!";
    setTimeout(() => {
      this.innerHTML = originalText;
    }, 2000);
  });
});
```

---

## ✅ Integration Checklist

- [ ] Link `cards.css` in header
- [ ] Link `card-variations.css` (optional)
- [ ] Update card markup in your pages
- [ ] Test on mobile (320px)
- [ ] Test on tablet (768px)
- [ ] Test on desktop (1200px)
- [ ] Check hover effects
- [ ] Verify image loading
- [ ] Test add to cart functionality
- [ ] Check accessibility
- [ ] Optimize images
- [ ] Minify CSS/JS

---

## 📂 File Locations

```
urwibutso_exx/
├── assets/css/
│   ├── cards.css              ← Main styles
│   ├── card-variations.css    ← Alternative styles
│   └── global.css             ← Color variables
├── CARD-DESIGN-GUIDE.md       ← Full documentation
├── CARD-DESIGN-SYSTEM.md      ← Complete guide
├── CARD-INTEGRATION-EXAMPLES.php
├── card-showcase.html         ← Live demo
└── CARD-DESIGN-QUICK-REF.md  ← This file
```

---

## 🎨 Color Palette (From global.css)

```
Primary Colors:
  --primary: #ff6b35 (Orange)
  --primary-dark: #e55a28
  --primary-light: #ffb800

Secondary:
  --secondary: #004e89 (Blue)
  --secondary-light: #1b7ca8

Neutrals:
  --dark: #1a1a1a (Black)
  --light: #f5f5f5 (Light Gray)
  --white: #ffffff
  --gray-light: #eeeeee
  --gray-mid: #cccccc
  --gray-dark: #666666

Status:
  --success: #27ae60 (Green)
  --error: #e74c3c (Red)
  --warning: #f39c12 (Yellow)
  --info: #3498db (Blue)
```

---

## 📊 Card Specifications

| Property         | Value                       |
| ---------------- | --------------------------- |
| Border Radius    | 16px (default)              |
| Shadow           | 0 4px 20px rgba(0,0,0,0.08) |
| Hover Lift       | -12px translateY            |
| Hover Scale      | 1.02                        |
| Transition       | 250ms ease-in-out           |
| Max Width        | 200px (product)             |
| Min Touch Target | 44px (buttons)              |

---

## 🚀 Pro Tips

1. **Use variations for visual hierarchy**

   - `card-variant-luxury` for featured items
   - `card-variant-modern` for regular items

2. **Mix card types**

   - Featured cards on top
   - Regular product cards below
   - Testimonials at bottom

3. **Image optimization**

   - Use WebP format
   - Optimize file size (< 100KB)
   - Use appropriate dimensions

4. **Performance**

   - Lazy load images
   - Minify CSS/JS
   - Use CDN for assets

5. **A/B Testing**
   - Try different variations
   - Track user engagement
   - Optimize based on data

---

## 🎓 Learning Resources

1. **card-showcase.html** - See all cards in action
2. **CARD-DESIGN-GUIDE.md** - Detailed specifications
3. **CARD-INTEGRATION-EXAMPLES.php** - Real code examples
4. **card-variations.css** - CSS customization options

---

## 💬 Need Help?

1. Check the demo page: `card-showcase.html`
2. Review examples: `CARD-INTEGRATION-EXAMPLES.php`
3. Read the guide: `CARD-DESIGN-GUIDE.md`
4. Inspect CSS: `cards.css` (well commented)

---

**Last Updated:** November 2024  
**Status:** Ready to Use ✅  
**Questions?** Review the full documentation files!
