#!/bin/bash
set -e
export PATH=$PATH:/root/.cargo/bin
cd /mnt/c/Users/visha/Rocky\ OS/rocky-os

echo "Making scripts executable..."
chmod +x scripts/*.sh run.sh

echo "Building Kernel (Installing pre-built)..."
sudo apt-get update && sudo apt-get install -y linux-image-virtual qemu-system-x86
bash scripts/build-kernel.sh || { echo "Kernel setup failed"; exit 1; }

echo "Building Initramfs..."
# Ensure permissions are correct for cp
sudo bash scripts/build-initramfs.sh || { echo "Initramfs build failed"; exit 1; }

echo "Booting Rocky OS..."
qemu-system-x86_64 \
  -kernel bzImage \
  -initrd rootfs.cpio \
  -nographic \
  -append "console=ttyS0 quiet"
