FROM ubuntu:24.04

# Avoid prompts
ENV DEBIAN_FRONTEND=noninteractive

# 1. Install System Requirements
RUN apt-get update && apt-get install -y \
    build-essential \
    clang \
    lld \
    qemu-system-x86 \
    curl \
    git \
    cpio \
    libssl-dev \
    bc \
    flex \
    bison \
    xz-utils \
    && rm -rf /var/lib/apt/lists/*

# 2. Setup Rust & Wasm32-Wasi
RUN curl https://sh.rustup.rs -sSf | sh -s -- -y
ENV PATH="/root/.cargo/bin:${PATH}"
RUN rustup target add wasm32-wasi

WORKDIR /work
COPY . .

# Ensure scripts are executable
RUN chmod +x scripts/*.sh build.sh run.sh

# Run the build
RUN ./build.sh

# The container will stay alive or we can extract artifacts
CMD ["./run.sh"]
