#!/bin/bash

# OCI CLI Setup Script for macOS
# This script helps install and configure OCI CLI

set -e

echo "🚀 OCI CLI Setup Script"
echo "======================"
echo ""

# Check if running on macOS
if [[ "$OSTYPE" != "darwin"* ]]; then
    echo "⚠️  This script is optimized for macOS. You may need to adjust for your OS."
fi

# Check for Homebrew
if ! command -v brew &> /dev/null; then
    echo "❌ Homebrew not found. Installing Homebrew..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
else
    echo "✅ Homebrew found"
fi

# Install OCI CLI
echo ""
echo "📦 Installing OCI CLI..."
if command -v oci &> /dev/null; then
    echo "✅ OCI CLI already installed: $(oci --version)"
else
    brew install oci-cli || pip3 install oci-cli
    echo "✅ OCI CLI installed"
fi

# Install Terraform
echo ""
echo "📦 Installing Terraform..."
if command -v terraform &> /dev/null; then
    echo "✅ Terraform already installed: $(terraform version | head -n 1)"
else
    brew install terraform
    echo "✅ Terraform installed"
fi

# Create OCI directory
echo ""
echo "📁 Setting up OCI directory..."
mkdir -p ~/.oci
echo "✅ OCI directory ready at ~/.oci"

# Check for existing API key
if [ -f ~/.oci/oci_api_key.pem ]; then
    echo "⚠️  API key already exists at ~/.oci/oci_api_key.pem"
    read -p "Do you want to generate a new one? (y/N): " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        echo "🔑 Generating new API key pair..."
        openssl genrsa -out ~/.oci/oci_api_key.pem 2048
        openssl rsa -pubout -in ~/.oci/oci_api_key.pem -out ~/.oci/oci_api_key_public.pem
        chmod 600 ~/.oci/oci_api_key.pem
        echo "✅ New API key pair generated"
        echo ""
        echo "📋 Your public key (copy this to OCI Console):"
        echo "---"
        cat ~/.oci/oci_api_key_public.pem
        echo "---"
    fi
else
    echo "🔑 Generating API key pair..."
    openssl genrsa -out ~/.oci/oci_api_key.pem 2048
    openssl rsa -pubout -in ~/.oci/oci_api_key.pem -out ~/.oci/oci_api_key_public.pem
    chmod 600 ~/.oci/oci_api_key.pem
    echo "✅ API key pair generated"
    echo ""
    echo "📋 Your public key (copy this to OCI Console):"
    echo "---"
    cat ~/.oci/oci_api_key_public.pem
    echo "---"
fi

# Check for SSH key
echo ""
echo "🔐 Checking SSH keys..."
if [ -f ~/.ssh/id_ed25519.pub ]; then
    echo "✅ SSH key found: ~/.ssh/id_ed25519.pub"
    echo "Your SSH public key:"
    cat ~/.ssh/id_ed25519.pub
elif [ -f ~/.ssh/id_rsa.pub ]; then
    echo "✅ SSH key found: ~/.ssh/id_rsa.pub"
    echo "Your SSH public key:"
    cat ~/.ssh/id_rsa.pub
else
    echo "⚠️  No SSH key found. Generating one..."
    read -p "Enter your email for SSH key: " email
    ssh-keygen -t ed25519 -C "$email" -f ~/.ssh/id_ed25519 -N ""
    echo "✅ SSH key generated"
    echo "Your SSH public key:"
    cat ~/.ssh/id_ed25519.pub
fi

echo ""
echo "✨ Setup complete!"
echo ""
echo "Next steps:"
echo "1. Go to OCI Console → Identity → Users → Your User → API Keys"
echo "2. Click 'Add API Key' and paste the public key shown above"
echo "3. Copy the configuration values shown in OCI Console"
echo "4. Run: oci setup config"
echo "5. Follow the README.md for Terraform setup"
echo ""

