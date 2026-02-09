#!/bin/bash
export PATH=$PATH:/root/.cargo/bin
cd "$(dirname "$0")"
chmod +x scripts/*.sh build.sh run.sh
./build.sh
