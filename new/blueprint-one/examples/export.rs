use blueprint_binary::reset;
use blueprint_one::{allocate, arms, fixture};
use serde_json::json;
fn main() {
    for (name, g) in [
        ("delayed", fixture(8, 32)),
        ("odd_depth", fixture(5, 1)),
        ("anchor", arms(8)),
        ("tight", reset(16)),
    ] {
        let a = allocate(&g).unwrap();
        println!(
            "{}",
            json!({"name":name,"graph":g.json(),"allocation":a.json()})
        );
    }
}
