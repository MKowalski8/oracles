wit_bindgen::generate!();

struct Oracle;

impl Guest for Oracle {
    fn calculate_increase(x: u64) -> u64 {
        x * 2
    }
}

export!(Oracle);
