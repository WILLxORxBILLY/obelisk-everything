use contact12::{context, typed, Net};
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
    let dest = PathBuf::from(std::env::args().nth(1).expect("output folder"));
    println!("module,pins,taps,products,xors,peak,bytes");
    for (op, mut f) in [
        ("Load", vec![("name", 1)]),
        ("Join", vec![("left", 1), ("right", 2)]),
        ("Split", vec![("code", 36)]),
        ("Open", vec![("code", 36)]),
        ("Pack", vec![]),
        ("Expand", vec![]),
    ] {
        let g = if matches!(op, "Pack" | "Expand") {
            context::build(op)
        } else {
            typed::build(op)
        };
        if op != "Expand" {
            f.push(("law", 16897));
        }
        let text = source(&g, &f);
        let (p, x) = g.stats();
        println!(
            "{op},{},{},{p},{x},{},{}",
            g.pins().len(),
            g.taps().len(),
            g.peak(),
            text.len()
        );
        std::fs::write(dest.join(format!("{op}.obl")), text).unwrap();
    }
}
