//! Exact raw tape receiver. Only these four-field operations are input.
use num_bigint::BigUint as N;
use std::collections::BTreeMap;
use std::io::{self, Read};
type Record = BTreeMap<N, N>;
#[derive(Clone)]
struct Op {
    left: usize,
    w: usize,
    mask: N,
    bits: N,
}
fn low(a: usize, j: usize) -> N {
    N::from((1u32 << j) - 1) << a
}
fn parse(s: &str) -> (usize, Vec<Op>) {
    let mut rows = s.lines();
    let n = rows.next().unwrap().parse::<usize>().unwrap();
    let ops = rows
        .map(|z| {
            let row = z.split_ascii_whitespace().collect::<Vec<_>>();
            assert_eq!(row.len(), 4);
            let a = row[0].parse::<usize>().unwrap();
            let w = row[1].parse::<usize>().unwrap();
            let m = N::parse_bytes(row[2].as_bytes(), 16).unwrap();
            let b = N::parse_bytes(row[3].as_bytes(), 16).unwrap();
            assert!(matches!(w, 0 | 2 | 4) && a + w <= n && m.bits() <= n as u64 && &m & &b == b);
            Op {
                left: a,
                w,
                mask: m,
                bits: b,
            }
        })
        .collect();
    (n, ops)
}
fn step(r: &Record, o: &Op) -> Record {
    let mut out = Record::new();
    for j in 0..=o.w {
        let delta = low(o.left, j);
        for (z, n) in r {
            let y = z ^ &delta;
            if &y & &o.mask == o.bits {
                *out.entry(y).or_default() += n;
            }
        }
    }
    out
}
fn run(ops: &[Op], start: N) -> (Record, usize) {
    let mut r = Record::from([(start, 1u32.into())]);
    let mut peak = 1;
    for o in ops {
        r = step(&r, o);
        peak = peak.max(r.len());
    }
    (r, peak)
}
fn check(ops: &[Op], path: &[u8]) -> bool {
    let mut z = N::default();
    if ops.len() != path.len() {
        return false;
    }
    for (o, &j) in ops.iter().zip(path) {
        if j as usize > o.w {
            return false;
        }
        z ^= low(o.left, j as usize);
        if &z & &o.mask != o.bits {
            return false;
        }
    }
    // Replay literally, including every prior test. Undo's stop digits are charged.
    for (o, &j) in ops.iter().zip(path).rev() {
        assert_eq!(&z & &o.mask, o.bits);
        z ^= low(o.left, j as usize)
    }
    assert_eq!(z, N::default());
    true
}
fn main() {
    let mut s = String::new();
    io::stdin().read_to_string(&mut s).unwrap();
    let mut sections = s.split("===\n");
    let (n, ops) = parse(sections.next().unwrap());
    let (r, peak) = run(&ops, N::default());
    println!(
        "{} {} {} {} {}",
        n,
        ops.len(),
        peak,
        r.len(),
        r.values().sum::<N>()
    );
    for z in sections {
        let p: Vec<u8> = z.trim().bytes().map(|b| b - b'0').collect();
        assert!(check(&ops, &p));
        let mut rejected = 0;
        for (i, o) in ops.iter().enumerate() {
            for k in 0..=o.w as u8 {
                if k == p[i] {
                    continue;
                }
                let mut bad = p.clone();
                bad[i] = k;
                assert!(!check(&ops, &bad));
                rejected += 1;
            }
        }
        println!("Verified forward, backward and {rejected} unique single-stop substitutions.");
    }
}
#[test]
fn guard() {
    let (_, v) = parse("2\n0 2 0 0\n0 2 2 0\n");
    let (r, _) = run(&v, N::default());
    assert_eq!(r.values().sum::<N>(), N::from(5u32));
    assert!(!check(&v, &[1, 3]));
}
#[test]
fn empty() {
    let (_, v) = parse("2\n0 0 1 1\n");
    assert!(run(&v, N::default()).0.is_empty());
}
#[test]
fn wide() {
    let (_, v) = parse("200\n161 4 0 0\n");
    assert_eq!(run(&v, N::default()).0.len(), 5)
}
