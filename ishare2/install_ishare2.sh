#!/bin/bash

# ============================================================
#  Auto Install iShare2 (Non-interactive, Self-healing)
#  Works on PNETLab 4.x / 5.x
# ============================================================

set -e

GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m'

ISHARE2_BIN="/usr/sbin/ishare2"
ISHARE2_URL="https://raw.githubusercontent.com/ishare2-org/ishare2-cli/main/ishare2"

echo -e "${GREEN}============================================${NC}"
echo -e "${GREEN}   Auto Install iShare2 (Zero Error Mode)  ${NC}"
echo -e "${GREEN}============================================${NC}"

# --- root check ---
if [[ $EUID -ne 0 ]]; then
    echo -e "${RED}[ERROR] Run as root!${NC}"
    exit 1
fi

# --- fix dpkg state ---
echo -e "${YELLOW}[1/6] Fixing dpkg state...${NC}"
dpkg --configure -a || true
apt-get install -f -y || true

# --- clean apt ---
echo -e "${YELLOW}[2/6] Cleaning apt cache...${NC}"
apt-get clean
apt-get autoclean

# --- update repo ---
echo -e "${YELLOW}[3/6] Updating package list...${NC}"
apt-get update -y

# --- install dependencies ---
echo -e "${YELLOW}[4/6] Installing dependencies...${NC}"
apt-get install -y curl wget jq unrar tree unzip

# --- install ishare2 ---
echo -e "${YELLOW}[5/6] Installing ishare2...${NC}"
curl -L "$ISHARE2_URL" -o "$ISHARE2_BIN" --silent --show-error

chmod +x "$ISHARE2_BIN"

# --- auto config (non-interactive) ---
echo -e "${YELLOW}[6/6] Auto-configuring ishare2...${NC}"

mkdir -p /root/.ishare2

cat > /root/.ishare2/config.json <<EOF
{
  "aria2": false,
  "ssl_verify": false,
  "branch": "dev",
  "mirror_mode": "auto"
}
EOF

# --- verify ---
if command -v ishare2 &> /dev/null; then
    echo -e "${GREEN}============================================${NC}"
    echo -e "${GREEN}   iShare2 installed & configured OK       ${NC}"
    echo -e "${GREEN}============================================${NC}"
else
    echo -e "${RED}[ERROR] Installation failed!${NC}"
    exit 1
fi

# --- optional: fix PNETLab path ---
if [[ -d /opt/unetlab ]]; then
    echo -e "${GREEN}[INFO] PNETLab detected at /opt/unetlab${NC}"
else
    echo -e "${YELLOW}[WARN] PNETLab not detected (may still work)${NC}"
fi

# --- test ---
echo -e "${YELLOW}Running quick test...${NC}"
ishare2 test || true

echo -e "${GREEN}Done. You can now use: ishare2 search iol${NC}"