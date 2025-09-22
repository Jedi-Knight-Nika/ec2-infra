#!/bin/bash
apt update -y
apt install -y git curl

export HOME=/home/ubuntu

touch $HOME/.bashrc
chown ubuntu:ubuntu $HOME/.bashrc

curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.0/install.sh | bash
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"

source $HOME/.nvm/nvm.sh
nvm install 20
nvm use 20

npm install -g pm2

export HOME=/home/ubuntu
git config --global user.name "Project Deploy"
git config --global user.email "deploy@example.com"
git config --global credential.helper store

echo "https://USERNAME:TOKEN@github.com" >$HOME/.git-credentials
chown ubuntu:ubuntu $HOME/.git-credentials
chmod 600 $HOME/.git-credentials

cd $HOME
git clone https://github.com/USERNAME/REPOSITORY.git app
chown -R ubuntu:ubuntu app

cd app
npm install

# NOTE: thit path may change!
pm2 start src/bin/api.js --name "app-api"
