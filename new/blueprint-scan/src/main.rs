use scan08::{
    dag::{Scan, Weights},
    route::lower,
};
fn main() {
    let dir = std::path::PathBuf::from(std::env::args().nth(1).expect("output directory"));
    let s = Scan::build();
    let w = Weights::build(&s);
    println!(
        "scan {:?} widths {:?} messages {} {:?}",
        s.summary(),
        s.levels.each_ref().map(|z| z.children.len()),
        w.numbers().len(),
        w.levels.each_ref().map(|z| z.children.len())
    );
    for (name, undo) in [("Push", false), ("Pop", true)] {
        let g = lower(&s, &w, undo);
        let mut src = g.source();
        // Prebind one nontrivial public stimulus. The body was emitted before this.
        let row = if undo {
            1103823446273usize
        } else {
            12968866081
        };
        let shift = if undo { 5 } else { 58 };
        let j = if undo { 16862860541951 } else { 2019717503 };
        let (head, body) = src.split_once("read w").unwrap();
        let mut pins = head.to_owned();
        for (key, value) in [
            ("row", row),
            ("shift", shift),
            ("j", j),
            ("time", 10),
            ("actor", 63),
        ] {
            for bit in 0..44 {
                if value >> bit & 1 == 1 {
                    pins = pins.replace(
                        &format!("read {key}{bit} = [0]"),
                        &format!("read {key}{bit} = [1]"),
                    );
                }
            }
        }
        src = format!("{pins}read w{body}");
        println!(
            "{name} and/xor {:?} pins {} taps {} bytes {}",
            g.stats(),
            g.pins().len(),
            g.taps().len(),
            src.len()
        );
        std::fs::write(dir.join(format!("{name}.obl")), src).unwrap();
    }

    for (name, load) in [("Store", false), ("Load", true)] {
        let g = scan08::route::storage(load);
        let src = g.source();
        println!(
            "{name} and/xor {:?} pins {} taps {} bytes {}",
            g.stats(),
            g.pins().len(),
            g.taps().len(),
            src.len()
        );
        std::fs::write(dir.join(format!("{name}.obl")), src).unwrap();
    }
}
