#!/bin/bash
set -e
echo "Building Runtime (PID 1)..."
export PATH=$PATH:/root/.cargo/bin
export CC=cc
cargo build --release --manifest-path runtime/Cargo.toml
mkdir -p rootfs
cp runtime/target/release/init rootfs/init
chmod +x rootfs/init
