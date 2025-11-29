# 📚 UI/UX Classes & API Reference

## CSS Classes Reference

### Product Cards

```css
.product-card          /* Main card container */
.product-image-container /* Image wrapper */
.product-image         /* Product image */
.discount-badge        /* Discount percentage badge */
.product-like-btn      /* Like/wishlist button */
.product-like-btn.liked /* When product is liked */
.product-info          /* Product info section */
.product-category      /* Category label */
.product-name          /* Product name heading */
.product-rating        /* Rating container */
.rating-stars          /* Star display */
.rating-count          /* Review count */
.product-price-section /* Price wrapper */
.product-price         /* Current price */
.product-original-price /* Original price (strikethrough) */
.product-savings       /* Savings amount */
.add-to-cart-btn       /* Add to cart button */
```

### Grid & Layout

```css
.products-grid          /* Grid container for homepage */
.products-display       /* Grid container for product pages */
.container              /* Main page container (max-width: 1400px) */
.products-page-container /* Products page layout wrapper */
.products-main          /* Main products area */
.category-section       /* Category section wrapper */
.category-header        /* Category title area */
.category-title         /* Category heading */
```

### Loading States

```css
.skeleton-product-card  /* Shimmer skeleton loader */
.products-loading       /* Loading spinner container */
.spinner                /* Spinner animation */
```

### Filters & Controls

```css
.sidebar                /* Filter sidebar */
.sidebar.active         /* When sidebar is open */
.filter-section         /* Filter group */
.filter-title           /* Collapsible filter title */
.filter-title.collapsed /* When filter is collapsed */
.filter-content         /* Filter options container */
.filter-content.collapsed /* When filter content hidden */
.active-filters         /* Container for active filter chips */
.filter-chip            /* Individual filter chip */
.filter-chip-remove     /* Remove chip button */
.category-filter-item   /* Category checkbox item */
.price-inputs           /* Price input fields */
.sort-select            /* Sort dropdown */
```

### Buttons

```css
.btn                    /* Base button */
.btn-primary            /* Primary button (orange) */
.btn-secondary          /* Secondary button (blue) */
.btn-outline            /* Outlined button */
.btn-sm                 /* Small button */
.btn-lg                 /* Large button */
.btn.loading            /* Button in loading state */
.btn:disabled            /* Disabled button */
.btn:hover              /* Hover state */
.btn:active             /* Active/click state */
.pagination-btn         /* Pagination button */
.pagination-btn.active  /* Current page button */
.filter-toggle-mobile   /* Mobile filter toggle */
```

### Notifications

```css
.toast-container        /* Toast wrapper */
.toast                  /* Individual toast */
.toast.success          /* Success toast (green) */
.toast.error            /* Error toast (red) */
.toast.info             /* Info toast (blue) */
.toast-icon             /* Icon in toast */
```

### Navigation

```css
.header                 /* Header container */
.header.scrolled        /* When scrolled down */
.logo                   /* Logo wrapper */
.nav-desktop            /* Desktop navigation */
.nav-link               /* Navigation link */
.mobile-menu-toggle     /* Mobile hamburger menu */
.mobile-menu-toggle.active /* When menu open */
.mobile-nav             /* Mobile navigation menu */
.cart-icon-container    /* Shopping cart icon */
.cart-badge             /* Cart count badge */
```

### Forms

```css
input:focus             /* Focused input field */
select:focus            /* Focused select */
input[type="checkbox"]  /* Checkbox styling */
input[type="radio"]     /* Radio button styling */
.form-group             /* Form field wrapper */
```

### Utility Classes

```css
.text-center            /* Center text */
.mb-lg                  /* Margin bottom large */
.mt-lg                  /* Margin top large */
.hidden-mobile          /* Hide on mobile */
.hidden-desktop         /* Hide on desktop */
.flex-between           /* Flex space-between */
.in-view                /* Element visible (for animations) */
```

### Animations

```css
@keyframes fadeIn       /* Fade in animation */
@keyframes fadeInUp     /* Fade in from bottom */
@keyframes slideInDown  /* Slide down animation */
@keyframes slideInUp    /* Slide up animation */
@keyframes spin         /* Rotation animation */
@keyframes shimmer      /* Skeleton loading shimmer */
@keyframes slideInRight /* Slide from right */
@keyframes slideOutRight /* Slide to right */
```

---

## JavaScript API Reference

### Toast Notifications

