use std::io::{self, Write};
use std::thread;
use std::time::Duration;

fn main() {
    // Clear screen using ANSI escape code
    print!("\x1B[2J\x1B[1;1H");
    
    // ASCII Art Banner
    println!(r#"
  _____            _              ____   _____ 
 |  __ \          | |            / __ \ / ____|
 | |__) |___   ___| | ___   _   | |  | | (___  
 |  _  // _ \ / __| |/ / | | |  | |  | |\___ \ 
 | | \ \ (_) | (__|   <| |_| |  | |__| |____) |
 |_|  \_\___/ \___|_|\_\\__, |   \____/|_____/ 
                         __/ |                 
                        |___/                  
"#);

    println!("\n    Owner: K S VISHAL");
    println!("    System: Rocky OS v0.1 (Data Science Edition)");
    println!("    Kernel: Linux (Custom Build)");
    println!("");
    println!("--------------------------------------------------");
    println!("");
    
    println!("[1] - Run Custom Data Science Tool (ds.wasm)");
    println!("[2] - Launch WASM Shell");
    println!("[3] - System Info");
    println!("[4] - Reboot System");
    println!("");
    
    println!("Choose your option: ");
    
    // In a real init, we would read input. 
    // Since we are minimal and maybe no keyboard driver fully interactive in this simple mode without tty setup:
    // We will simulate a "ready" state.
    
    // Flush stdout to ensure display
    io::stdout().flush().unwrap();

    // Loop forever to keep PID 1 alive
    loop {
        // Here we could poll for input if we had libc and tty setup.
        // For now, just keep the process alive.
        thread::sleep(Duration::from_secs(3600));
    }
}
