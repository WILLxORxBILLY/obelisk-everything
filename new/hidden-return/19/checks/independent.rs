// Right factor search. Do not assume a reducing move has a legal tight continuation.
use std::collections::{HashMap, HashSet};
type Mat = [u16; 10];
const B: Mat = [36, 20, 11, 4, 2, 1, 128, 64, 512, 256];
const G: Mat = [96, 80, 136, 308, 522, 521, 520, 304, 131, 372];
const A: Mat = [96, 80, 136, 308, 522, 521, 68, 131, 304, 651];
const ID: Mat = [1, 2, 4, 8, 16, 32, 64, 128, 256, 512];
fn mul(m: &Mat, mut x: u16) -> u16 {
    let mut s = 0;
    while x != 0 {
        s ^= m[x.trailing_zeros() as usize];
        x &= x - 1
    }
    s
}
fn span(m: &Mat) -> Vec<u16> {
    let mut out = vec![0];
    for i in 0..10 {
        let v = m[i] ^ ID[i];
        if !out.contains(&v) {
            for j in 0..out.len() {
                out.push(out[j] ^ v)
            }
        }
    }
    out
}
type Memo = HashMap<Mat, Vec<(Mat, u16)>>;
fn build(m: Mat, cache: &mut Memo) -> bool {
    if m == ID {
        return true;
    }
    if let Some(l) = cache.get(&m) {
        return !l.is_empty();
    }
    let w = span(&m);
    let mut seq = vec![];
    for &v in &w[1..] {
        let mut child = m;
        let z = mul(&m, v);
        let q = mul(&B, v);
        for j in 0..10 {
            if q & ID[j] != 0 {
                child[j] ^= z
            }
        }
        if span(&child).len() * 2 == w.len() && build(child, cache) {
            seq.push((child, q))
        }
    }
    let good = !seq.is_empty();
    cache.insert(m, seq);
    good
}
fn walk(
    m: &Mat,
    x: u16,
    p: usize,
    depth: usize,
    mem: &Memo,
    bins: &mut [usize],
    hist: &mut [usize],
) {
    bins[depth] += 1;
    if *m == ID {
        hist[p] += 1;
        return;
    }
    for (y, q) in &mem[m] {
        let hit = (x & q).count_ones() % 2;
        // Recover the actual actor using B inverse.
        let v = mul(&[32, 16, 8, 52, 10, 9, 128, 64, 512, 256], *q);
        walk(
            y,
            x ^ (v * hit as u16),
            p * 2 + hit as usize,
            depth + 1,
            mem,
            bins,
            hist,
        )
    }
}
fn words(m: Mat, expect: &[usize], cap: usize) {
    let mut mem = Memo::new();
    assert!(build(m, &mut mem));
    let mut bins = vec![0; expect.len()];
    let mut hist = [0usize; 128];
    walk(&m, 1, 0, 0, &mem, &mut bins, &mut hist);
    assert_eq!(bins, expect);
    assert_eq!(hist.iter().max(), Some(&cap));
    println!(
        "Tight prefixes {:?}, terminal {}, peak {}",
        bins,
        bins.last().unwrap(),
        cap
    );
}
fn main() {
    words(G, &[1, 15, 120, 360, 720, 720], 48);
    words(
        A,
        &[1, 64, 1920, 28032, 208384, 878592, 2064384, 2064384],
        35000,
    );
    let d = [32, 16, 8, 52, 10, 9, 0, 0, 0, 0];
    let mut set = HashSet::new();
    for x in 0..64 {
        set.insert((x, x));
    }
    loop {
        let n = set.len();
        for (x, y) in set.clone() {
            for m in [A, G] {
                set.insert((mul(&m, x), mul(&d, y)));
            }
        }
        if set.len() == n {
            break;
        }
    }
    let mut price = [0; 1024];
    for (x, y) in set {
        price[x as usize] += 1;
        assert_eq!(((x ^ y) & 51u16).count_ones() % 2, 0)
    }
    assert_eq!(price.iter().sum::<i32>(), 1300);
    assert_eq!(price.iter().filter(|&&c| c > 0).count(), 348);
    assert_eq!(price.iter().max(), Some(&4));
    let mut good = 0;
    for mut v in 0..7usize.pow(9) {
        let mut s = 0;
        let mut seen = 0;
        let mut clean = true;
        for j in 1..=9 {
            let c = 1 << (v % 7);
            v /= 7;
            s ^= c;
            clean &= c < 64 && (seen & c) == 0;
            seen |= c;
            let ok = s & 63 == 63 && j % 4 == 2;
            assert_eq!(ok, clean && seen == 63);
            if ok {
                good += 1
            }
        }
    }
    assert_eq!(good, 720 * 343);
    println!("348 points, 1300 joint states. All 40353607 nine-event streams with all prefixes.");
}
