use starknet::ContractAddress;

use snforge_std::{declare, ContractClassTrait, DeclareResultTrait};

use oracles::IHelloStarknetSafeDispatcher;
use oracles::IHelloStarknetSafeDispatcherTrait;
use oracles::IHelloStarknetDispatcher;
use oracles::IHelloStarknetDispatcherTrait;

// It should work like this, but due to a dependency issue in snforge (probably to old version) it doesn't work.
// Actually it returns `Result::Ok(0)` if everything is fine, otherwise it returns `Result::Ok(1)`, so it seams the return code is returned.
// mod my_oracle {
//     pub fn calculate_increase(x: felt252) -> oracle::Result<felt252> {
//         oracle::invoke(
//             "stdio:cargo -q run --manifest-path my_oracle/Cargo.toml",
//             'calculate_increase',
//             (x,),
//         )
//     }
// }

// A simple test to work with above oracle.
// #[test]
// fn test_increase_balance() {
//     let contract_address = deploy_contract("HelloStarknet");
//     let dispatcher = IHelloStarknetDispatcher { contract_address };
//     let balance_before = dispatcher.get_balance();
//     println!("Balance before: {:?}", balance_before);

//     let increase = my_oracle::calculate_increase(balance_before).unwrap();
//     println!("Increase: {:?}", increase);
//     dispatcher.increase_balance(increase);
//     let balance_after = dispatcher.get_balance();

//     assert_eq!(balance_after, balance_before + increase);
// }

// Working example (workaround is to return Result<Result<felt252, ByteArray>> instead of Result<felt252>).
mod my_oracle {
    pub fn calculate_increase(x: felt252) -> oracle::Result<Result<felt252, ByteArray>> {
        oracle::invoke(
            "stdio:cargo -q run --manifest-path my_oracle/Cargo.toml",
            'calculate_increase',
            (x,),
        )
    }
}

#[test]
fn test_increase_balance() {
    let contract_address = deploy_contract("HelloStarknet");
    let dispatcher = IHelloStarknetDispatcher { contract_address };
    let balance_before = dispatcher.get_balance();
    println!("Balance before: {:?}", balance_before);

    // It is the same but with two unwraps.
    let increase = my_oracle::calculate_increase(balance_before).unwrap().unwrap();
    println!("Increase: {:?}", increase);

    dispatcher.increase_balance(increase);
    let balance_after = dispatcher.get_balance();

    assert_eq!(balance_after, balance_before + increase);
}

fn deploy_contract(name: ByteArray) -> ContractAddress {
    let contract = declare(name).unwrap().contract_class();
    let (contract_address, _) = contract.deploy(@ArrayTrait::new()).unwrap();
    let dispatcher = IHelloStarknetDispatcher { contract_address };

    dispatcher.increase_balance(100);
    contract_address
}
