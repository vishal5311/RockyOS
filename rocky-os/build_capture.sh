#!/bin/bash
export PATH=$PATH:/root/.cargo/bin
cd /mnt/c/Users/visha/Rocky\ OS/rocky-os/runtime
cargo build --release > /mnt/c/Users/visha/Rocky\ OS/rocky-os/compile_error.log 2>&1
