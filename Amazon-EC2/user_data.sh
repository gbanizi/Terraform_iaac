#!/bin/bash
set -e

# Update packages and install Apache (httpd) on Amazon Linux 2023 using dnf
dnf update -y
dnf install -y httpd

# Start Apache immediately and enable it across reboots
systemctl enable --now httpd

# Create a simple static landing page served by Apache
cat <<'HTML' > /var/www/html/index.html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Amazon-EC2 Static Site</title>
</head>
<body>
  <h1>Amazon Linux 2023 Static Website</h1>
  <p>Provisioned with Terraform on a Free Tier t3.micro EC2 instance.</p>
</body>
</html>
HTML
