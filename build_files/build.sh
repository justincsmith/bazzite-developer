#!/bin/bash

set -ouex pipefail

# Copy the contents of system_files/ of the git repo to /
cp -avf "/ctx/system_files"/. /

# Install penguin mail from its repo
wget https://c9dev.github.io/penguin-mail/rpm/penguin-mail.repo -O /etc/yum.repos.d/penguin-mail.repo
dnf install -y penguin-mail

### Install packages from fedora repos
dnf5 install -y oo7-cli
dnf5 install -y greetd
dnf5 install -y vorta
dnf5 install -y kubernetes-client
dnf5 install -y helm
dnf5 install -y wireguard-tools
dnf5 install -y rustup

# Install Proton utilities from downloaded RPMs
dnf5 install -y https://proton.me/download/mail/linux/1.16.1/ProtonMail-desktop-beta.rpm
dnf5 install -y https://proton.me/download/bridge/protonmail-bridge.x86_64.rpm
dnf5 install -y https://proton.me/download/pass/linux/proton-pass-1.46.0-1.x86_64.rpm
dnf5 install -y https://proton.me/download/meet/linux/1.0.15/ProtonMeet-desktop.rpm

# Install keybase from downloaded RPM
touch /etc/default/keybase
dnf5 install -y https://prerelease.keybase.io/keybase_amd64.rpm
 
# Install Discord from downloaded RPM
dnf5 install -y 'https://discord.com/api/downloads/distributions/app/installers/latest?channel=stable&platform=linux&arch=x64&format=rpm'

# Install mongo atlas CLI from downloaded RPM
dnf5 install -y https://github.com/mongodb/mongodb-atlas-cli/releases/download/v1.60.3/mongodb-atlas-cli_1.60.3_linux_x86_64.rpm

# Install JetBrains Toolbox from downloaded tar ball
wget https://download.jetbrains.com/toolbox/jetbrains-toolbox-3.10.1.90348.tar.gz -O /tmp/jetbrains-toolbox-3.10.1.90348.tar.gz
tar -xzf /tmp/jetbrains-toolbox-3.10.1.90348.tar.gz -C /usr/share/
ln -s /usr/share/jetbrains-toolbox-3.10.1.90348/bin/jetbrains-toolbox /usr/bin/jetbrains-toolbox

# Install Google Cloud SDK
wget https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-cli-linux-x86_64.tar.gz -O /tmp/google-cloud-cli-linux-x86_64.tar.gz
tar -xzf /tmp/google-cloud-cli-linux-x86_64.tar.gz -C /usr/share/
/usr/share/google-cloud-sdk/install.sh -q
/usr/share/google-cloud-sdk/bin/gcloud components install -q gke-gcloud-auth-plugin
ln -s /usr/share/google-cloud-sdk/bin/gcloud /usr/bin/gcloud
ln -s /usr/share/google-cloud-sdk/bin/gke-gcloud-auth-plugin /usr/bin/gke-gcloud-auth-plugin

#### Example for enabling a System Unit File

# systemctl enable podman.socket
