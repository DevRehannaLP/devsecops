# Week 5 Master Notes: Troubleshooting (Linux+ XK0-006)

## **Domain 5.0 Troubleshooting (22%)**

- **What this file is:**
  - The ultimate troubleshooting guide for the XK0-006 exam.
  - Focuses on the "why" behind the commands, how to triage real-world
    server meltdowns, and the specific exam gotchas that try to trick you.

## Table of Content (TOC)

- [Network Troubleshooting (5.1)](#1-network-troubleshooting-51)
- [Storage & Filesystem Troubleshooting (5.2)](#2-storage--filesystem-troubleshooting-52)
- [Hardware Troubleshooting (5.3)](#3-hardware-troubleshooting-53)
- [Process & Performance Troubleshooting (5.4)](#4-process--performance-troubleshooting-54)
- [Log Analysis & System Auditing (5.5)](#5-log-analysis--system-auditing-55)
- [Boot Troubleshooting (5.6)](#6-boot-troubleshooting-56)
- [Exam Gotchas (Quick List)](#exam-gotchas-quick-list)

---

## 1. Network Troubleshooting (5.1)

When a server can't talk to the world, follow the OSI model bottom-up.
Physical -> IP -> DNS -> Application.

### The "Is it plugged in?" phase (Connectivity)

| Command           | Use                                | The "Why" / Exam Gotcha                                                                                    |
| ----------------- | ---------------------------------- | ---------------------------------------------------------------------------------------------------------- |
| `ip link show`    | Check if the interface is UP/DOWN. | `ip addr` shows IPs, `ip link` shows physical state.                                                       |
| `ping <IP>`       | Basic reachability.                | Use an IP first (8.8.8.8). If IP works but `ping google.com` fails, it's a DNS issue, not a network issue. |
| `traceroute <IP>` | Find where the packet dies.        | Shows every hop. If it stops at hop 3, the problem is at hop 3.                                            |
| `mtr <IP>`        | **The SysAdmin favorite.**         | Combines `ping` and `traceroute` in real-time. Exam loves `mtr` over `traceroute`.                         |

### The "Who is talking?" phase (Ports & Sockets)

| Command              | Use                                     | The "Why" / Exam Gotcha                                                                                                                                                |
| -------------------- | --------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `ss -tulpn`          | Show open ports and listening services. | **Exam Trap:** `netstat` is deprecated. If the exam asks for open ports, choose `ss`. `-t` (TCP), `-u` (UDP), `-l` (listening), `-p` (process), `-n` (numeric/no DNS). |
| `nmap <IP>`          | Scan a remote machine for open ports.   | `nmap -sT` (TCP connect), `nmap -sU` (UDP). Used to see what the _outside_ world sees.                                                                                 |
| `nc -zv <IP> <PORT>` | Test a specific port.                   | "Netcat". The `-z` flag means "zero I/O" (just test), `-v` is verbose.                                                                                                 |

### The "Name Resolution" phase (DNS)

| Command               | Use                              | The "Why" / Exam Gotcha                                                 |
| --------------------- | -------------------------------- | ----------------------------------------------------------------------- |
| `dig domain.com`      | Query DNS servers.               | Shows the exact DNS response. Look for the `ANSWER SECTION`.            |
| `nslookup domain.com` | Older DNS tool.                  | Works, but `dig` is the modern standard.                                |
| `/etc/resolv.conf`    | The file that holds DNS servers. | If DNS is broken, check this file first. Look for `nameserver 8.8.8.8`. |
| `/etc/hosts`          | Local DNS overrides.             | Checked _before_ DNS. Great for blocking sites or testing local IPs.    |

### The "Deep Dive" phase (Packets)

| Command                    | Use                          | The "Why" / Exam Gotcha                                                                                          |
| -------------------------- | ---------------------------- | ---------------------------------------------------------------------------------------------------------------- |
| `tcpdump -i eth0`          | Capture raw network packets. | The ultimate truth. If `tcpdump` sees it, the network is fine; the app is broken. Use `-w file.pcap` to save it. |
| `curl -I https://site.com` | Test web headers.            | `-I` fetches headers only. Great for checking 404 vs 500 errors without downloading the whole page.              |

---

## 2. Storage & Filesystem Troubleshooting (5.2)

### "No space left on device" (But `df -h` says 50% free!)

This is the #1 storage trick on the exam.

- **The Cause:** You ran out of **Inodes**, not disk space. This happens when
  you have millions of tiny files (like a broken mail queue or session cache).
- **The Fix:** Check with `df -i`. If the `IUse%` is 100%, you must delete
  files, not just empty them.

### "Device or resource busy" (Cannot unmount)

- **The Cause:** A process is currently using a file on that drive, or your
  terminal is sitting inside that directory.
- **The Fix:**
  1. `cd /` (Get out of the directory).
  2. `lsof +D /mnt/data` (List Open Files). This tells you exactly which PID is
     holding the drive hostage.
  3. `kill <PID>` or `fuser -km /mnt/data` (Force kill processes using the mount).
  4. `umount /mnt/data`.

### Filesystem Corruption

- **The Cause:** Power loss, pulling a USB drive without unmounting.
- **The Fix:** `fsck /dev/sdb1`.
- **CRITICAL EXAM GOTCHA:** You **MUST** unmount the filesystem before running
  `fsck`. Running `fsck` on a mounted, writable filesystem will corrupt it
  further. If it's the root drive, you must boot into a Live USB or Rescue Mode.

### Failing Hardware (SMART)

- `smartctl -a /dev/sda` checks the drive's internal health logs. Look for
  `Reallocated_Sector_Ct`. If it's > 0, the drive is physically dying. Backup immediately.

---

## 3. Hardware Troubleshooting (5.3)

When the kernel sees new hardware, it logs it.

- **`dmesg | tail`**: The first place to look. Shows the kernel ring buffer. If
  you plug in a USB and nothing happens, `dmesg` will tell you if the kernel saw
  it.
- **`lspci -v`**: Verbose list of PCI devices. Look for "Kernel driver in use".
  If it's missing, the driver isn't loaded.
- **`lsusb`**: List USB devices.
- **`dmidecode -t system`**: Pulls hardware info straight from the BIOS/UEFI
  (Serial numbers, RAM slots). Needs `sudo`.

**Module Issues:**
If a driver is missing, you load it with `modprobe <name>`.

- If `modprobe` fails, check `dmesg`.
- To blacklist a bad driver: `echo "blacklist <name>" | sudo tee /etc/modprobe.d/blacklist.conf`.

---

## 4. Process & Performance Troubleshooting (5.4)

### "The server is slow!" Triage Steps

1. **`top` or `htop`**: Look at the **Load Average** (top right).
   - Rule of thumb: Load Average should not exceed the number of CPU cores.
     (e.g., 8 cores = load should be < 8.0).
   - Look at `%wa` (I/O Wait). If this is high, your CPU is fine, but your disk
     is too slow.
2. **`free -h`**: Check RAM. If `Swap` is being used heavily, the system is
   thrashing (moving data between RAM and slow disk).
3. **`iotop`**: Like `top`, but shows which process is hammering the hard drive.
4. **`strace -p <PID>`**: The ultimate detective tool. Attaches to a running
   process and shows every system call it makes. If a program is frozen,
   `strace` will show you exactly what file or network port it's stuck waiting for.

### The Zombie Process

- **What it is:** A process that has finished executing, but its parent hasn't
  "collected" its exit status. It shows as `Z` in `top`.
- **The Fix:** You **cannot** kill a zombie (it's already dead). You must kill
  the **Parent Process** (PPID) to force the system to clean it up.

---

## 5. Log Analysis & System Auditing (5.5)

### Where to look

| Log File                                                 | What it holds                                                                 |
| -------------------------------------------------------- | ----------------------------------------------------------------------------- |
| `/var/log/syslog` (Debian) or `/var/log/messages` (RHEL) | General system events.                                                        |
| `/var/log/auth.log` (Debian) or `/var/log/secure` (RHEL) | **SSH logins, sudo usage, failed passwords.** First place to check for hacks. |
| `/var/log/dmesg`                                         | Hardware and kernel boot logs.                                                |
| `/var/log/kern.log`                                      | Kernel specific messages.                                                     |

### journalctl Mastery (systemd logs)

- `journalctl -xe`: Shows recent errors with extra explanations.
- `journalctl -u nginx --since "1 hour ago"`: Filter by service and time.
- `journalctl -b -1`: Show logs from the _previous_ boot (crucial if the server
  crashed and rebooted).
- `journalctl --disk-usage`: Check how much space logs are taking.
- `journalctl --vacuum-size=500M`: Shrink the logs to 500MB.

### Log Rotation

- Logs grow forever. `logrotate` compresses and deletes old logs.
- Config: `/etc/logrotate.conf` and `/etc/logrotate.d/`.
- If a log file is huge and you delete it with `rm`, the disk space **won't free
  up** because the process still has the file open.
- **The Fix:** Truncate it instead: `> /var/log/huge.log` or restart the service.

### Auditing (auditd)

- `auditd` is the Linux Auditing System. It watches specific files for changes.
- `ausearch -f /etc/passwd`: Search the audit logs for any changes made to the password file.
- `augenrules --load`: Reload audit rules.

---

## 6. Boot Troubleshooting (5.6)

### The Boot Hangs

1. **`systemd-analyze blame`**: Shows exactly which service is taking the
   longest to start.
2. **`systemd-analyze critical-chain`**: Shows the visual tree of what is
   blocking the boot.

### GRUB is Broken (grub rescue> prompt)

- The system can't find the bootloader.
- **Fix:** Boot from a Live USB, mount your root drive, `chroot` into it, and
  reinstall GRUB (`grub-install /dev/sda` then `update-grub`).

### Kernel Panic / initramfs shell

- The kernel loaded, but it can't find the root filesystem (usually a bad UUID
  in `/etc/fstab` or a missing driver).
- **Fix:** Boot into **Rescue Mode** (add `systemd.unit=rescue.target` in GRUB)
  or use a Live USB to fix `/etc/fstab`.

### Forgot Root Password

1. Reboot, press `e` at the GRUB menu.
2. Find the line starting with `linux`.
3. Add `rw init=/bin/bash` to the end of that line.
4. Press `Ctrl+X` to boot. You will drop into a root shell.
5. Type `passwd root` to change the password.
6. `exec /sbin/init` to reboot normally.

---

## Exam Gotchas (Quick List)

- **`ss` vs `netstat`:** Always choose `ss`. `netstat` is deprecated.
- **`df -h` vs `df -i`:** If `df -h` shows space, but you can't write files,
  check `df -i` (inodes).
- **`fsck`:** NEVER run on a mounted filesystem.
- **`kill -9`:** Last resort. Always try `kill` (SIGTERM/15) first.
- **Zombie processes:** Cannot be killed. Kill the parent.
- **Deleting a log file:** Doesn't free space if the service is running.
  Truncate it (`> file.log`) or restart the service.
- **`mtr`:** Combines `ping` and `traceroute`.
- **`lsof`:** The magic command for "Device or resource busy".
- **`/var/log/secure` vs `/var/log/auth.log`:** RHEL uses `secure`,
  Debian/Ubuntu uses `auth.log`. Both track SSH/sudo.

---

_CompTIA Linux+ XK0-006 | Week 5 Master Notes | DevRehannaLP_
∞ ☬ DevRehannaLP ☬ | DevSecOps ∞ 20261204
