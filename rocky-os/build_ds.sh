#!/bin/bash
export PATH=$PATH:/root/.cargo/bin
cd /mnt/c/Users/visha/Rocky\ OS/rocky-os/wasm/ds
cargo build --release --target wasm32-wasip1 > /mnt/c/Users/visha/Rocky\ OS/rocky-os/ds_error.log 2>&1
