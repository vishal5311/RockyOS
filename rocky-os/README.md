# Rocky OS (Data Science Edition)
**Owner: K S VISHAL**

A minimal Linux-based operating system designed for data science workloads, featuring a custom Rust init process and WASM runtime.

## 🚀 How to Run

To boot Rocky OS immediately in QEMU:

1. Open your WSL terminal (Ubuntu).
2. Navigate to the project directory:
   ```bash
   cd "rocky-os"
   ```
3. Run the all-in-one boot script:
   ```bash
   sudo bash quick_run.sh
   ```

This script will automatically:
- Install the kernel (if missing).
- Build the `initramfs` filesystem.
- Launch QEMU with the custom OS.

## 🛠️ Development

### Rebuilding Components

If you modify the source code, rebuild the specific component before running `quick_run.sh`:

- **Runtime (init)**:
  ```bash
  sudo bash build_init.sh
  ```

- **WASM Tools (ds.wasm, shell.wasm)**:
  ```bash
  bash scripts/build-wasm.sh
  ```

### Project Structure
- `runtime/`: Rust-based PID 1 init process (bootloader & menu).
- `wasm/`: Data science tools and shell (compiled to WASM).
- `rootfs/`: Filesystem structure (generated).
- `scripts/`: Build automation scripts.
