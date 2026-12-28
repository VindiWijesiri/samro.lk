<?php
/**
 * Email Configuration
 * 
 * Using hosting provider's SMTP server
 * Sends emails from info.samrogroup@gmail.com (or domain mailbox once configured)
 * 
 * NOTE: When running on cPanel (production), use 'localhost' as MAIL_HOST
 * since the mail server is on the same server. This avoids DNS/SSL issues.
 * If sending via Gmail SMTP, use 'smtp.gmail.com', port 587, encryption 'tls',
 * and a Gmail App Password.
 */

define('MAIL_HOST', 'localhost');
define('MAIL_PORT', 587);
define('MAIL_USERNAME', 'info.samrogroup@gmail.com');
define('MAIL_PASSWORD', 'CHANGE_ME_SMTP_PASSWORD');
define('MAIL_FROM_EMAIL', 'info.samrogroup@gmail.com');
define('MAIL_FROM_NAME', 'Samro International Holding (Pvt) Ltd');
define('MAIL_ENCRYPTION', ''); // Empty = auto-detect (SMTPAutoTLS will try TLS if available)
