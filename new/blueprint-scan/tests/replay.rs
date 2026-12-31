//! Check the native receipts with scalar 07B and literal ordered hit actions.
use exterior07::{
    factor::{Counter, Effect},
    hit,
};
use serde_json::Value;
fn n(v: &Value) -> u64 {
    v.as_u64().unwrap()
}
#[test]
fn actual_calls() {
    let audit: Value = serde_json::from_str(include_str!("../evidence/live.json")).unwrap();
    let mut solver = Counter::default();
    let mut accepted = 0;
    for lane in audit["lanes"].as_array().unwrap() {
        let mut e = Effect::root();
        let mut j = 0;
        let mut literal: [u8; 64] = std::array::from_fn(|x| x as u8);
        for time in 0..10 {
            let a = n(&lane["word"][time]);
            let f = &lane["push"][time];
            let b = &lane["pop"][9 - time];
            assert_eq!(f, b);
            assert_eq!(n(&f["actor"]), a);
            assert_eq!(n(&f["prior"]["j"]) as u128, j);
            assert_eq!(n(&f["width"]) as u128, solver.count(time, &e));
            let (target, ord) = solver.append(time, &e, j, a).unwrap();
            assert_eq!(solver.pop(time + 1, &target, ord), Some((e, j, a)));
            e = target;
            j = ord;
            let u = &f["target"];
            assert_eq!(n(&u["j"]) as u128, j);
            assert_eq!(n(&u["count"]) as u128, solver.count(time + 1, &e));
            let (mask, shift) = e.describe(6);
            assert_eq!(shift, n(&u["shift"]));
            for (x, y) in literal.iter_mut().enumerate() {
                *y = if hit(*y, a as u8) { *y ^ a as u8 } else { 0 };
                let in_rows = u["rows"].as_array().unwrap().iter().all(|p| {
                    let r = n(p) as u8;
                    hit(x as u8, r & 63) == (r >= 64)
                });
                assert_eq!(in_rows, mask >> x & 1 != 0);
                assert_eq!(*y, if in_rows { x as u8 ^ shift as u8 } else { 0 })
            }
            accepted += 1;
        }
    }
    assert_eq!(accepted, 60);
    println!("60 exact ordinal and inverse checks with 07B and 3840 literal starts including zero");
}
