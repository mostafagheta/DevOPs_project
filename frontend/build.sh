#!/bin/bash

# Get public IP (from an API)
LOCAL_IP=$(hostname -I | awk '{print $1}')

# Export it as environment variable
export LOCAL_IP

echo "Detected Local IP: $LOCAL_IP"

docker build --build-arg LOCAL_IP=$LOCAL_IP  -t mostafagheta/p_frontend ./frontend
