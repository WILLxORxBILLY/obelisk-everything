//! Read the actual native receipt and compile the requested interfaces.
use blueprint_realization::{machine::*, product::Bin};
fn main() {
    let j: serde_json::Value =
        serde_json::from_str(include_str!("../evidence/signed.json")).unwrap();
    let vals = &j["payload"]["result"]["values"];
    let y = (0..64)
        .map(|x| vals["answer"][x].as_u64().unwrap() as usize)
        .collect::<Vec<_>>();
    let build = |bits: &[usize]| {
        (0..64)
            .map(|x| Row {
                visible: y[x],
                actions: bits
                    .iter()
                    .map(|&i| {
                        Some(vec![Edge {
                            slot: 0,
                            out: y[x],
                            command: i,
                            target: x ^ i,
                            weight: 1,
                        }])
                    })
                    .collect(),
            })
            .collect()
    };
    let weights = vec![Bin::of(1, 1); 64];
    for (bits, want) in [(vec![], 2), (vec![1, 2], 9)] {
        let m = Machine::compile(build(&bits), Mode::BothWays).unwrap();
        let Reply::Exact(a) = m.load(&weights).unwrap().ask(|t| t == 0) else {
            panic!()
        };
        assert_eq!(a.yes.count, 48u8.into());
        assert_eq!(a.no.count, 16u8.into());
        assert_eq!(m.size(), want);
        assert_eq!(m.receipt_alphabet(), Some(1));
        for x in 0..64 {
            for (a, mask) in bits.iter().enumerate() {
                let w = m.dispatch(m.codes()[x], a, 0).unwrap();
                assert_eq!(w.target, m.codes()[x ^ mask]);
                assert_eq!(m.undo(w.target, a, 0, 0), Some(m.codes()[x]));
            }
        }
        println!(
            "flip masks {bits:?}, {} classes, 48 positive, 16 negative",
            m.size()
        );
    }
    // v=1 is an input filter before terminal projection, or requires a retained v.
    let f: Vec<_> = (0..64).map(|x| Bin::of(x % 2, x % 2)).collect();
    let m = Machine::compile(build(&[]), Mode::Exact).unwrap();
    let Reply::Exact(a) = m.load(&f).unwrap().ask(|t| t == 0) else {
        panic!()
    };
    assert_eq!(a.yes.count, 20u8.into());
    assert_eq!(a.no.count, 12u8.into());
    println!("v=1 before projection, 20 positive, 12 negative");
}
