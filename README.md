# 🐧 linux_sysadmin_os

> A documented workspace tracking my path from Linux system administration
> toward DevSecOps: study notes, labs, and automation scripts.

**Status:** Preparing for CompTIA Linux+ (XK0-006). Five weeks of study notes complete, practice testing underway.

## 🔧 Featured Work

| Script | What It Does |
| ------ | ------------ |
| [sysinfo.sh](./03_automation_tools/bash/sysinfo.sh) | Reports user, hostname, OS, memory, disk, and uptime |
| [systemcheck.sh](./03_automation_tools/bash/systemcheck.sh) | System health check: date, user, uptime, disk usage, and firewall (ufw) status |
| [disk-monitor.sh](./03_automation_tools/bash/disk-monitor.sh) | Disk usage monitor: logs disk usage and directory size, and warns above a set threshold |
| [memory-monitor.sh](./03_automation_tools/bash/memory-monitor.sh) | Memory usage monitor: checks available memory on a loop and warns when it drops below a threshold. |
| [signature-tool.sh](./bash/signature-tool.sh) | Prints a colored signature banner for terminal sessions |
| [log-analyzer.py](./03_automation_tools/python/log-analyzer.py) | Parses logs to speed up troubleshooting |
| [net-scanner.py](./03_automation_tools/python/net-scanner.py) | Shows devices on my network |
| [system-hardening-audit.md](./01_knowledge_base/linux_plus/system-hardening-audit.md) | Write-up of a Linux hardening audit |

## 🗂️ Workspace Layout

| Folder | Contents |
| ------ | -------- |
| [`01_knowledge_base/`](./01_knowledge_base) | Linux+ weekly notes, cheatsheets, and administrator guides |
| [`02_labs_and_playground/`](./02_labs_and_playground) | Bash tests and hands-on practice |
| [`03_automation_tools/`](./03_automation_tools) | Bash and Python scripts |
| [`04_infrastructure_as_code/`](./04_infrastructure_as_code) | *Planned:* Ansible, Docker, and CI/CD |
| [`05_career_and_portfolio/`](./05_career_and_portfolio) | Portfolio notes and profile drafts |

## 🛠️ Environment

- **OS:** Ubuntu on VMware  (daily driver)
- **Editor:** Neovim (LazyVim, Telescope, lazygit)
- **Languages:** Bash, Python
- **Current focus:** Linux+ (XK0-006), system hardening, automation

## 📜 License

Copyright (c) 2026 Rehanna. All rights reserved. Shared for portfolio and
educational purposes. See [LICENSE](./LICENSE) for details.
