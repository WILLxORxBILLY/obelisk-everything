//! Offline test author only. Select histories of a largest fibre.
use exterior07::{Code, Machine};
fn main() {
    let m = Machine::new(4, 8);
    let (e, size) = m.effects(8).max_by_key(|(_, n)| *n).unwrap();
    let mut words = vec![];
    for j in [0, size - 1, 1 << 20] {
        let mut c = Code { t: 8, e, j };
        let mut w = vec![];
        for _ in 0..8 {
            let (p, a) = m.pop(c).unwrap();
            c = p;
            w.push(a);
        }
        w.reverse();
        words.push(w)
    }
    words.push(vec![1; 8]);
    println!("{}", serde_json::to_string(&words).unwrap())
}
