#!/bin/bash
# vm-bootstrap.sh - Installs requirements and pulls backend API code on the VM

echo "Starting bootstrapping script..."
sudo apt-get update -y
sudo apt-get install -y git curl nodejs npm python3 python3-pip

echo "Environment initialized. Bootstrapping finished."
