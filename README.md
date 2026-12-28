# Samro International Holding (Pvt) Ltd — SAMRO.LK

Electrical items, agriculture equipment, irrigation & water supplies, building & house construction materials, road construction services, and machinery supplies.

**Domain:** https://www.samro.lk  
**Company:** Samro International Holding (Pvt) Ltd  
**Director:** Hetti Arachchige Don Lalith Jayasekara  
**Email:** info.samrogroup@gmail.com / lalithdjayasekara@gmail.com  
**Hotline:** 071 279 4578 / 034 315 5222 / 076 763 0642  
**Office Address:** 192/1, Neboda Road, Mathugama

## Admin Login
Email: info.samrogroup@gmail.com  
Password: Admin@123 *(change immediately after first login)*

## Database Setup
Import `database/setup.sql` into MySQL (`samro_db`).

## Remaining Setup Before Launch
- `config/app.php`: Replace placeholder Facebook, Instagram, and TikTok URLs (`#`) when available
- `config/mail.php`: Set `MAIL_PASSWORD` (for Gmail SMTP use `smtp.gmail.com`, port `587`, `tls`, and a Gmail App Password)
- Admin → Site Settings: SMS gateway credentials & Google Analytics ID
- Admin → Payment Methods: live payment gateway credentials (DirectPay / PayHere / Koko / PayZy)

## Tech Stack
- PHP (Vanilla MVC)
- MySQL
- HTML/CSS/JS
- PHPMailer

## Features
- Product catalog with Electrical, Agriculture, Irrigation, Water Supply, Building & House Construction, and Machinery Supplies categories
- Dedicated Road Construction quote/inquiry service workflow
- Shopping cart & checkout
- Order tracking & warranty claims
- Customer accounts
- Admin dashboard
- WhatsApp integration
- Newsletter subscription
- Review system
