#!/bin/bash
set -e

dnf update -y
dnf install -y git yum-utils

# Add official Docker repo (IMPORTANT FIX)
yum-config-manager --add-repo https://download.docker.com/linux/centos/docker-ce.repo

# Install Docker
dnf install -y docker-ce docker-ce-cli containerd.io

# Start Docker
systemctl daemon-reload
systemctl enable --now docker

# Verify Docker
docker --version

# Install Docker Compose
curl -L "https://github.com/docker/compose/releases/latest/download/docker-compose-linux-x86_64" \
-o /usr/local/bin/docker-compose

chmod +x /usr/local/bin/docker-compose

/usr/local/bin/docker-compose version

# Jenkins setup
mkdir -p /opt/jenkins
cd /opt/jenkins

rm -rf jenkins-docker-compose

git clone https://github.com/nallamsrikanth2/jenkins-docker-compose.git
cd jenkins-docker-compose

/usr/local/bin/docker-compose up -d