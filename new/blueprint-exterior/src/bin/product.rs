//! Execute the published 36-bit controller inside a packed exterior fibre.
use blueprint_port::{compile, Plan};
use num_bigint::BigInt as Z;
use serde_json::{json, Value};
fn plan(g: &Value, b: usize) -> Plan {
    let w = serde_json::from_value(g["widths"].clone()).unwrap();
    let edges: Vec<(usize, usize, usize)> = serde_json::from_value(g["edges"].clone()).unwrap();
    compile(w, &edges, b).unwrap()
}
fn main() {
    let g = include_str!("../../../blueprint-port/cases.jsonl")
        .lines()
        .map(|s| serde_json::from_str::<Value>(s).unwrap())
        .find(|x| x["name"] == "guard-7-10000")
        .unwrap();
    let p = plan(&g, 10000);
    let y = p.summary();
    assert_eq!(p.hi, p.lo);
    let old = include_str!("../../../blueprint-port/evidence/allocations.jsonl")
        .lines()
        .map(|s| serde_json::from_str::<Value>(s).unwrap())
        .find(|x| x["upper"] == "47278194688" && x["equal"] == true)
        .unwrap();
    for (k, v) in y.as_object().unwrap() {
        assert_eq!(v, &old[k]);
    }
    let cap = 47278194688u128;
    let dec = |v: Z| u128::try_from(v).unwrap();
    for (label, c) in [("plane", 2u128), ("four", 1075200), ("six", 16862860541952)] {
        for (strategy, radix) in [("diagonal", c), ("independent", c * c)] {
            let total = cap * radix;
            let mut trials = 0;
            for h in [0, radix / 2, radix - 1] {
                for (i, w) in p.widths.iter().enumerate() {
                    for x in [0, (1u64 << w) - 1] {
                        for copy in [Z::from(0), &p.hi[i] - 1u8] {
                            let z = h * cap + dec(p.pack(i, &Z::from(x), &copy).unwrap());
                            for a in 0..2 {
                                if let Some((u, d)) = p.call(a, &Z::from(z % cap)) {
                                    let w = (z / cap) * cap + dec(u);
                                    assert!(w < total);
                                    let q = (w / cap) * cap
                                        + dec(p.undo(a, &Z::from(w % cap), d).unwrap());
                                    assert_eq!(z, q);
                                    trials += 1;
                                }
                            }
                        }
                    }
                }
            }
            let l = plan(&g, 35).summary();
            let price = |k: &str| l[k].as_str().unwrap().parse::<u128>().unwrap() * radix;
            println!(
                "{}",
                json!({"label":label,"strategy":strategy,"slots":total.to_string(),
     "bits":128-(total-1).leading_zeros(),"trials":trials,
     "after35":[128-(price("lower")-1).leading_zeros(),128-(price("upper")-1).leading_zeros()]})
            );
        }
    }
}
