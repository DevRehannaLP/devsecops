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
| [memory-monitor.sh](./bash/memory-monitor.sh) | Checks available memory on a loop and warns when it drops below a threshold. |
| [signature-tool.sh](./bash/signature-tool.sh) | CONFIRM: one line on what it does |
| [welcome.sh](./bash/welcome.sh) | CONFIRM: one line on what it does |

## Python

| Script | What It Does |
| ------ | ------------ |
| [sysinfo.py](./python/sysinfo.py) | Python version of the system info report |
| [log-analyzer.py](./python/log-analyzer.py) | Parses logs to speed up troubleshooting |
| [net-scanner.py](./python/net-scanner.py) | Shows devices on my network |
| [password-strength-checker.py](./python/password-strength-checker.py) | Scores password strength with hidden input |
| [file-organizer.py](./python/file-organizer.py) | Sorts files into folders by extension See below [Running a Script](#running-a-script) for example of script ran. |

## Running a script

```bash
# Bash
chmod +x bash/sysinfo.sh
./bash/sysinfo.sh

# Python
python3 python/log-analyzer.py
```

```bash
python3 file-organizer.py ~organizer_test
```

Output:

```text
WOULD MOVE: a.txt -> txt/
WOULD MOVE: b.pdf -> pdf/
WOULD MOVE: c.jpg -> jpg/
WOULD MOVE: d.sh -> sh/

4 files would be mnoved.
Run again with --run to apply.
```

```bash
python3 file-organizer.py ~/organizer_test --run to apply.
```

Output:

```text
python3 file-organizer.py ~/organizer_test
MOVE: a.txt -> txt/
MOVE: b.pdf -> pdf/
MOVE c.jpg -> jpg/
MOVE: d.sh -> sh/

4 files(s) moved.
```

## Notes

- Scripts are written and tested on Ubuntu under WSL.
- Only run `net-scanner.py` on networks you own or have permission to scan.
