use cairo_oracle_server::Oracle;
use std::process::ExitCode;

fn calculate_increase(value: u64) -> u64 {
    value * 2
}

fn main() -> ExitCode {
    Oracle::new()
        .provide("calculate_increase", |value: u64| {
            Ok(calculate_increase(value))
        })
        .run()
}
