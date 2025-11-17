# OCI Linux Instance Setup

This Terraform configuration creates a Linux instance on Oracle Cloud Infrastructure (OCI) with specifications similar to a Mac Mini M2 (4 cores, 16GB RAM).

## Prerequisites

Before you begin, you'll need:
1. An Oracle Cloud Infrastructure account
2. OCI CLI installed and configured
3. Terraform installed
4. An SSH key pair

## Step-by-Step Setup Guide

### Step 1: Install OCI CLI

#### On macOS (using Homebrew):
```bash
brew install oci-cli
```

#### Or using pip:
```bash
pip3 install oci-cli
```

#### Verify installation:
```bash
oci --version
```

### Step 2: Configure OCI CLI

1. **Get your OCI credentials:**
   - Log in to the [OCI Console](https://cloud.oracle.com/)
   - Go to Identity → Users → Your User
   - Click "API Keys" → "Add API Key"
   - Choose "Paste Public Key" or "Upload Public Key"
   - Copy the configuration shown (you'll need this)

2. **Run the OCI CLI setup:**
   ```bash
   oci setup config
   ```
   
   You'll be prompted for:
   - User OCID (from the API key page)
   - Tenancy OCID (from the API key page)
   - Region (e.g., `us-ashburn-1` or `us-phoenix-1`)
   - Path to your private key (default: `~/.oci/oci_api_key.pem`)
   - Fingerprint (from the API key page)
   - Passphrase (if your key has one)

3. **Generate an API key pair (if you haven't already):**
   ```bash
   mkdir -p ~/.oci
   openssl genrsa -out ~/.oci/oci_api_key.pem 2048
   openssl rsa -pubout -in ~/.oci/oci_api_key.pem -out ~/.oci/oci_api_key_public.pem
   chmod 600 ~/.oci/oci_api_key.pem
   ```

4. **Upload the public key to OCI:**
   - Copy the contents of `~/.oci/oci_api_key_public.pem`
   - In OCI Console: Identity → Users → Your User → API Keys → Add API Key
   - Paste the public key

### Step 3: Get Your Compartment OCID

1. In OCI Console, go to **Identity → Compartments**
2. Find or create a compartment for your resources
   - For nested compartments (e.g., `Julien_Lehmann / Linux-Desktop`), navigate to the parent compartment first, then select the target compartment
   - You need the OCID of the **target compartment** (e.g., `Linux-Desktop`), not the parent
3. Copy the OCID (it starts with `ocid1.compartment.oc1..`)

### Step 4: Install Terraform

#### On macOS (using Homebrew):
```bash
brew install terraform
```

#### Verify installation:
```bash
terraform version
```

### Step 5: Set Up Your SSH Key

If you don't have an SSH key pair:
```bash
ssh-keygen -t ed25519 -C "your-email@example.com"
# Or use RSA: ssh-keygen -t rsa -b 4096 -C "your-email@example.com"
```

Get your public key:
```bash
cat ~/.ssh/id_ed25519.pub
# Or: cat ~/.ssh/id_rsa.pub
```

### Step 6: Configure Terraform Variables

1. Copy the example variables file:
   ```bash
   cp terraform.tfvars.example terraform.tfvars
   ```

2. Edit `terraform.tfvars` and fill in:
   - `tenancy_ocid`: From OCI Console → Tenancy Details
   - `user_ocid`: From your user profile in OCI Console
   - `fingerprint`: From the API key you created
   - `private_key_path`: Path to your OCI API private key (usually `~/.oci/oci_api_key.pem`)
   - `region`: Your preferred region
   - `compartment_ocid`: The compartment OCID from Step 3
   - `ssh_public_key`: Contents of your SSH public key file

### Step 7: Initialize Terraform

```bash
terraform init
```

This downloads the OCI provider plugin.

### Step 8: Review the Plan

```bash
terraform plan
```

This shows what resources will be created without actually creating them.

### Step 9: Apply the Configuration

```bash
terraform apply
```

Type `yes` when prompted. This will create:
- A Virtual Cloud Network (VCN)
- An Internet Gateway
- A Subnet
- Security Lists (allowing SSH)
- A Compute Instance with Ubuntu 22.04

### Step 10: Connect to Your Instance

After Terraform completes, it will output the SSH command. You can also get it with:

```bash
terraform output ssh_command
```

Then connect:
```bash
ssh -i ~/.ssh/id_ed25519 ubuntu@<public-ip>
# Or: ssh -i ~/.ssh/id_rsa ubuntu@<public-ip>
```

## Instance Specifications

The default configuration creates an instance with:
- **Shape**: VM.Standard.E4.Flex (flexible shape)
- **OCPUs**: 4 cores (equivalent to Mac Mini M2)
- **Memory**: 16 GB (equivalent to Mac Mini M2)
- **OS**: Ubuntu 22.04 LTS

You can adjust these in `terraform.tfvars`.

## Useful Commands

- **View outputs**: `terraform output`
- **View instance IP**: `terraform output instance_public_ip`
- **Destroy resources**: `terraform destroy` (⚠️ This deletes everything!)

## Cost Considerations

- The VM.Standard.E4.Flex shape with 4 OCPUs and 16GB RAM is a paid shape
- Consider using Always Free tier shapes if available:
  - `VM.Standard.E2.1.Micro` (1 OCPU, 1GB RAM) - Always Free
- Check OCI pricing for current rates

## Troubleshooting

### "Authentication failed"
- Verify your API key is correctly uploaded to OCI
- Check that `private_key_path` in `terraform.tfvars` is correct
- Ensure the fingerprint matches

### "Compartment not found"
- Verify the `compartment_ocid` is correct
- Ensure you have permissions to create resources in that compartment

### "Shape not available"
- Some shapes may not be available in all regions or availability domains
- Try a different region or check available shapes in the OCI Console

## Next Steps

Once connected to your instance:
1. Update packages: `sudo apt update && sudo apt upgrade -y`
2. Install your preferred tools
3. Set up your development environment
4. Configure firewall if needed

Enjoy your Linux instance! 🐧

