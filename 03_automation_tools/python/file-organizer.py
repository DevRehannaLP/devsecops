#!/usr/bin/env python3
"""file-organizer.py - sorts files in a folder into subfolders by extension.

Usage:
    python3 file-organizer.py <folder>             # preview only
    python3 file-organizer.py <folder> --run       # actually move files
"""

import os
import shutil
import sys


def organize(folder, dry_run=True):
    moved = 0
    for name in os.listdir(folder):
        path = os.path.join(folder, name)

        # Skip subfolders and hidden files
        if not os.path.isfile(path) or name.startswith("."):
            continue

        ext = os.path.splitext(name)[1].lstrip(".").lower() or "no_extension"
        dest_dir = os.path.join(folder, ext)
        dest_path = os.path.join(dest_dir, name)

        # Don't overwrite an existing file
        if os.path.exists(dest_path):
            print(f"SKIP (already exists): {name}")
            continue

        print(f"{'WOULD MOVE' if dry_run else 'MOVE'}: {name} -> {ext}/")
        if not dry_run:
            os.makedirs(dest_dir, exist_ok=True)
            shutil.move(path, dest_path)
        moved += 1

    print(f"\n{moved} file(s) {'would be moved' if dry_run else 'moved'}.")
    if dry_run and moved:
        print("Run again with --run to apply.")


def main():
    if len(sys.argv) < 2:
        print(__doc__)
        sys.exit(1)

    folder = os.path.expanduser(sys.argv[1])
    if not os.path.isdir(folder):
        print(f"Error: '{folder}' is not a folder.")
        sys.exit(1)

    organize(folder, dry_run="--run" not in sys.argv)


if __name__ == "__main__":
    main()
