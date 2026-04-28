# 🛠️ PNETLab Toolkit

![PNETLab](https://img.shields.io/badge/PNETLab-5.3.11-blue?style=flat-square)
![License](https://img.shields.io/badge/License-MIT-yellow?style=flat-square)
![Contributions Welcome](https://img.shields.io/badge/Contributions-Welcome-brightgreen?style=flat-square)
![Stars](https://img.shields.io/github/stars/<your-username>/pnetlab-toolkit?style=flat-square)

A curated collection of PNETLab resources, including scripts, fixes, and deployment guides. Built by refining and consolidating materials from the community.

---

## 📚 Table of Contents

| Guide | Description |
|---|---|
| [⬆️ Upgrade to 5.3.11](./upgrade/) | Upgrade PNETLab from any version directly to v5.3.11 |
| [📦 Install iShare2](./ishare2/) | Install iShare2 to easily download network images |
| [🔧 Troubleshooting](./troubleshooting/) | Fix common PNETLab issues (CPU virtualization, RDP, etc.) |

---

## ⚡ Quick Start

### Upgrade PNETLab to v5.3.11

```bash
# Copy script to your PNETLab VM
scp upgrade/upgrade_pnetlab.sh root@<PNETLAB_IP>:/root/

# SSH into VM and run
ssh root@<PNETLAB_IP>
chmod +x /root/upgrade_pnetlab.sh
./upgrade_pnetlab.sh
```

### Install iShare2

```bash
scp ishare2/install_ishare2.sh root@<PNETLAB_IP>:/root/

ssh root@<PNETLAB_IP>
chmod +x /root/install_ishare2.sh
./install_ishare2.sh
```

---

## 📁 Repository Structure

```
pnetlab-toolkit/
│
├── README.md                        # You are here
│
├── upgrade/
│   ├── upgrade_pnetlab.sh           # Auto upgrade script to v5.3.11
│   └── README.md                    # Upgrade guide (Linux/macOS/Windows)
│
├── ishare2/
│   ├── install_ishare2.sh           # Auto install iShare2 script
│   └── README.md                    # iShare2 installation guide
│
├── troubleshooting/
│   ├── README.md                    # Troubleshooting index
│   ├── fix_cpu_virtualization.md    # Fix CPU virtualization errors
│   ├── fix_rdp_console.md           # Fix RDP HTML5 console not working
│   ├── fix_node_start_errors.md     # Fix nodes failing to start
│   └── fix_apt_upgrade.md           # Fix apt update/upgrade issues
│
└── images/                          # Screenshots and diagrams
```

---

## 🤝 Contributing

All contributions are welcome — whether it's a new guide, a bug fix, or a translation.

1. Fork this repo
2. Create a branch: `git checkout -b feat/your-guide-name`
3. Add your guide or fix
4. Commit: `git commit -m "feat: add guide for XYZ"`
5. Push and open a Pull Request

Please keep guides in **English** so the whole community can benefit.

---

## 📄 License

MIT License — free to use, modify and share.

---

## ⭐ If this helped you, please Star the repo to support the project!
