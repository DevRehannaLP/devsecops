# 03 Automation Tools

Bash and Python scripts for everyday Linux administration tasks: system checks,
monitoring, log analysis, and security basics. Each script is small, runs on its
own, and is tested on Ubuntu (WSL).

## Bash

| Script | What It Does |
| ------ | ------------ |
| [sysinfo.sh](./bash/sysinfo.sh) | Reports user, hostname, OS, memory, disk, and uptime |
| [systemcheck.sh](./bash/systemcheck.sh) | System health check (CONFIRM) |
| [disk-monitor.sh](./bash/disk-monitor.sh) | Logs disk usage and directory size, and warns above a set threshold |
| [memory-monitor.sh](./bash/memory-monitor.sh) | Memory usage monitor (CONFIRM). See [notes](./bash/memory-monitor-notes.md) |
| [signature-tool.sh](./bash/signature-tool.sh) | CONFIRM: one line on what it does |
| [welcome.sh](./bash/welcome.sh) | CONFIRM: one line on what it does |

## Python

| Script | What It Does |
| ------ | ------------ |
| [sysinfo.py](./python/sysinfo.py) | Python version of the system info report |
| [log-analyzer.py](./python/log-analyzer.py) | Parses logs to speed up troubleshooting |
| [net-scanner.py](./python/net-scanner.py) | Shows devices on my network |
| [password-strength-checker.py](./python/password-strength-checker.py) | Scores password strength with hidden input |
| [file-organizer.py](./python/file-organizer.py) | Sorts files into folders by extension |

## Running a script

```bash
# Bash
chmod +x bash/sysinfo.sh
./bash/sysinfo.sh

# Python
python3 python/log-analyzer.py
```

## Notes

- Scripts are written and tested on Ubuntu under WSL.
- Only run `net-scanner.py` on networks you own or have permission to scan.
