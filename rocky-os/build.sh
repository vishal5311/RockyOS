#!/bin/bash
set -e
echo "Starting Rocky OS Build Process..."

bash scripts/build-runtime.sh
bash scripts/build-wasm.sh
# Note: Kernel build can be slow, skipping if bzImage already exists
if [ ! -f bzImage ]; then
    bash scripts/build-kernel.sh
fi
bash scripts/build-initramfs.sh

echo "Build complete! Run ./run.sh to boot."
