# QUICK START GUIDE - UrwibutsoExpress

## ⚡ 5-Minute Setup

### Step 1: Import Database

1. Open **phpMyAdmin** (usually at `http://localhost/phpmyadmin`)
2. Click **Import** tab
3. Select `database/schema.sql`
4. Click **Go**

✅ Database tables created!

### Step 2: Verify Configuration

Check `database/config.php`:

```php
define('DB_HOST', 'localhost');    // Usually correct
define('DB_USER', 'root');          // Adjust if different
define('DB_PASS', '');              // Your MySQL password
define('DB_NAME', 'urwibutso_express');
```

### Step 3: Access the Application

- **Customer Site**: http://localhost/urwibutso_exx/
- **Admin Panel**: http://localhost/urwibutso_exx/admin/login.php

### Step 4: Admin Login (Demo)

- Email: `admin@urwibutso.rw`
- Password: `admin123`

---

## 🎯 Testing the System

### As a Customer:

1. Visit homepage → See hero slider
2. Click "Menu" or "Browse Products"
3. Search for products (e.g., "juice")
4. Add items to cart
5. Go to cart and click "Proceed to Checkout"
6. Enter details:
   - Name: John Doe
   - Phone: +250 7XX XXX XXX
   - Plate: RAD 123 B
   - Direction: Kigali → Musanze
7. Select payment method (demo accepts all)
8. Review and complete order
9. See order confirmation with Order ID

### As Admin:

1. Login at `/admin/login.php`
2. View dashboard statistics
3. See recent orders in the table
4. Click "View Orders" to manage order statuses

---

## 📝 File Locations Cheat Sheet

| Feature         | File                     |
| --------------- | ------------------------ |
| Homepage        | `/index.php`             |
| Products List   | `/products.php`          |
| Shopping Cart   | `/cart.php`              |
| Checkout        | `/checkout.php`          |
| Admin Dashboard | `/admin/dashboard.php`   |
| Global Styles   | `/assets/css/global.css` |
| Product API     | `/api/get_products.php`  |
| Database Config | `/database/config.php`   |

---

## 🔧 Common Issues

### ❌ "Database connection failed"

**Solution**:

- Check `database/config.php` credentials
- Verify MySQL is running
- Make sure `urwibutso_express` database exists

### ❌ "Cart not showing items"

**Solution**:

- Ensure JavaScript is enabled
- Check browser's localStorage (F12 → Application → Storage)

### ❌ "Payment page not loading"

**Solution**:

- Clear browser cache
- Try incognito/private mode
- Check browser console for errors (F12 → Console)

---

## 🌟 Key Features to Try

### Mobile Experience

- Open on phone or tablet
- See responsive hamburger menu
- Try adding to cart
- Notice smooth animations

### Search & Filters

- Search for products (e.g., "akabanga")
- Use price range filters
- Try different sorting options
- See animated product cards

### Cart Management

- Increase/decrease quantities
- Remove items
- See total auto-update
- Clear entire cart

### Checkout Wizard

- Step-by-step form validation
- Multiple payment methods
- Order confirmation
- Success screen

---

## 📱 Screen Sizes to Test

- **Mobile**: 375px width (iPhone SE)
- **Tablet**: 768px width (iPad)
- **Desktop**: 1024px+ width (Full experience)

All should work smoothly with proper responsive design!

---

## 🚀 Ready for Production?

Before going live, update:

1. **Admin Credentials** (`admin/login.php`)

   - Change demo email/password
   - Hash passwords properly

2. **Database** (`database/config.php`)

   - Use production database credentials
   - Enable SSL connections

3. **Contact Information**

   - Update phone numbers
   - Update email addresses
   - Update physical address

4. **Payment Gateway** (`assets/js/checkout.js`)

   - Integrate real MTN MoMo API
   - Integrate real Airtel Money API
   - Add card payment processor

5. **SSL Certificate**

   - Buy and install SSL certificate
   - Update all links to HTTPS

6. **Error Logging**
   - Set up error logs
   - Configure monitoring
   - Set up alerts

---

## 📞 Need Help?

- Check `README.md` for full documentation
- Look in `admin/dashboard.php` for statistics
- Review order details in database
- Check browser console (F12) for JavaScript errors

---

**Happy selling! 🎉**
