#!/bin/bash
# Update system
sudo yum update -y

# Install Apache (httpd)
sudo yum install -y httpd

# Enable and start the Apache service
sudo systemctl enable httpd
sudo systemctl start httpd

# Create a simple webpage
echo "<h1>Hello from Terraform + Apache + CentOS!</h1>" | sudo tee /var/www/html/index.html

# Restart Apache
sudo systemctl restart httpd
