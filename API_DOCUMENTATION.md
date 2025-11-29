# UrwibutsoExpress API Documentation

## Overview

The UrwibutsoExpress API provides endpoints for retrieving products, categories, and managing orders.

## Base URL

```
http://localhost/urwibutso_exx/api/
```

## Endpoints

### 1. Get Products

**Endpoint**: `GET /api/get_products.php`

**Query Parameters**:

- `category` (string, optional) - Filter by category name (breakfast, lunch, snacks, beverages)
- `search` (string, optional) - Search product name or description
- `priceMin` (number, optional) - Minimum price (default: 0)
- `priceMax` (number, optional) - Maximum price (default: 999999)
- `sort` (string, optional) - Sort order:
  - `popular` (default) - Most popular items
  - `newest` - Recently added
  - `price_asc` - Low to high price
  - `price_desc` - High to low price
  - `name_asc` - A to Z
  - `name_desc` - Z to A
- `limit` (number, optional) - Items per page (default: 12)
- `offset` (number, optional) - Starting position (default: 0)

**Example Request**:

```
GET /api/get_products.php?category=breakfast&sort=price_asc&limit=10&offset=0
```

**Response**:

```json
{
  "success": true,
  "products": [
    {
      "id": 1,
      "name": "Akabanga",
      "category_id": 1,
      "category_name": "breakfast",
      "price": 2000,
      "discount_percentage": 0,
      "calculated_price": 2000,
      "preparation_time": 15,
      "primary_image": "/urwibutso_exx/assets/images/placeholder.svg",
      "images": ["/urwibutso_exx/assets/images/placeholder.svg"],
      "description": "Fresh Rwandan bread"
    }
  ],
  "count": 1
}
```

### 2. Get Categories

**Endpoint**: `GET /api/get_categories.php`

**Query Parameters**: None

**Example Request**:

```
GET /api/get_categories.php
```

**Response**:

```json
{
  "success": true,
  "categories": [
    {
      "id": 1,
      "name": "breakfast",
      "description": "🌅 breakfast",
      "image_url": "",
      "display_order": 0,
      "created_at": "2025-01-15 10:30:00"
    }
  ]
}
```

---

## JavaScript Functions

### Cart Management

Located in: `assets/js/global.js`

#### getCartItems()

Returns array of cart items from localStorage

```javascript
const cart = getCartItems();
// Returns: [{ productId, quantity, modifiers }, ...]
```

#### addToCart(productId, quantity, modifiers)

Adds item to cart

```javascript
addToCart(1, 2, { size: "large" });
```

#### removeFromCart(productId, modifiers)

Removes item from cart

```javascript
removeFromCart(1, { size: "large" });
```

#### updateCartItem(productId, quantity, modifiers)

Updates item quantity (or removes if quantity <= 0)

```javascript
updateCartItem(1, 5, {});
```

#### clearCart()

Empties the entire cart

```javascript
clearCart();
```

### Validation Functions

Located in: `assets/js/global.js`

#### validateEmail(email)

Validates email format

```javascript
if (validateEmail("user@example.com")) {
  // Valid email
}
```

#### validatePhone(phone)

Validates phone number format

```javascript
if (validatePhone("+250 7XX XXX XXX")) {
  // Valid phone
}
```

#### validatePlateNumber(plate)

Validates plate number format (e.g., "RAD 123 B")

```javascript
if (validatePlateNumber("RAD 123 B")) {
  // Valid plate
}
```

### Formatting Functions

#### formatCurrency(amount)

Formats amount as RWF currency

```javascript
formatCurrency(5000);
// Returns: "RFr 5,000"
```

#### formatDate(date)

Formats date as "Mon Day, Year"

```javascript
formatDate("2025-01-15");
// Returns: "Jan 15, 2025"
```

### UI Functions

#### showNotification(message, type)

Shows toast notification

- `type`: 'info', 'success', 'error', 'warning'

```javascript
showNotification("Added to cart!", "success");
```

#### lazyLoadImages()

Lazy loads images with data-src attribute

```javascript
lazyLoadImages();
```

---

## Database Schema

### Categories Table

```sql
CREATE TABLE categories (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    image_url VARCHAR(255),
    display_order INT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

### Products Table

```sql
CREATE TABLE products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    category_id INT NOT NULL,
    name VARCHAR(150) NOT NULL,
    description TEXT,
    price DECIMAL(10, 2) NOT NULL,
    discount_percentage INT DEFAULT 0,
    preparation_time INT DEFAULT 15,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (category_id) REFERENCES categories(id)
);
```

### Orders Table

```sql
CREATE TABLE orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_id VARCHAR(50) UNIQUE NOT NULL,
    plate_number VARCHAR(20) NOT NULL,
    customer_name VARCHAR(150) NOT NULL,
    customer_phone VARCHAR(20) NOT NULL,
    customer_email VARCHAR(255),
    total_amount DECIMAL(10, 2) NOT NULL,
    status ENUM('pending', 'preparing', 'ready', 'delivered', 'cancelled'),
    direction ENUM('kigali_to_musanze', 'musanze_to_kigali'),
    paid_at TIMESTAMP NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

---

## Error Handling

### HTTP Status Codes

- `200` - Success
- `400` - Bad request
- `404` - Not found
- `500` - Server error

### Error Response Format

```json
{
  "success": false,
  "message": "Error description"
}
```

---

## Rate Limiting

No rate limiting currently implemented. For production, consider adding:

- IP-based rate limiting
- User session rate limiting
- API key authentication

---

## Security Considerations

✅ **Implemented**:

- SQL injection prevention (prepared statements)
- CSRF token protection
- Input sanitization
- HTTPS ready

⚠️ **To Implement**:

- API key authentication
- Rate limiting
- CORS headers
- SSL certificate in production

---

## Example Usage

### Frontend: Load and Filter Products

```javascript
// Load breakfast items sorted by price
fetch("/urwibutso_exx/api/get_products.php?category=breakfast&sort=price_asc")
  .then((response) => response.json())
  .then((data) => {
    if (data.success) {
      data.products.forEach((product) => {
        // Display product
        console.log(product.name, product.price);
      });
    }
  });
```

### Frontend: Add Item to Cart

```javascript
// Add item to cart
addToCart(1, 2, {});

// Proceed to checkout
window.location.href = "/urwibutso_exx/checkout.php";
```

### Admin: Fetch Recent Orders

```javascript
fetch("/urwibutso_exx/api/get_orders.php?limit=10")
  .then((response) => response.json())
  .then((data) => {
    // Display orders in dashboard
    console.log(data.orders);
  });
```

---

## Version History

| Version | Date       | Changes             |
| ------- | ---------- | ------------------- |
| 1.0     | 2025-01-15 | Initial MVP release |

---

## Support

For API issues or questions:

- Email: dev@urwibutsoexpress.rw
- Check `QUICKSTART.md` for setup help
- Review `README.md` for full documentation
