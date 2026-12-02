#!/usr/bin/env bash
set -euo pipefail

# Run this script on manager01 (192.168.56.11)
MANAGER01_IP="192.168.56.11"

echo "[1/3] Initializing Docker Swarm on manager01..."
if ! docker info --format '{{.Swarm.LocalNodeState}}' | grep -q "active"; then
  docker swarm init --advertise-addr "${MANAGER01_IP}"
else
  echo "Swarm is already active on this node."
fi

echo "[2/3] Creating attachable overlay network 'app-network'..."
if ! docker network ls --format '{{.Name}}' | grep -q "^app-network$"; then
  docker network create --driver overlay --attachable app-network
fi

echo "[3/3] Join commands for the remaining nodes:"
echo ""
echo ">>> Run this on manager02 (192.168.56.12):"
docker swarm join-token manager | grep "docker swarm join"
echo ""
echo ">>> Run this on worker01 (192.168.56.13) and worker02 (192.168.56.14):"
docker swarm join-token worker | grep "docker swarm join"
echo ""
echo "After joining, verify with: docker node ls"
