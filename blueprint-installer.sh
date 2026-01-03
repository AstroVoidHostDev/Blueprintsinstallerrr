#!/bin/bash

clear

# ===== Banner =====
if command -v figlet >/dev/null; then
    figlet -f slant ITZ_YT_ANSH
else
    echo -e "\e[1m=================================="
    echo -e "        ITZ_YT_ANSH"
    echo -e "==================================\e[0m"
fi

echo -e "\n🚀 Starting Pterodactyl Blueprint Installation...\n"

# ===== Paths =====
BLUEPRINT_DIR="$HOME/blueprints"
PTERO_DIR="/var/www/pterodactyl"

# ===== Root Check =====
if [ "$EUID" -ne 0 ]; then
  echo -e "❌ Please run as root"
  exit 1
fi

# ===== Blueprint List =====
BLUEPRINTS=(
nebula
huxregister
snowflakes
versionchanger
mcplugins
minecraftplayermanager
simplefooters
nightadmin
serverimporter
blueannoucements
bluetables
serverbackgrounds
shownodeids
)

# ===== Install Loop =====
for bp in "${BLUEPRINTS[@]}"; do
    echo -e "📦 Installing \e[1m$bp\e[0m ..."

    if [ -f "$BLUEPRINT_DIR/$bp.blueprint" ]; then
        mv "$BLUEPRINT_DIR/$bp.blueprint" "$PTERO_DIR"
        cd "$PTERO_DIR" || exit 1
        blueprint -install "$bp"
        cd "$BLUEPRINT_DIR" || exit 1
        echo -e "✅ $bp installed successfully\n"
    else
        echo -e "⚠️ $bp.blueprint not found, skipping\n"
    fi
done

echo -e "\e[1;32m🎉 All Blueprints Installed Successfully!\e[0m"
echo -e "\e[1mDone On Your VPS {ITZ_YT_ANSH}\e[0m"
