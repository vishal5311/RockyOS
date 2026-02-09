#!/bin/bash
set -e
echo "Installing minimal Ubuntu kernel..."
apt-get update && apt-get install -y linux-image-virtual

# Find the latest vmlinuz
VMLINUZ=$(ls -1 /boot/vmlinuz* | sort -V | tail -n1)

if [ -f "$VMLINUZ" ]; then
  cp "$VMLINUZ" bzImage
  echo "Kernel copied from $VMLINUZ to bzImage"
else
  echo "ERROR: No vmlinuz found!"
  exit 1
fi
