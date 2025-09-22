## Prerequisites

### Install Terraform

**Mac:**
```bash
brew install terraform
```

**Linux:**
```bash
wget -O- https://apt.releases.hashicorp.com/gpg | sudo gpg --dearmor -o /usr/share/keyrings/hashicorp-archive-keyring.gpg
echo "deb [signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(lsb_release -cs) main" | sudo tee /etc/apt/sources.list.d/hashicorp.list
sudo apt update && sudo apt install terraform
```

**Windows:**
Only Gods knows

### Install AWS CLI

**Mac:**
```bash
brew install awscli
```

**Linux:**
```bash
curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip"
unzip awscliv2.zip
sudo ./aws/install
```

**Windows:**
Only Gods knows

## Setup

1. Configure AWS profile:
```bash
aws configure --profile someprofile
```

2. Deploy infrastructure:
```bash
chmod +x deploy.sh
./deploy.sh
```

## What Gets Created

- 2 EC2 instances (t3.large + t3.medium)
- Load balancer
- Elasticache redis
- VPC with public/private subnets

## After Deployment

Use the outputs to configure your app:
- **Load balancer DNS**: api url
- **Elasticache redis endpoint**: for app cache connection

For manual setup, run: `ssh -i ~/.ssh/id_rsa ubuntu@[ip]`

## Cleanup

```bash
terraform destroy
```
