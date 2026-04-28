#!/bin/bash

# ============================================================
#  Script: Upgrade PNETLab from any version to 5.3.11
#  GitHub: https://github.com/<your-username>/pnetlab-upgrade
#  Note  : Must be run as root inside PNETLab VM
# ============================================================

# --- Colors ---
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m'

# --- Constants ---
NEW_VERSION="5.3.11"
ZIP_FILE="/root/${NEW_VERSION}.zip"
GDRIVE_FILE_ID="1ZpN_O7Qnd1kNn-JII1_8sJYgu9hNGb8S"
UPGRADE_DIR="/root/upgrade"

echo -e "${GREEN}============================================${NC}"
echo -e "${GREEN}   PNETLab Upgrade Script -> v${NEW_VERSION}   ${NC}"
echo -e "${GREEN}============================================${NC}"
echo ""

# --- Check root ---
if [[ $EUID -ne 0 ]]; then
   echo -e "${RED}[ERROR] This script must be run as root!${NC}"
   echo -e "        Use: sudo bash $0"
   exit 1
fi

# --- Check current version ---
echo -e "${YELLOW}[1/6] Checking current PNETLab version...${NC}"
CURRENT_VERSION=$(mysql -uroot -ppnetlab -D pnetlab_db -e "SELECT control_value FROM control WHERE control_value>1;" 2>/dev/null | awk 'NR==2{print $1}')

if [[ -z "$CURRENT_VERSION" ]]; then
    echo -e "${YELLOW}      Could not read version from DB, continuing...${NC}"
else
    echo -e "${GREEN}      Current version: v${CURRENT_VERSION}${NC}"
fi

if [[ "$CURRENT_VERSION" == "$NEW_VERSION" ]]; then
    echo -e "${RED}[STOP] PNETLab is already v${NEW_VERSION}, nothing to do!${NC}"
    exit 0
fi

if [[ "$CURRENT_VERSION" == *"6."* ]]; then
    echo -e "${RED}[STOP] Cannot downgrade from v6.x to v${NEW_VERSION}!${NC}"
    exit 1
fi

# --- Download zip from Google Drive using curl (no gdown needed) ---
echo ""
echo -e "${YELLOW}[2/6] Skipped (using curl instead of gdown)${NC}"
echo -e "${GREEN}      curl is built-in, no extra tools needed!${NC}"

echo ""
echo -e "${YELLOW}[3/6] Downloading ${NEW_VERSION}.zip from Google Drive...${NC}"
rm -f "$ZIP_FILE"

# Google Drive direct download via curl with cookie handling
CONFIRM=$(curl -sc /tmp/gdrive_cookie "https://drive.google.com/uc?export=download&id=${GDRIVE_FILE_ID}" 2>/dev/null \
    | grep -o 'confirm=[^&"]*' | head -1 | sed 's/confirm=//')

if [[ -n "$CONFIRM" ]]; then
    # Large file needs confirm token
    curl -Lb /tmp/gdrive_cookie \
        "https://drive.google.com/uc?export=download&confirm=${CONFIRM}&id=${GDRIVE_FILE_ID}" \
        -o "$ZIP_FILE" --progress-bar
else
    # Try with new Google Drive download warning bypass
    curl -L \
        "https://drive.usercontent.google.com/download?id=${GDRIVE_FILE_ID}&export=download&authuser=0&confirm=t" \
        -o "$ZIP_FILE" --progress-bar
fi

# Validate downloaded file
FILESIZE=$(stat -c%s "$ZIP_FILE" 2>/dev/null || echo 0)
if [[ ! -f "$ZIP_FILE" ]] || [[ $FILESIZE -lt 1000000 ]]; then
    echo -e "${RED}[ERROR] Downloaded file is missing or too small! (${FILESIZE} bytes)${NC}"
    echo -e "        Check your internet connection or the Google Drive link."
    exit 1
fi
echo -e "${GREEN}      Download complete! ($(du -sh $ZIP_FILE | cut -f1))${NC}"

# --- Extract zip ---
echo ""
echo -e "${YELLOW}[4/6] Extracting zip file...${NC}"
rm -rf "$UPGRADE_DIR"
unzip "$ZIP_FILE" -d "$UPGRADE_DIR" > /dev/null 2>&1

if [[ ! -d "$UPGRADE_DIR" ]] || [[ ! -f "$UPGRADE_DIR/upgrade" ]]; then
    echo -e "${RED}[ERROR] Extraction failed or upgrade file not found!${NC}"
    echo -e "        The zip file may be corrupted. Please re-download and try again."
    exit 1
fi
echo -e "${GREEN}      Extraction successful!${NC}"

# --- Fix permissions and line endings ---
echo ""
echo -e "${YELLOW}[5/6] Fixing permissions and line endings...${NC}"
chmod 755 -R "$UPGRADE_DIR"
find "$UPGRADE_DIR" -type f -print0 | xargs -0 dos2unix > /dev/null 2>&1
echo -e "${GREEN}      Done!${NC}"

# --- Run upgrade ---
echo ""
echo -e "${YELLOW}[6/6] Running upgrade to v${NEW_VERSION}...${NC}"
echo -e "${YELLOW}      This may take 5-15 minutes, please do not close this terminal.${NC}"
echo ""

export DEBIAN_FRONTEND=noninteractive
echo 'APT::Get::Assume-Yes "true";' > /tmp/_tmp_apt.conf
export APT_CONFIG=/tmp/_tmp_apt.conf

"$UPGRADE_DIR/upgrade"
UPGRADE_EXIT=$?

# --- Cleanup ---
rm -rf "$UPGRADE_DIR"
# rm -f "$ZIP_FILE"  # Uncomment to delete the zip file after upgrade

echo ""
if [[ $UPGRADE_EXIT -eq 0 ]]; then
    echo -e "${GREEN}============================================${NC}"
    echo -e "${GREEN}   Upgrade to v${NEW_VERSION} completed!      ${NC}"
    echo -e "${GREEN}   Rebooting in 5 seconds...                ${NC}"
    echo -e "${GREEN}============================================${NC}"
    sleep 5
    reboot
else
    echo -e "${RED}============================================${NC}"
    echo -e "${RED}   Upgrade failed! (exit code: $UPGRADE_EXIT)  ${NC}"
    echo -e "${RED}   Please review the logs above.            ${NC}"
    echo -e "${RED}============================================${NC}"
    exit 1
fi
