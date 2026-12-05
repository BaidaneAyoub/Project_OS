#!/usr/bin/env bash
set -euo pipefail

export DEBIAN_FRONTEND=noninteractive

echo "[1/5] Configuring /etc/hosts..."
if [[ ! -r /vagrant/hosts ]]; then
  echo "Hosts template /vagrant/hosts is missing or unreadable." >&2
  exit 1
fi
install -m 0644 /vagrant/hosts /etc/hosts

echo "[2/5] Installing base packages & chrony (NTP)..."
apt-get update -qq
apt-get install -y -qq curl wget git jq vim chrony net-tools ca-certificates gnupg lsb-release ufw
systemctl enable --now chrony

echo "[3/5] Configuring UFW firewall rules for Docker Swarm & SSH..."
ufw allow OpenSSH
ufw allow 2377/tcp    # Swarm cluster management
ufw allow 7946/tcp    # Swarm node communication
ufw allow 7946/udp
ufw allow 4789/udp    # Overlay network traffic
ufw allow 80/tcp
ufw allow 443/tcp
ufw --force enable

echo "[4/5] Installing Docker Engine & Compose plugin..."
if ! command -v docker &> /dev/null; then
  install -m 0755 -d /etc/apt/keyrings
  curl -fsSL https://download.docker.com/linux/ubuntu/gpg | gpg --dearmor -o /etc/apt/keyrings/docker.gpg
  chmod a+r /etc/apt/keyrings/docker.gpg
  echo \
    "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu \
    $(. /etc/os-release && echo "$VERSION_CODENAME") stable" | tee /etc/apt/sources.list.d/docker.list > /dev/null
  apt-get update -qq
  apt-get install -y -qq docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
fi

usermod -aG docker vagrant || true
systemctl enable --now docker

echo "[5/5] Node $(hostname) setup complete."
