#!/bin/bash
# Script to install Docker, Docker Compose, and clone a GitHub repository on an EC2 instance

# Update system packages
sudo apt update -y

# Install required dependencies
sudo apt install -y apt-transport-https ca-certificates curl software-properties-common git

# Add Docker GPG key and repository
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo apt-key add -
sudo add-apt-repository \
  "deb [arch=$(dpkg --print-architecture)] https://download.docker.com/linux/ubuntu \
  $(lsb_release -cs) stable"

# Install Docker
sudo apt update -y
sudo apt install -y docker-ce docker-ce-cli containerd.io

# Enable and start Docker
sudo systemctl enable docker
sudo systemctl start docker

# Add current user to docker group
sudo usermod -aG docker $USER

# Install Docker Compose
DOCKER_COMPOSE_VERSION="2.27.0"
sudo curl -L "https://github.com/docker/compose/releases/download/v${DOCKER_COMPOSE_VERSION}/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose
sudo chmod +x /usr/local/bin/docker-compose

# Verify installation
docker --version
docker-compose --version

# Clone GitHub repository
GITHUB_REPO_URL="https://github.com/mostafagheta/DevOPs_project"
DEST_DIR="/home/ubuntu/app" 
git clone "$GITHUB_REPO_URL" "$DEST_DIR"

echo "Installation and repository setup complete."
