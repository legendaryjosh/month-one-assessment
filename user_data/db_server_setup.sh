#!/bin/bash
yum update -y
amazon-linux-extras enable postgresql14
yum install -y postgresql-server
postgresql-setup initdb
systemctl start postgresql
systemctl enable postgresql

# Set password for ec2-user
echo "ec2-user:${password}" | chpasswd

# Enable password authentication
sed -i 's/PasswordAuthentication no/PasswordAuthentication yes/' /etc/ssh/sshd_config
systemctl restart sshd