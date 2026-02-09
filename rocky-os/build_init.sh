#!/bin/bash
set -e
export PATH=$PATH:/root/.cargo/bin
cd /mnt/c/Users/visha/Rocky\ OS/rocky-os/runtime

echo "Building init in /tmp to avoid Windows filesystem issues..."
export CARGO_TARGET_DIR=/tmp/rocky_runtime_target
mkdir -p $CARGO_TARGET_DIR

cargo build --release

echo "Copying binary back..."
cp $CARGO_TARGET_DIR/release/init target/release/init || mkdir -p target/release && cp $CARGO_TARGET_DIR/release/init target/release/init
echo "Build complete: target/release/init"
