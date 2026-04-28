# 🚀 PNETLab Upgrade Script — Any Version → 5.3.11

![PNETLab](https://img.shields.io/badge/PNETLab-5.3.11-blue?style=flat-square)
![Shell Script](https://img.shields.io/badge/Shell-Bash-green?style=flat-square)
![License](https://img.shields.io/badge/License-MIT-yellow?style=flat-square)
![Contributions Welcome](https://img.shields.io/badge/Contributions-Welcome-brightgreen?style=flat-square)

Automatically upgrade PNETLab from **any version** (including 4.2.10) directly to **v5.3.11** — no intermediate steps required.

> ✅ Tested successfully on PNETLab 4.2.10 → 5.3.11  
> ✅ Uses `curl` only — no extra tools needed

---

## 📋 Requirements

- PNETLab VM running (VMware / VirtualBox / Proxmox...)
- VM has internet access
- Not running PNETLab 6.x (downgrade not supported)

---

## ⚠️ Before You Start — Take a Snapshot!

> **Important:** Always snapshot your VM before upgrading so you can roll back if something goes wrong.

**VMware:**
1. Right-click the VM → **Snapshots** → **Take Snapshot...**
2. Name it: `PNETLab_before_upgrade_5.3.11`
3. Click **Take Snapshot**

**VirtualBox:**
1. Select VM → **Machine** → **Take Snapshot...**
2. Name it and confirm

---

## 🐧 Linux / macOS

### Step 1 — Find your PNETLab VM IP

Open the VM console — the IP address is shown on the login screen.

### Step 2 — Copy the script to the VM

```bash
scp upgrade_pnetlab.sh root@<PNETLAB_IP>:/root/
```

Password: `pnetlab` (default)

### Step 3 — SSH into the VM

```bash
ssh root@<PNETLAB_IP>
```

### Step 4 — Run the script

```bash
chmod +x /root/upgrade_pnetlab.sh
./upgrade_pnetlab.sh
```

### Step 5 — Wait for completion

The script will automatically download, extract, upgrade and reboot the VM (5–15 minutes).

### Step 6 — Verify

Once the VM is back up, open your browser:

```
http://<PNETLAB_IP>
```

Go to **System → Version** and confirm it shows **v5.3.11**.

---

## 🪟 Windows

Use **Windows Terminal** or **PowerShell** — both are built-in on Windows 10/11, no extra tools needed.

### Step 1 — Copy the script to the VM

```powershell
scp upgrade_pnetlab.sh root@<PNETLAB_IP>:/root/
```

Password: `pnetlab`

### Step 2 — SSH into the VM

```powershell
ssh root@<PNETLAB_IP>
```

### Step 3 — Run the script

```bash
chmod +x /root/upgrade_pnetlab.sh
./upgrade_pnetlab.sh
```

### Step 4 — Verify

Once the VM reboots, open your browser:

```
http://<PNETLAB_IP>
```

Go to **System → Version** and confirm it shows **v5.3.11**.

---

## 🔄 What the Script Does

```
[1/6] Check current PNETLab version
[2/6] Skipped (curl is built-in, no extra tools needed)
[3/6] Download 5.3.11.zip from Google Drive (~127MB)
[4/6] Extract and validate the zip file
[5/6] Fix permissions and line endings
[6/6] Run upgrade → Auto reboot
```

---

## 🔗 Using Your Own Download Link

The default script downloads `5.3.11.zip` from a shared Google Drive link. If that link is broken, expired, or you prefer to use the **official PNETLab source**, follow these steps:

### Option 1 — Download from the official PNETLab release page

1. Go to the official release page: https://pnetlab.com/pages/releases
2. Find version **5.3.11** and download the upgrade patch zip file
3. Upload it to your VM using `scp`:

```bash
scp 5.3.11.zip root@<PNETLAB_IP>:/root/
```

4. Then SSH into the VM and run the upgrade manually:

```bash
ssh root@<PNETLAB_IP>
cd /root
unzip 5.3.11.zip -d ./upgrade
chmod 755 -R upgrade
find upgrade -type f -print0 | xargs -0 dos2unix > /dev/null 2>&1
./upgrade/upgrade
reboot
```

---

### Option 2 — Replace the Google Drive link in the script

If you have your own Google Drive link, edit the script and replace the `GDRIVE_FILE_ID` value:

```bash
nano /root/upgrade_pnetlab.sh
```

Find this line near the top:

```bash
GDRIVE_FILE_ID="1ZpN_O7Qnd1kNn-JII1_8sJYgu9hNGb8S"
```

Replace the ID with your own file ID. The file ID is the part of the Google Drive URL between `/d/` and `/view`:

```
https://drive.google.com/file/d/THIS_IS_THE_FILE_ID/view?usp=sharing
```

Save with `Ctrl+O` then `Ctrl+X`, and run the script again.

> ⚠️ Make sure your Google Drive file is set to **"Anyone with the link can view"** so the script can download it without authentication.

---

## ❓ Troubleshooting

| Issue | Fix |
|---|---|
| ZIP file is 0 bytes or too small | Check internet: `ping 8.8.8.8` — or use your own link (see above) |
| `./upgrade/upgrade: No such file or directory` | ZIP is corrupted, delete it and re-run the script |
| Permission denied | Run: `chmod +x /root/upgrade_pnetlab.sh` |
| Google Drive link expired | Replace `GDRIVE_FILE_ID` in the script (see above) |
| Need to roll back | Restore the snapshot you created before upgrading |

---

## 📁 Repository Structure

```
pnetlab-upgrade/
├── upgrade_pnetlab.sh   # Main upgrade script
└── README.md            # This guide
```

---

## 🤝 Contributing

Contributions are welcome! If you find a bug or have an improvement:

1. Fork this repo
2. Create a branch: `git checkout -b fix/your-fix-name`
3. Commit: `git commit -m "fix: describe the fix"`
4. Push: `git push origin fix/your-fix-name`
5. Open a Pull Request

---

## 📄 License

MIT License — free to use, modify and share.

---

## ⭐ If this script helped you, please Star the repo!
