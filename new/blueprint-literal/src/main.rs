use literal11::{codec, Net};
use std::path::PathBuf;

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
    use codec::Scheme::*;
    let dest = PathBuf::from(std::env::args().nth(1).expect("directory"));
    println!("module,pins,taps,products,xors,peak,bytes");
    for s in [Dense, Stride, Wide] {
        let label = |x: u128, z: u128, r: u128, d: u128| match s {
            Dense => d,
            Wide => (x << 63) + (z << 57) + r,
            Stride => ((x - 1) * 62 + z - 1) * codec::D + r,
        };
        let l = label(10, 11, 0, 356);
        let r = label(11, 15, 0, 390);
        let p = label(10, 15, 2, 11089);
        for (op, fields) in [
            ("Load", vec![("start", 10), ("actor", 1)]),
            ("Join", vec![("left", l), ("right", r)]),
            ("Split", vec![("code", p)]),
            ("Open", vec![("code", p)]),
        ] {
            let g = codec::build(s, op);
            let src = source(&g, &fields);
            let (p, x) = g.stats();
            let name = if s == Dense {
                op.to_owned()
            } else {
                format!("{s:?}{op}")
            };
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
}
