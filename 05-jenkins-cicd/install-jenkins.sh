#!/usr/bin/env bash
# Install Jenkins (LTS) with Java 17 and Docker on Ubuntu, and let Jenkins run docker.
set -euo pipefail
sudo apt-get update
sudo apt-get install -y openjdk-17-jre fontconfig docker.io git
sudo wget -qO /usr/share/keyrings/jenkins-keyring.asc \
  https://pkg.jenkins.io/debian-stable/jenkins.io-2023.key
echo "deb [signed-by=/usr/share/keyrings/jenkins-keyring.asc] https://pkg.jenkins.io/debian-stable binary/" \
  | sudo tee /etc/apt/sources.list.d/jenkins.list >/dev/null
sudo apt-get update
sudo apt-get install -y jenkins
sudo usermod -aG docker jenkins
sudo systemctl enable --now jenkins
sudo systemctl restart jenkins
echo "Open http://<server-ip>:8080 (allow 8080 from your IP only)."
echo "First admin password: sudo cat /var/lib/jenkins/secrets/initialAdminPassword"
