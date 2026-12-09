#!/bin/bash
yum install -y httpd
echo "<html><h1>Telusko Learning ...</h1></html>" > /var/www/html/index.html
systemctl enable --now httpd
