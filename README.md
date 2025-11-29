# UrwibutsoExpress - Pre-Order Ecommerce Platform

A modern, mobile-first web platform for Urwibutso passengers to pre-order products while traveling, ensuring zero-wait pickup at Nyirangarama stop.

## 🚀 Features

### Passenger Side

- ✅ **Mobile-First Design** - Optimized for smartphone browsing
- ✅ **Hero Slider** - Autolooping promotional carousel with animations
- ✅ **Product Browsing** - Browse by category (Breakfast, Lunch, Snacks, Beverages)
- ✅ **Advanced Search** - Real-time search with filters
- ✅ **Filtering System** - Price range, categories, sorting options
- ✅ **Shopping Cart** - Add/remove items with quantity controls
- ✅ **Checkout Flow** - Multi-step checkout with validation
- ✅ **Payment Methods** - MTN MoMo, Airtel Money, Card payment support
- ✅ **Order Tracking** - Vehicle plate number based order matching
- ✅ **Responsive Design** - Seamless experience on mobile, tablet, desktop

### Admin Side

- ✅ **Admin Dashboard** - Real-time statistics and order overview
- ✅ **Order Management** - View and update order status (Preparing → Ready → Delivered)
- ✅ **Product Management** - Add/edit/delete products with images
- ✅ **Category Management** - Organize products by category
- ✅ **Admin Access Control** - Secure login authentication

## 📁 Project Structure

```
urwibutso_exx/
├── assets/
│   ├── css/
│   │   ├── global.css          # Global styles & variables
│   │   ├── header.css          # Header & navigation styles
│   │   ├── navigation.css      # Mobile nav & footer
│   │   ├── homepage.css        # Hero slider & categories
│   │   ├── products.css        # Products page & filters
│   │   ├── cart.css            # Cart page styles
│   │   └── checkout.css        # Payment & checkout styles
│   ├── js/
│   │   ├── global.js           # Utility functions & cart logic
│   │   ├── navigation.js       # Search & filter functionality
│   │   ├── cart.js             # Cart interactions
│   │   ├── homepage.js         # Hero slider animation
│   │   ├── products.js         # Product loading & filtering
│   │   └── checkout.js         # Payment flow & order submission
│   └── images/                 # Product images & assets
├── database/
│   ├── config.php              # Database connection & helpers
│   └── schema.sql              # Database tables & structure
├── api/
│   ├── get_products.php        # Product API endpoint
│   └── get_categories.php      # Categories API endpoint
├── includes/
│   ├── header.php              # Global header component
│   └── footer.php              # Global footer component
├── admin/
│   ├── login.php               # Admin login page
│   ├── dashboard.php           # Admin statistics dashboard
│   └── logout.php              # Logout handler
├── index.php                   # Homepage with hero slider
├── products.php                # Products listing page
├── search.php                  # Search results page
├── cart.php                    # Shopping cart page
├── checkout.php                # Multi-step checkout
├── preorder.php                # Quick pre-order entry
├── about.php                   # About us page
└── contact.php                 # Contact page
```

## 🛠 Technologies

- **Backend**: PHP 7.4+
- **Database**: MySQL 5.7+
- **Frontend**: HTML5, CSS3, Vanilla JavaScript (No frameworks!)
- **Design**: Mobile-first, responsive, modern UI

## 📊 Database Schema

Tables:

- `users` - User accounts
- `categories` - Product categories
- `products` - Product listings
- `product_images` - Multiple images per product
- `product_modifiers` - Custom options (e.g., "Add cheese")
- `orders` - Customer orders
- `order_items` - Items in orders
- `payments` - Payment records
- `transport_plates` - Vehicle plate database for autocomplete

## 🚀 Installation & Setup

### 1. Prerequisites

- XAMPP or similar PHP development environment
- MySQL server running
- Modern web browser

### 2. Database Setup

```bash
# Open phpMyAdmin or MySQL CLI
# Run the schema
mysql -u root < database/schema.sql
```

### 3. Configuration

Edit `database/config.php`:

```php
define('DB_HOST', 'localhost');
define('DB_USER', 'root');
define('DB_PASS', ''); // Your MySQL password
define('DB_NAME', 'urwibutso_express');
```

### 4. File Permissions

Ensure the `assets/images/` folder is writable:

```bash
chmod 755 assets/images/
```

### 5. Access the Application

- **Customer**: http://localhost/urwibutso_exx/
- **Admin**: http://localhost/urwibutso_exx/admin/login.php

## 🔑 Default Admin Credentials (Demo)

- **Email**: admin@urwibutso.rw
- **Password**: admin123

⚠️ **IMPORTANT**: Change these credentials in production!

## 📱 Key Pages

### Public Pages

- `/` - Homepage with hero slider and product categories
- `/products.php` - Full product catalog with advanced filters
- `/search.php` - Search results with filtering
- `/cart.php` - Shopping cart with totals
- `/checkout.php` - Multi-step payment checkout
- `/preorder.php` - Quick plate number entry
- `/about.php` - About the service
- `/contact.php` - Contact information

### Admin Pages

- `/admin/login.php` - Admin authentication
- `/admin/dashboard.php` - Dashboard with statistics
- `/admin/products.php` - Product management
- `/admin/categories.php` - Category management
- `/admin/orders.php` - Order management & tracking

## 💳 Payment Flow

1. **Customer enters order details** - Name, plate number, direction
2. **Selects payment method** - MTN MoMo, Airtel Money, or Card
3. **Enters payment credentials** - Phone/Card details (validated)
4. **Confirms order** - Reviews all details before payment
5. **Payment processed** - Simulated payment processing
6. **Order confirmed** - Receives order ID for reference
7. **Admin notified** - Order appears in admin dashboard
8. **Staff prepares order** - Mark as "Preparing" then "Ready"
9. **Passenger receives** - Collects at Nyirangarama stop

## 🎨 Design Highlights

- **Smooth Animations** - Transitions, micro-interactions, loading states
- **Color-Coded Status** - Orders visualized with status badges
- **Mobile Optimization** - Touch-friendly buttons, readable fonts
- **Accessibility** - Semantic HTML, ARIA labels, keyboard navigation
- **Performance** - Lazy loading images, minimal CSS/JS files
- **Security** - SQL injection protection, CSRF tokens, input validation

## 🔒 Security Features

- Prepared SQL statements to prevent SQL injection
- Input sanitization and validation
- CSRF token protection on forms
- Password hashing for admin accounts
- Session management for user authentication
- HTTPS ready (configure SSL in production)

## 📈 Future Enhancements

- Real payment gateway integration (MoMo API, Airtel integration)
- SMS notifications to customers & staff
- Google Maps integration for bus tracking
- Real-time order status updates via WebSocket
- Loyalty rewards program
- Inventory management system
- Staff management system
- Analytics dashboard
- Multi-language support

## 📞 Support

For issues or questions:

- Email: info@urwibutsoexpress.rw
- Phone: +250 XXX XXX XXX
- Location: Nyirangarama Stop, Kigali

## 📄 License

All rights reserved © 2025 UrwibutsoExpress

---

**Ready to revolutionize passenger shopping experience! 🚌**
