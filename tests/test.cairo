mod my_oracle {
    pub fn calculate_increase(x: u64) -> oracle::Result<u64> {
        oracle::invoke("wasm:example_oracle.wasm", "calculate-increase", x)
    }
}

mod my_oracle2 {
    pub fn calculate_increase(x: u64) -> oracle::Result<Result<u64, ByteArray>> {
        oracle::invoke("wasm:example_oracle.wasm", "calculate-increase", x)
    }
}


#[test]
fn test_increase_oracle() {
    let value = 100;
    let increased_value = my_oracle::calculate_increase(value).unwrap();
    assert_eq!(increased_value, value * 2);
}

#[test]
fn test_increase_oracle2() {
    let value = 100;
    let increased_value = my_oracle2::calculate_increase(value).unwrap().unwrap();
    assert_eq!(increased_value, value * 2);
}

