#!/bin/bash

set -e

cd /var/www/flaskapp

echo "Pulling latest changes..."
git pull origin main

echo "Installing dependencies..."
./venv/bin/pip install -r requirements.txt

echo "Restarting TAUTH application..."
sudo systemctl restart tauth

echo "Checking application status..."
sudo systemctl is-active tauth

echo "Deployment completed successfully!"g