```javascript
// Success notification
Toast.success('Item added to cart!');

// Error notification
Toast.error('Failed to add item');

// Info notification
Toast.info('Processing your request');

// Custom duration
Toast.show('Custom message', 'success', 5000); // 5 seconds
```

### Cart Management

```javascript
// Initialize (runs automatically)
Cart.init();

// Add item to cart
Cart.addItem(productId, productName, price);

// Remove item from cart
Cart.removeItem(productId);

// Update quantity
Cart.updateQuantity(productId, newQuantity);

// Get cart total
const total = Cart.getCartTotal();

// Get item count
const count = Cart.getCartItemCount();

// Update badge count
Cart.updateBadge();

// Clear entire cart
Cart.clear();

// Load cart from storage
const cart = Cart.loadCart();

// Save cart to storage
Cart.saveCart(cartArray);
```

### Button Enhancements

```javascript
// Auto-initialize (runs on page load)
ButtonEnhancer.init();

// Enhances:
// - Add to cart buttons: Click → Toast → Visual feedback
// - Like buttons: Toggle ♡ ↔️ ❤️ → Toast feedback
```

### Filter Management

```javascript
// Auto-initialize (runs on page load)
FilterUI.init();

// Get active filters
const filters = FilterUI.getActiveFilters();

// Remove specific filter
FilterUI.removeFilter('filterId');
```

### Loading UI

```javascript
// Show skeleton loaders
LoadingUI.showSkeletonLoaders(container, 4); // 4 skeletons

// Show spinner
LoadingUI.showSpinner(container);
```

### Mobile Menu

```javascript
// Auto-initialize (runs on page load)
MobileMenu.init();

// Toggles hamburger menu animation
// Closes menu when links clicked
```

### Search Functionality

```javascript
// Auto-initialize (runs on page load)
SearchUI.init();

// Handle search
SearchUI.handleSearch();

// Navigates to search page with query
```

### Scroll & Animations

```javascript
// Auto-initialize (runs on page load)
ScrollAnimations.init();

// Observes elements for scroll reveal
// Manages header scroll shadow
// Handles parallax on hero
```

### Keyboard Navigation

```javascript
// Auto-initialize (runs on page load)
KeyboardNav.init();

// Shortcuts:
// Cmd/Ctrl + K  → Focus search
// Escape        → Close modal
// Tab           → Navigate links
```

### Utility Functions

```javascript
// Lazy load images
lazyLoadImages();

// Format currency
formatCurrency(5000); // "RFr 5,000"

// Debounce function
const debouncedSearch = debounce(searchFunction, 300);
```

---

## CSS Variables Available

```css
:root {
  /* Brand Colors */
  --primary: #ff6b35;           /* Orange */
  --primary-dark: #e55a28;      /* Dark orange */
  --primary-light: #ffb800;     /* Light orange */
  --secondary: #004e89;         /* Blue */
  --secondary-light: #1b7ca8;   /* Light blue */

  /* Neutrals */
  --dark: #1a1a1a;              /* Black */
  --light: #f5f5f5;             /* Light gray */
  --white: #ffffff;             /* White */
  --gray-light: #eeeeee;        /* Light gray */
  --gray-mid: #cccccc;          /* Mid gray */
  --gray-dark: #666666;         /* Dark gray */

  /* Feedback Colors */
  --success: #27ae60;           /* Green */
  --error: #e74c3c;             /* Red */
  --warning: #f39c12;           /* Yellow */
  --info: #3498db;              /* Blue */

  /* Spacing */
  --spacing-xs: 0.25rem;        /* 4px */
  --spacing-sm: 0.5rem;         /* 8px */
  --spacing-md: 1rem;           /* 16px */
  --spacing-lg: 1.5rem;         /* 24px */
  --spacing-xl: 2rem;           /* 32px */
  --spacing-2xl: 3rem;          /* 48px */

  /* Typography */
  --font-size-xs: 0.75rem;      /* 12px */
  --font-size-sm: 0.875rem;     /* 14px */
  --font-size-base: 1rem;       /* 16px */
  --font-size-lg: 1.125rem;     /* 18px */
  --font-size-xl: 1.25rem;      /* 20px */
  --font-size-2xl: 1.5rem;      /* 24px */
  --font-size-3xl: 2rem;        /* 32px */

  /* Shadows */
  --shadow-sm: 0 1px 2px rgba(0, 0, 0, 0.05);
  --shadow-md: 0 4px 6px rgba(0, 0, 0, 0.1);
  --shadow-lg: 0 10px 15px rgba(0, 0, 0, 0.15);
  --shadow-xl: 0 20px 25px rgba(0, 0, 0, 0.2);

  /* Border Radius */
  --radius-sm: 0.25rem;         /* 4px */
  --radius-md: 0.5rem;          /* 8px */
  --radius-lg: 1rem;            /* 16px */
  --radius-xl: 1.5rem;          /* 24px */
  --radius-full: 9999px;        /* Full circle */

  /* Transitions */
  --transition-fast: 150ms ease-in-out;
  --transition-base: 250ms ease-in-out;
  --transition-slow: 350ms ease-in-out;
}
```

