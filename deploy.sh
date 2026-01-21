#!/bin/bash

set -e

echo "Checking Docker..."
docker --version >/dev/null 2>&1 || { echo "Docker not installed"; exit 1; }

echo "Stopping old containers..."
docker-compose down -v

echo "Building and starting containers..."
docker-compose up --build -d

echo "Waiting for services..."
sleep 5

echo "[SUCCESS] Application is live at http://localhost"
