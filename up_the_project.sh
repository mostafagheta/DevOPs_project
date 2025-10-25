#!/bin/bash

# ================================
#  Build the frontend image
# ================================
./frontend/build.sh
if [ $? -ne 0 ]; then
    echo "Frontend image build failed. Exiting."
    exit 1
fi  

# ================================
#  Build the backend image
# ================================
docker build -t mostafagheta/p_backend:latest ./backend
if [ $? -ne 0 ]; then
    echo "Backend image build failed. Exiting."
    exit 1
fi

# ================================
#  Start the Docker containers
# ================================
docker-compose up -d
if [ $? -ne 0 ]; then
    echo "Failed to start Docker containers. Exiting."
    exit 1
fi          
echo "Project is up and running!"