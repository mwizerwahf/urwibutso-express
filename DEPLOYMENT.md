# Deployment Guide - UrwibutsoExpress

## 🎯 From Development to Production

### Phase 1: Pre-Deployment Checklist

#### Security

- [ ] Change admin credentials
- [ ] Update database password
- [ ] Install SSL certificate
- [ ] Set up HTTPS redirects
- [ ] Update CSRF token expiration
- [ ] Enable error logging
- [ ] Disable debug mode

#### Performance

- [ ] Optimize images
- [ ] Minify CSS and JavaScript
- [ ] Set up caching headers
- [ ] Enable gzip compression
- [ ] Configure CDN for static assets

#### Functionality

- [ ] Integrate real payment gateway (MTN MoMo)
- [ ] Integrate Airtel Money API
- [ ] Set up SMS notifications
- [ ] Configure email service
- [ ] Test all payment flows
- [ ] Verify database backups

#### SEO & Analytics

- [ ] Add Google Analytics
- [ ] Set up robots.txt
- [ ] Create sitemap.xml
- [ ] Add meta descriptions
- [ ] Configure search console

---

### Phase 2: Hosting Setup

#### Option 1: Shared Hosting (Budget-Friendly)

1. **Choose Provider**: Hostinger, Bluehost, or local Rwanda host
2. **Upload Files**:
   ```bash
   FTP/SFTP to /public_html/urwibutso_exx/
   ```
3. **Create Database**:
   - Via hosting control panel (cPanel, Plesk)
   - Import schema.sql
4. **Update Config**:
   - Set database credentials
   - Update file paths

#### Option 2: VPS (Recommended)

1. **Server Setup**:

   ```bash
   # Ubuntu 20.04 LTS or newer
   sudo apt update && sudo apt upgrade
   sudo apt install apache2 mysql-server php7.4 php-mysql
   sudo apt install ssl-cert
   ```

2. **Configure Apache**:

   ```bash
   sudo a2enmod rewrite
   sudo systemctl restart apache2
   ```

3. **Set Permissions**:
   ```bash
   sudo chown -R www-data:www-data /var/www/html/urwibutso_exx/
   sudo chmod -R 755 /var/www/html/urwibutso_exx/
   chmod 775 /var/www/html/urwibutso_exx/assets/images/
   ```

#### Option 3: Cloud (AWS, Google Cloud, Azure)

- Deploy via Docker container or managed services
- Use RDS for managed MySQL
- Implement auto-scaling if needed

---

### Phase 3: Database Migration

```bash
# On production server:
# 1. Create database
mysql -u root -p < database/schema.sql

# 2. Load test data
# Access via browser: http://your-domain/urwibutso_exx/database/seed.php

# 3. Backup regularly
mysqldump -u root -p urwibutso_express > backup_$(date +%Y%m%d).sql

# 4. Set up automated backups
# Use cron job to backup daily
```

---

### Phase 4: SSL/HTTPS Setup

#### Using Let's Encrypt (Free)

```bash
# On server with certbot:
sudo certbot certonly --standalone -d yourdomain.com
sudo certbot certonly --standalone -d www.yourdomain.com

# Configure Apache:
sudo nano /etc/apache2/sites-available/default-ssl.conf

# Enable SSL:
sudo a2enmod ssl
sudo a2ensite default-ssl
sudo systemctl restart apache2
```

#### Update Config Files

```php
// database/config.php - add SSL verification
define('DB_OPTIONS', PDO::MYSQL_ATTR_SSL_CA => '/path/to/ca-cert.pem');

// Force HTTPS redirect
header("Strict-Transport-Security: max-age=31536000");
if (empty($_SERVER['HTTPS']) || $_SERVER['HTTPS'] === "off") {
    $redirect = 'https://' . $_SERVER['HTTP_HOST'] . $_SERVER['REQUEST_URI'];
    header('Location: ' . $redirect);
    exit;
}
```

---

### Phase 5: Payment Gateway Integration

#### MTN MoMo API Integration

```php
// api/payment/mtn_momo.php
class MTNMoMoPayment {
    private $apiKey = "your-api-key";
    private $apiUrl = "https://api.mtn.co.rw/...";

    public function processPayment($phone, $amount, $orderId) {
        // Implementation
        $response = $this->makeRequest($phone, $amount, $orderId);
        return $response;
    }
}
```

#### Airtel Money Integration

```php
// api/payment/airtel_money.php
class AirtelMoneyPayment {
    private $apiKey = "your-api-key";

    public function processPayment($phone, $amount, $orderId) {
        // Implementation
    }
}
```

---

### Phase 6: Email & SMS Setup

#### SMTP Configuration

