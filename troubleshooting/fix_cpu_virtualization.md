# ⚙️ Fix CPU Virtualization Errors

## Symptoms

You see one of these errors when starting a node in PNETLab:

```
QEMU: CPU does not support VT-x/AMD-V
Error: Starting node failed
KVM is not available
```

Or nodes start but run extremely slowly.

---

## Root Cause

PNETLab uses **KVM** (Kernel-based Virtual Machine) to run QEMU nodes efficiently. KVM requires CPU virtualization extensions:

- **Intel CPUs** → VT-x
- **AMD CPUs** → AMD-V

If these are not available or not enabled, nodes cannot start.

---

## Step 1 — Check if KVM is available

SSH into your PNETLab VM and run:

```bash
kvm-ok
```

Or manually check:

```bash
grep -E "(vmx|svm)" /proc/cpuinfo | head -5
```

- `vmx` = Intel VT-x is present
- `svm` = AMD-V is present
- **Empty output** = virtualization not exposed to the VM → fix needed

---

## Step 2 — Enable Virtualization in VMware

If you are running PNETLab inside **VMware Workstation / VMware Player**:

1. **Power off** the VM completely
2. Go to **VM Settings → Processors**
3. Enable **"Virtualize Intel VT-x/EPT or AMD-V/RVI"**
4. Enable **"Virtualize CPU performance counters"** (optional but recommended)
5. Power on the VM and re-run `kvm-ok`

> ⚠️ You must also enable virtualization in your **host BIOS/UEFI** first. Look for options named `Intel Virtualization Technology`, `VT-x`, `AMD-V`, or `SVM Mode` and set them to **Enabled**.

---

## Step 3 — Enable Virtualization in VirtualBox

1. Power off the VM
2. Go to **Settings → System → Processor**
3. Enable **"Enable Nested VT-x/AMD-V"**
4. Power on the VM

> ⚠️ If the option is greyed out, run this command on your **host machine**:
> ```bash
> VBoxManage modifyvm "PNETLab" --nested-hw-virt on
> ```

---

## Step 4 — Verify KVM is working inside the VM

```bash
# Should return a number > 0
ls /dev/kvm

# Check KVM module is loaded
lsmod | grep kvm
```

Expected output:

```
kvm_intel    ...   (or kvm_amd on AMD systems)
kvm          ...
```

---

## Step 5 — Fix node template to use QEMU without KVM (last resort)

If KVM cannot be enabled (e.g., running on a cloud VM that does not support nested virtualization), you can force nodes to run without KVM. Note: **performance will be significantly slower**.

Edit the node template in `/opt/unetlab/html/templates/` and change:

```
cpu_mode = host-passthrough
```

to:

```
cpu_mode = none
```

---

## ❓ Still not working?

- Make sure your **host CPU** actually supports virtualization (very old CPUs may not)
- On laptops, some manufacturers disable VT-x in BIOS by default — check your BIOS settings
- On **cloud VMs** (AWS, GCP, Azure), nested virtualization must be explicitly enabled at instance creation

---

## 🔗 References

- [KVM documentation](https://www.linux-kvm.org)
- [PNETLab official docs](https://pnetlab.com/pages/documentation)