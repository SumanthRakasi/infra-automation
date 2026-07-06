#!/usr/bin/env bash
# Run this inside WSL Ubuntu: bash install_tools.sh
set -euo pipefail

echo "== Updating apt =="
sudo apt-get update -y

echo "== Installing base deps =="
sudo apt-get install -y unzip curl gnupg software-properties-common python3-pip

echo "== Installing Terraform =="
wget -O- https://apt.releases.hashicorp.com/gpg | gpg --dearmor | sudo tee /usr/share/keyrings/hashicorp-archive-keyring.gpg > /dev/null
echo "deb [signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(lsb_release -cs) main" | sudo tee /etc/apt/sources.list.d/hashicorp.list
sudo apt-get update -y
sudo apt-get install -y terraform

echo "== Installing Ansible =="
sudo apt-get install -y ansible

echo "== Installing AWS CLI v2 =="
curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip"
unzip -o awscliv2.zip
sudo ./aws/install --update
rm -rf awscliv2.zip aws

echo "== Versions =="
terraform -version
ansible --version
aws --version
echo "All tools installed successfully."
