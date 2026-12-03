#!/bin/bash

# EdgeNet Raspberry Pi Deployment Script

echo "Starting EdgeNet deployment on Raspberry Pi..."

# Create necessary directories
mkdir -p results logs

# Check if Docker is installed
if ! command -v docker &> /dev/null; then
    echo "Docker not found. Installing Docker..."
    curl -fsSL https://get.docker.com -o get-docker.sh
    sudo sh get-docker.sh
    sudo usermod -aG docker $USER
    echo "Please log out and log back in for Docker permissions to take effect"
    exit 1
fi

# Check if Docker Compose is installed
if ! command -v docker-compose &> /dev/null; then
    echo "Docker Compose not found. Installing..."
    sudo pip3 install docker-compose
fi

# Build and run the container
echo "Building EdgeNet Docker image..."
docker-compose build

echo "Starting EdgeNet container..."
docker-compose up -d

echo "Deployment complete!"
echo "Check container status: docker-compose ps"
echo "View logs: docker-compose logs -f"
echo "Stop container: docker-compose down"