# Adding hard-drive space to VMware Pro

## Here is the Linux+ translation of what you just executed

1. VMware Expand: You added physical blocks to the virtual SCSI drive.
2. growpart /dev/sda 2: You told the partition table to stretch partition #2 to
   fill the new physical space.
3. resize2fs /dev/sda2: You told the `ext4` filesystem to stretch its internal
   structures to fill the newly expanded partition.

That's pure **Domain 1: System Management and Domain 5: Troubleshooting** in
action. You could literally put that on a resume bullet point: "Managed
virtualized Linux storage, performing live partition and filesystem expansion
employing `growpart` and `resize2fs`"

### Two Quick Housekeeping Items

Before we get back to your main training, let's do 2 small cleanup tasks to keep
your system pristine:

- Eject the Virtual CD-ROM
  Your `lsblk` output showed an Ubuntu ISO still mounted in your virtual CD drive.
  Let's unmount it so it does not cause confusion at a later time. Type this out:

```bash
sudo eject /dev/srl
```

- The "Snap Trap" Knowledge Drop

  - Remember how I mentioned Snaps earlier? Look at your `lsblk` output again. You
    have `snap/libreoffice/386` AND `snap/libreoffice/388`, plus multiple versions
    of core, snapd, and brave.
  - Snap automatically keeps old versions of apps "just in case." With apps like
    Steam, Blender, and LibreOffice, those hidden old versions can silently eat
    5 to
    10 GB of space over time.
  - You have plenty of space now (99G is plenty for a Linux VM!), but just know
    that if your disk ever starts filling up mysteriously again, old Snap  
    revisions are ordinarily the culprit.
