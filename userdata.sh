#!/bin/bash
# Set the server's hostname dynamically from the variable passed by Terraform
hostnamectl set-hostname ${myserver}

# Update the operating system
dnf update -y

# Install Docker
dnf install docker -y

# Start and enable Docker so it runs at boot
systemctl start docker
systemctl enable docker

# Give the ec2-user permission to use Docker without sudo
usermod -a -G docker ec2-user

# Install Docker Compose (tool for managing multi-container apps)
curl -SL https://github.com/docker/compose/releases/download/v2.33.1/docker-compose-linux-x86_64 -o /usr/local/bin/docker-compose
chmod +x /usr/local/bin/docker-compose
