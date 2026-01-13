#!/bin/bash
set -e

echo "🔹 Checking Terraform installation..."

# Check if Terraform is already installed
if command -v terraform &> /dev/null
then
    echo "✅ Terraform is already installed."
    terraform version
else
    echo "❌ Terraform not found. Installing Terraform..."
    
    # Specify Terraform version
    TERRAFORM_VERSION="1.6.0"

    # Download and install (Linux x64 example)
    wget https://releases.hashicorp.com/terraform/${TERRAFORM_VERSION}/terraform_${TERRAFORM_VERSION}_linux_amd64.zip
    unzip terraform_${TERRAFORM_VERSION}_linux_amd64.zip
    sudo mv terraform /usr/local/bin/
    rm terraform_${TERRAFORM_VERSION}_linux_amd64.zip

    echo "✅ Terraform ${TERRAFORM_VERSION} installed successfully."
    terraform version
fi

echo "🔹 Terraform setup complete."
