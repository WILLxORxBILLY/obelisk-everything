use std::path::PathBuf;
use tree10::{codec, Net};

fn source(g: &Net, fields: &[(&str, u128)]) -> String {
    let raw = g.source();
    let (head, body) = raw.split_once("read w").unwrap();
    let mut head = head.to_owned();
    for &(k, n) in fields {
        for i in 0..69 {
            if n >> i & 1 != 0 {
                let wire = format!("read {k}{i} = ");
                assert!(head.contains(&wire));
                head = head.replace(&format!("{wire}[0]"), &format!("{wire}[1]"));
            }
        }
    }
    format!("{head}read w{body}")
}
fn main() {
    let dest = PathBuf::from(std::env::args().nth(1).expect("output folder"));
    let a = (1 << 56) + 2u128;
    let aa = (2 << 56) + 2;
    let left = (4 << 56) + 2;
    println!("module,pins,taps,products,xors,peak,bytes");
    for (name, g, fields) in [
        (
            "Load",
            codec::load(),
            vec![("mode", 1), ("start", 2), ("actor", 1)],
        ),
        (
            "Join",
            codec::join(),
            vec![("mode", 1), ("left", aa), ("right", a)],
        ),
        ("Split", codec::split(), vec![("mode", 1), ("code", left)]),
        ("Open", codec::open(), vec![("mode", 1), ("code", left)]),
    ] {
        let src = source(&g, &fields);
        let (p, x) = g.stats();
        println!(
            "{name},{},{},{p},{x},{},{}",
            g.pins().len(),
            g.taps().len(),
            g.peak(),
            src.len()
        );
        std::fs::write(dest.join(format!("{name}.obl")), src).unwrap();
    }
}
