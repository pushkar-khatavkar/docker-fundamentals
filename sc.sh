#!/usr/bin/env bash
set -euo pipefail

echo "Updating system packages..."
sudo dnf update -y

echo "Installing Docker Engine..."
sudo dnf install -y docker git

echo "Starting and enabling Docker service..."
sudo systemctl enable --now docker

TARGET_USER="${SUDO_USER:-$USER}"
if id "$TARGET_USER" &>/dev/null; then
  echo "Adding $TARGET_USER to the docker group..."
  sudo usermod -aG docker "$TARGET_USER"
fi

echo "Installing Docker Compose plugin..."
DOCKER_CONFIG="${DOCKER_CONFIG:-/usr/local/lib/docker}"
COMPOSE_PLUGIN_DIR="${DOCKER_CONFIG}/cli-plugins"
sudo mkdir -p "$COMPOSE_PLUGIN_DIR"

ARCH="$(uname -m)"
case "$ARCH" in
  x86_64|aarch64) ;;
  *)
    echo "Unsupported architecture: $ARCH" >&2
    exit 1
    ;;
esac

COMPOSE_VERSION="$(curl -fsSL https://api.github.com/repos/docker/compose/releases/latest | grep -oE '"tag_name": "[^"]+"' | cut -d'"' -f4)"
if [[ -z "$COMPOSE_VERSION" ]]; then
  echo "Failed to fetch latest Docker Compose release version." >&2
  exit 1
fi

COMPOSE_URL="https://github.com/docker/compose/releases/download/${COMPOSE_VERSION}/docker-compose-linux-${ARCH}"
sudo curl -fsSL "$COMPOSE_URL" -o "${COMPOSE_PLUGIN_DIR}/docker-compose"
sudo chmod +x "${COMPOSE_PLUGIN_DIR}/docker-compose"

echo "Verifying installations..."
sudo docker --version
docker compose version

echo "Done. Log out and log back in (or run 'newgrp docker') to run docker commands without sudo."
