
#!/bin/bash

set -eux

apt-get update

# Install Java and required packages
apt-get install -y \
  fontconfig \
  openjdk-21-jre \
  curl \
  wget \
  unzip

# Install Jenkins
install -m 0755 -d /etc/apt/keyrings

curl -fsSL \
  https://pkg.jenkins.io/debian-stable/jenkins.io-2023.key \
  -o /etc/apt/keyrings/jenkins-keyring.asc

echo "deb [signed-by=/etc/apt/keyrings/jenkins-keyring.asc] \
https://pkg.jenkins.io/debian-stable binary/" \
  > /etc/apt/sources.list.d/jenkins.list

apt-get update
apt-get install -y jenkins

# Install Docker
apt-get install -y docker.io

systemctl enable docker
systemctl start docker

usermod -aG docker jenkins

# Start Jenkins
systemctl enable jenkins
systemctl start jenkins