```php
// Config for email notifications
define('MAIL_HOST', 'smtp.gmail.com');
define('MAIL_PORT', 587);
define('MAIL_USERNAME', 'your-email@gmail.com');
define('MAIL_PASSWORD', 'your-app-password');

// Send order confirmation
mail($customer_email, "Order #$orderId Confirmed",
     "Your order has been placed successfully...");
```

#### SMS Notifications (AfricasTalking)

```php
// api/notifications/send_sms.php
class SMSNotifier {
    public function notifyCustomer($phone, $orderId) {
        $message = "Your order #$orderId is being prepared at Nyirangarama";
        // Send via AfricasTalking API
    }

    public function notifyStaff($orderId) {
        // Alert staff of new order
    }
}
```

---

### Phase 7: Monitoring & Maintenance

#### Log Files

```bash
# Monitor errors
tail -f /var/log/apache2/error.log
tail -f /var/log/apache2/access.log

# Application logs
tail -f /var/www/html/urwibutso_exx/logs/error.log
```

#### Automated Backups (Cron)

```bash
# Add to crontab
# Daily backup at 2 AM
0 2 * * * mysqldump -u root -p[password] urwibutso_express > /backup/db_$(date +\%Y\%m\%d).sql

# Weekly file backup
0 3 * * 0 tar -czf /backup/www_$(date +\%Y\%m\%d).tar.gz /var/www/html/urwibutso_exx/
```

#### Monitoring Tools

```bash
# Install monitoring
sudo apt install htop
sudo apt install net-tools

# Monitor uptime
sudo apt install monit

# Automated alerts
# Email notifications for downtime
```

---

### Phase 8: Performance Optimization

#### Apache Configuration

```apache
# Enable caching
<IfModule mod_expires.c>
    ExpiresActive On
    ExpiresByType image/jpeg "access plus 1 month"
    ExpiresByType image/gif "access plus 1 month"
    ExpiresByType text/css "access plus 1 week"
</IfModule>

# Enable compression
<IfModule mod_deflate.c>
    AddOutputFilterByType DEFLATE text/html text/plain text/xml
    AddOutputFilterByType DEFLATE text/css text/javascript
</IfModule>
```

#### PHP Optimization

```php
// php.ini settings
upload_max_filesize = 50M
post_max_size = 50M
max_execution_time = 300
memory_limit = 256M

// Enable OpCache for performance
opcache.enable=1
opcache.memory_consumption=128
```

---

### Phase 9: Testing on Production

#### Smoke Tests

```bash
# Test homepage loads
curl -I https://yourdomain.com/urwibutso_exx/

# Test API endpoint
curl https://yourdomain.com/urwibutso_exx/api/get_products.php

# Test payment flow
# Test admin login
# Test cart functionality
```

#### Load Testing

```bash
# Install Apache Bench
sudo apt install apache2-utils

# Run load test
ab -n 1000 -c 10 https://yourdomain.com/urwibutso_exx/
```

---

### Phase 10: Domain & DNS

1. **Register Domain**
   - Register `urwibutsoexpress.rw` with Rwandan domain registrar
2. **DNS Configuration**

   ```
   A Record: yourdomain.com → your.server.ip
   www CNAME: yourdomain.com
   MX Record: For email (if needed)
   ```

3. **Update Application**
   ```php
   // Update URLs in application
   define('SITE_URL', 'https://urwibutsoexpress.rw');
   ```

---

### Phase 11: Go Live Checklist

- [ ] Database migrated and tested
- [ ] All files uploaded and permissions set
- [ ] SSL certificate installed
- [ ] Payment gateways integrated and tested
- [ ] Admin account secured
- [ ] Backup system configured
- [ ] Monitoring active
- [ ] Email/SMS notifications working
- [ ] Analytics configured
- [ ] Robots.txt and sitemap.xml added
- [ ] 404 error page customized
- [ ] Performance optimized
- [ ] Load testing passed
- [ ] Security audit completed
- [ ] Legal pages (Privacy, Terms) added

---

### Phase 12: Post-Launch

#### First Week

- Monitor error logs daily
- Check order processing
- Verify payment confirmations
- Test customer experience
- Gather user feedback

#### First Month

- Analyze traffic patterns
- Optimize slow pages
- Fix reported bugs
- Expand product catalog
- Launch marketing campaign

#### Ongoing

- Weekly backups verification
- Monthly security updates
- Quarterly performance reviews
- Continuous user experience improvements

---

## Emergency Procedures

### Database Restore

```bash
# If database corrupted
mysql -u root -p urwibutso_express < backup_latest.sql
```

### Website Rollback

```bash
# If issues occur
tar -xzf backup_www_previous.tar.gz -C /var/www/html/
systemctl restart apache2
```

### Emergency Contact

- Admin: admin@urwibutsoexpress.rw
- Support: support@urwibutsoexpress.rw
- Emergency: +250 XXX XXX XXX

---

**Ready for launch! 🚀**
