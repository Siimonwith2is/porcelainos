#!/bin/bash

set -ouex pipefail

# Copy the contents of system_files/ of the git repo to /
cp -avf "/ctx/system_files"/. /
### Porcelain OS: first light
dnf5 install -y cowsay

mkdir -p /usr/share/porcelain
cat > /usr/share/porcelain/release <<EOF
Porcelain OS
Base: Bazzite (Fedora Atomic)
Built: $(date -u +%Y-%m-%dT%H:%MZ)
EOF

dnf5 install -y tmux

systemctl enable podman.socket
