#!/bin/bash

# Update package list
sudo apt-get update -y

# Install essential tools
sudo apt-get install -y curl unzip git python3-pip

# Install AWS CLI
curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip"
unzip awscliv2.zip
sudo ./aws/install
rm -rf aws awscliv2.zip

# Install Terraform
TERRAFORM_VERSION="1.9.5"
curl -fsSL https://releases.hashicorp.com/terraform/${TERRAFORM_VERSION}/terraform_${TERRAFORM_VERSION}_linux_amd64.zip -o terraform.zip
unzip terraform.zip
sudo mv terraform /usr/local/bin/
rm terraform.zip

# Install Ansible
sudo apt-get install -y ansible

# Install Docker CLI (client only)
sudo apt-get install -y docker.io

# Verify installations
echo "\n✅ AWS CLI version: $(aws --version)"
echo "✅ Terraform version: $(terraform -version | head -n 1)"
echo "✅ Ansible version: $(ansible --version | head -n 1)"
echo "✅ Docker CLI version: $(docker --version)"

echo "\n🎉 Setup Complete! You can now use AWS CLI, Terraform, Ansible, Python, Git inside Codespaces."
