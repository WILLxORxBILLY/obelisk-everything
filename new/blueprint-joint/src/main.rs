use joint09::{
    joint::lower,
    tree::{sizes, H},
};
fn main() {
    let dir = std::path::PathBuf::from(std::env::args().nth(1).expect("output directory"));
    let g = lower();
    let counts = sizes();
    let mut data = String::from("height,r0,r1,r2,r3,r4,r5,r6,exact_length\n");
    for (h, row) in counts.iter().enumerate() {
        let exact = row[0] - if h > 0 { counts[h - 1][0] } else { 0 };
        data += &format!("{h},{},{exact}\n", row.map(|x| x.to_string()).join(","));
    }
    std::fs::write(dir.join("counts.csv"), data).unwrap();
    // Bind the greatest occupied address for a direct single-case pop.
    // This changes only literal pin values, after compiling every gate.
    let address = counts[H][0] - 1;
    let (head, body) = g
        .source()
        .split_once("read w")
        .map(|(a, b)| (a.to_owned(), b.to_owned()))
        .unwrap();
    let mut pins = head.replace("read undo0 = [0]", "read undo0 = [1]");
    for i in 0..56 {
        if address >> i & 1 == 1 {
            pins = pins.replace(
                &format!("read code{i} = [0]"),
                &format!("read code{i} = [1]"),
            );
        }
    }
    let src = format!("{pins}read w{body}");
    println!(
        "Joint and/xor {:?} pins {} taps {} bytes {}",
        g.stats(),
        g.pins().len(),
        g.taps().len(),
        src.len()
    );
    println!(
        "All depths {} at ten {} padding {}",
        address + 1,
        address + 1 - counts[H - 1][0],
        (1u64 << 56) - 1 - address
    );
    std::fs::write(dir.join("Joint.obl"), src).unwrap()
}
