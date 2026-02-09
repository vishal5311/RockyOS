#!/bin/bash
set -e
echo "Creating Initramfs..."
mkdir -p rootfs/{proc,sys,dev,wasm,lib64,lib/x86_64-linux-gnu,bin}

# Copy init binary if it exists
if [ -f "runtime/target/release/init" ]; then
    cp runtime/target/release/init rootfs/init
    chmod +x rootfs/init
else
    echo "ERROR: runtime/target/release/init not found!"
    exit 1
fi

# Copy WASM binaries if they exist
if [ -f "wasm/shell/target/wasm32-wasip1/release/shell.wasm" ]; then
    cp wasm/shell/target/wasm32-wasip1/release/shell.wasm rootfs/wasm/shell.wasm
fi

if [ -f "wasm/ds/target/wasm32-wasip1/release/ds.wasm" ]; then
    cp wasm/ds/target/wasm32-wasip1/release/ds.wasm rootfs/wasm/ds.wasm
fi

# Copy dynamic libraries for `init`
echo "Copying shared libraries..."
cp /lib64/ld-linux-x86-64.so.2 rootfs/lib64/
cp /lib/x86_64-linux-gnu/libc.so.6 rootfs/lib/x86_64-linux-gnu/
cp /lib/x86_64-linux-gnu/libm.so.6 rootfs/lib/x86_64-linux-gnu/
cp /lib/x86_64-linux-gnu/libgcc_s.so.1 rootfs/lib/x86_64-linux-gnu/

# Create a test CSV file
echo "price" > rootfs/data.csv
echo "10" >> rootfs/data.csv
echo "20" >> rootfs/data.csv
echo "30" >> rootfs/data.csv

cd rootfs
find . | cpio -H newc -ov > ../rootfs.cpio
echo "Initramfs created: rootfs.cpio"
