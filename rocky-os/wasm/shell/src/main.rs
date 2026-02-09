use std::env;
use std::process::Command;

fn main() {
    let args: Vec<String> = env::args().collect();

    if args.len() < 2 {
        println!("Rocky OS Shell");
        println!("usage: /wasm/shell.wasm <prog> [args]");
        return;
    }

    let mut cmd = Command::new(&args[1]);
    for a in &args[2..] {
        cmd.arg(a);
    }

    match cmd.status() {
        Ok(status) => {
            if !status.success() {
                println!("Command exited with status: {}", status);
            }
        }
        Err(e) => println!("Failed to execute command: {}", e),
    }
}
