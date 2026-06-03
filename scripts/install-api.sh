#!/bin/bash
# install-api.sh - Installs dependencies locally for development testing

echo "Installing local API dependencies..."
cd "$(dirname "$0")/../backend-api/node-api" && npm install
cd ../flask-api && pip install -r requirements.txt
echo "Dependencies installed."
