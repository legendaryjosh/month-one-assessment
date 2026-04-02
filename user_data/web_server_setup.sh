#!/bin/bash
yum update -y
yum install -y httpd
systemctl start httpd
systemctl enable httpd

echo "<h1>Instance ID: $(curl http://169.254.169.254/latest/meta-data/instance-id)</h1>" > /var/www/html/index.html

# Set password for ec2-user
echo "ec2-user:Password123" | chpasswd

# Enable password authentication
sed -i 's/PasswordAuthentication no/PasswordAuthentication yes/' /etc/ssh/sshd_config
systemctl restart sshd