# 🔧 PNETLab Troubleshooting Guide

A collection of fixes for the most common PNETLab issues.

---

## 📋 Index

| Guide | Description |
|---|---|
| [fix_cpu_virtualization.md](./fix_cpu_virtualization.md) | Fix CPU virtualization errors (VT-x / AMD-V not available) |
| [fix_rdp_console.md](./fix_rdp_console.md) | Fix RDP HTML5 console not working with Windows images |
| [fix_node_start_errors.md](./fix_node_start_errors.md) | Fix nodes failing to start or stuck in loading state |
| [fix_apt_upgrade.md](./fix_apt_upgrade.md) | Fix apt update / upgrade issues inside PNETLab VM |

---

## 💡 General Tips Before Troubleshooting

- Always check the **PNETLab logs** first:
  ```bash
  tail -f /opt/unetlab/data/Logs/unl_wrapper.txt
  ```
- Make sure your VM has enough **RAM and CPU** allocated (minimum 4 vCPU, 8GB RAM recommended)
- When in doubt, **restart the PNETLab services**:
  ```bash
  service unl_wrapper restart
  service nginx restart
  ```
- After any fix, always **clear your browser cache** before testing again

---

## 🤝 Have a fix to share?

Open a Pull Request and add your guide to this folder! See the main [Contributing guide](../README.md#-contributing).