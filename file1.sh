#!/bin/bash
set -e  # Exit immediately if a command fails
echo "Updating package lists..."
sudo apt update -y
echo "📦 Installing git on Debian/Ubuntu..."
sudo apt install -y git
echo "✅ git installed successfully!"
git --version
echo "📦 Installing docker on Debian/Ubuntu..."
sudo apt install -y docker.io
echo "✅ docker installed successfully!"
docker --version
echo "📦 Installing Ansible on Debian/Ubuntu..."
sudo apt install -y software-properties-common
sudo add-apt-repository --yes --update ppa:ansible/ansible
sudo apt update -y
sudo apt install -y ansible
echo "✅ ansible installed successfully!"
ansible --version
echo "📦 Installing OpenJDK 11 (Java)..."
sudo apt install -y openjdk-11-jdk
echo "✅ Java installed successfully!"
java -version 
echo "📦 Installing Jenkins on Debian/Ubuntu..."
sudo mkdir -p /etc/apt/keyrings
sudo wget -O /etc/apt/keyrings/jenkins-keyring.asc https://pkg.jenkins.io/debian-stable/jenkins.io-2023.key
echo "deb [signed-by=/etc/apt/keyrings/jenkins-keyring.asc] https://pkg.jenkins.io/debian-stable binary/" | sudo tee /etc/apt/sources.list.d/jenkins.list > /dev/null
sudo apt-get update -y
sudo apt-get install -y jenkins
sudo systemctl start jenkins
sudo systemctl enable jenkins
echo "✅ Jenkins installed and service started!"
echo "Jenkins initial admin password:"
sudo cat /var/lib/jenkins/secrets/initialAdminPasswordm
