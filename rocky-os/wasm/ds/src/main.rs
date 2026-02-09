use polars::prelude::*;
use std::env;

fn main() {
    let args: Vec<String> = env::args().collect();
    if args.len() < 2 {
        println!("usage: ds.wasm <csv_path>");
        return;
    }
    
    let file_path = &args[1];
    println!("Loading data from: {}", file_path);

    let df = match CsvReader::from_path(file_path) {
        Ok(reader) => match reader.finish() {
            Ok(df) => df,
            Err(e) => {
                println!("Error parsing CSV: {}", e);
                return;
            }
        },
        Err(e) => {
            println!("Error opening file: {}", e);
            return;
        }
    };

    println!("rows: {}", df.height());
    println!("columns: {}", df.width());

    for s in df.get_columns() {
        if let Some(m) = s.mean() {
            println!("mean({}) = {:.4}", s.name(), m);
        }
    }

    println!("done");
}
