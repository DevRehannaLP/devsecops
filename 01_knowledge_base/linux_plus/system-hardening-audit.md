# System Audit & Hardening: VM Cleanup

## Summary

Performed a comprehensive system audit on a bloated Ubuntu VM to resolve high
CPU usage, log spam, and low disk space. Identified and removed unused packages,
orphaned dependencies, and misconfigured services.

## Actions Taken

- **Resource Analysis:** Used `dpkg-query` and `du` to identify the largest
  installed packages and hidden cache directories.
- **Process Investigation:** Diagnosed severe log spam and CPU spikes by using
  `tail`, `grep`, and `ps aux` to identify a misconfigured Kubernetes (`k8s`) Snap
  stuck in a `CrashLoopBackOff`.
- **Service Removal:** Purged the `k8s` Snap and other unused heavyweights
  (Blender, OBS, Multipass), reclaiming over 10GB of disk space.
- **Dependency Cleanup:** Ran `sudo apt autoremove --purge` and
  `sudo snap list --all` to remove orphaned dependencies and old Snap revisions.
- **Shell Profile Surgery:** Discovered 27 duplicate Homebrew exports in
  `.bashrc` caused by repeated install scripts. Used `sed -i '118,144d'` to
  surgically remove the corrupted lines.

## Results

- Reduced main drive usage from 46% to 42% (reclaimed ~10GB+).
- Eliminated background CPU drain and stopped `syslog` spam.
- Restored a clean, optimized environment for Linux+ studies.
