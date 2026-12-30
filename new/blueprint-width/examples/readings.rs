//! All complete four-site outcomes and their single-site disagreement totals.
use blueprint::Total;
use blueprint_width::Wide;
fn pair(t: Total) -> [u64; 2] {
    [t.count.try_into().unwrap(), t.mass.try_into().unwrap()]
}
fn main() {
    let mut r = Wide::new(4, 3);
    for _ in 0..3 {
        r.draw(&[0, 1], &[2, 0, 1, 3]);
    }
    let mut rows = vec![];
    for v in 0..16 {
        let word: Vec<_> = (0..4).map(|i| v >> i & 1 == 1).collect();
        let mut rec = Wide::load(&r.checkpoint(&word).save()).unwrap();
        let mut tails = vec![pair(rec.total())];
        rec.reuse(&[0]);
        for (i, &b) in word.iter().enumerate().take(3) {
            tails.push(pair(rec.ask(&[(i, !b)]).yes));
        }
        rows.push(tails);
    }
    println!("{}", serde_json::to_string(&rows).unwrap());
}
