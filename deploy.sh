#!/bin/bash

set -e

echo "starting infrastructure deployment"

if [ ! -f ~/.ssh/id_rsa ]; then
  echo "ssh key not found, creating one..."
  ssh-keygen -t rsa -b 4096 -f ~/.ssh/id_rsa -N ""
  echo "ssh key created"
else
  echo "ssh key already exists"
fi

if ! aws configure list-profiles | grep -q "default"; then
  echo "aws profile 'default' not found, please configure it first:"
  echo "aws configure --profile default"
  exit 1
fi

echo "initializing terraform..."
terraform init

echo "formatting terraform files..."
terraform fmt

echo "validating terraform configuration..."
terraform validate

echo "creating deployment plan..."
terraform plan -out=tfplan

read -p "do you want to apply this plan? (yes/no): " confirm
if [ "$confirm" != "yes" ]; then
  echo "deployment cancelled"
  rm -f tfplan
  exit 0
fi

echo "applying infrastructure changes..."
terraform apply tfplan

rm -f tfplan

echo ""
echo "deployment completed successfully"
echo ""
echo "infrastructure details:"
echo "======================"
terraform output

echo ""
echo "next steps:"
echo "1. use the load balancer dns to access your app"
echo "2. use the redis endpoint in your app configuration"
echo "3. update github secrets with new instance ips if they changed"
echo ""
echo "to destroy infrastructure later: terraform destroy"
