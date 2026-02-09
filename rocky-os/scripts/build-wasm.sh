#!/bin/bash
set -e
echo "Building WASM components..."
export PATH=$PATH:/root/.cargo/bin
rustup target add wasm32-wasip1
cargo build --release --target wasm32-wasip1 --manifest-path wasm/shell/Cargo.toml
cargo build --release --target wasm32-wasip1 --manifest-path wasm/ds/Cargo.toml

mkdir -p rootfs/wasm
cp wasm/shell/target/wasm32-wasip1/release/shell.wasm rootfs/wasm/
cp wasm/ds/target/wasm32-wasip1/release/ds.wasm rootfs/wasm/
