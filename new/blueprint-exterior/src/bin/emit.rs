//! emit RANK LOWER_PHASE push|pop < input.json > operation.obl
use exterior07::Machine;
fn main() {
    let args: Vec<_> = std::env::args().collect();
    let n: u32 = args[1].parse().unwrap();
    let t: usize = args[2].parse().unwrap();
    assert!(
        (matches!(n, 2 | 4) || n == 6 && t == 9)
            && t < 10
            && matches!(&args[3][..], "push" | "pop")
    );
    let cases: Vec<[u64; 3]> = serde_json::from_reader(std::io::stdin()).unwrap();
    let pop = args[3] == "pop";
    let net = if n == 6 {
        Machine::incoming(6, 10, 1, 4).circuit(6, 0, pop)
    } else {
        Machine::new(n, t + 1).circuit(n, t, pop)
    };
    print!("{}", net.source(&cases));
}