---

## Common Usage Examples

### Add Custom Toast

```javascript
// After page load
Toast.success('Welcome back!');
```

### Add Item to Cart Programmatically

```javascript
Cart.addItem(123, 'Coffee', 5000);
Toast.success('Coffee added to cart!');
```

### Show Loading State

```javascript
const container = document.querySelector('.products-display');
LoadingUI.showSpinner(container);

// Later...
container.innerHTML = '<p>Content here</p>';
```

### Custom Button with Ripple

```html
<button class="btn btn-primary" onclick="handleClick()">
  Click me
</button>
```

The ripple effect happens automatically!

### Filter Chips

```html
<div class="active-filters" id="activeFilters">
  <div class="filter-chip">
    Category: Breakfast
    <span class="filter-chip-remove">×</span>
  </div>
</div>
```

### Mobile-Only Classes

```html
<!-- Hide on desktop, show on mobile -->
<div class="hidden-desktop">Mobile content</div>

<!-- Hide on mobile, show on desktop -->
<div class="hidden-mobile">Desktop content</div>
```

---

## Responsive Breakpoints

```css
Mobile-First Approach:
- Default: Mobile (< 480px)
- 480px: Small mobile
- 576px: Extra small devices
- 768px: Tablet
- 1024px: Small desktop
- 1200px: Desktop
- 1400px: Large desktop
```

### Media Query Examples

```css
/* Mobile first - add on desktop */
@media (min-width: 768px) {
  /* Tablet and up */
}

@media (min-width: 1024px) {
  /* Desktop and up */
}

@media (max-width: 767px) {
  /* Mobile only */
}
```

---

## Best Practices

### Do's ✅
- Use Toast for user feedback
- Use Cart API for cart operations
- Use CSS variables for colors
- Use semantic HTML
- Use data attributes for JS hooks
- Test on multiple devices

### Don'ts ❌
- Don't manually update cart
- Don't use inline styles
- Don't create animations without CSS
- Don't hardcode colors
- Don't ignore mobile testing
- Don't skip accessibility checks

---

## Troubleshooting

### Animations Not Working?
- Check if `ui-improvements.css` is linked
- Check browser DevTools for CSS errors
- Check if animations are enabled in browser
- Disable hardware acceleration if issues persist

### Toast Not Showing?
- Check if `ui-improvements.js` is loaded
- Check browser console for errors
- Verify Toast class is initialized
- Check if z-index is sufficient

### Cart Not Updating?
- Check if localStorage is enabled
- Open DevTools → Application → LocalStorage
- Check browser console for errors
- Clear cache and refresh page

### Mobile Menu Not Working?
- Check if `ui-improvements.js` is loaded
- Check menu HTML structure
- Verify touch targets are clickable
- Test on actual mobile device

---

## File Structure

```
assets/
├── css/
│   ├── global.css                 /* Base styles */
│   ├── header.css                 /* Header styling */
│   ├── navigation.css             /* Nav styling */
│   ├── homepage.css               /* Homepage specific */
│   ├── products.css               /* Products page */
│   ├── cards.css                  /* Card design system */
│   ├── card-variations.css        /* Design variations */
│   └── ui-improvements.css ✨     /* NEW - All UX/UI improvements */
└── js/
    ├── global.js                  /* Global scripts */
    ├── homepage.js                /* Homepage JS */
    ├── products.js                /* Products JS */
    └── ui-improvements.js ✨      /* NEW - All UX/UI features */
```

---

## Version History

### v2.0 (UI/UX Improvements) ✨
- Added responsive card grid
- Added skeleton loaders
- Added ripple button effects
- Added toast notifications
- Added cart management system
- Added filter management
- Added mobile enhancements
- Added scroll animations
- Added keyboard navigation

### v1.0 (Initial Release)
- Card design system
- Product pages
- Basic navigation
- Search functionality

---

**Last Updated**: 2025-11-29
**Status**: Production Ready ✅
