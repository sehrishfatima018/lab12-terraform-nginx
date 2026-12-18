#!/bin/bash
dnf update -y
dnf install -y httpd
systemctl start httpd
systemctl enable httpd
hostnamectl set-hostname myapp-webserver

TOKEN=$(curl -s -X PUT "http://169.254.169.254/latest/api/token" \
    -H "X-aws-ec2-metadata-token-ttl-seconds: 21600")
META=http://169.254.169.254/latest/meta-data

{
  echo "<h1>Welcome to My Web Server</h1>"
  echo "<h2>Hostname: $(hostname)</h2>"
  echo "<h2>Private IP: $(curl -s -H "X-aws-ec2-metadata-token: $TOKEN" $META/local-ipv4)</h2>"
  echo "<h2>Public IP: $(curl -s -H "X-aws-ec2-metadata-token: $TOKEN" $META/public-ipv4)</h2>"
  echo "<h2>Public DNS: $(curl -s -H "X-aws-ec2-metadata-token: $TOKEN" $META/public-hostname)</h2>"
  echo "<h2>Deployed via Terraform</h2>"
} > /var/www/html/index.html
