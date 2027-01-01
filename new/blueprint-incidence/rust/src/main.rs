//! Independent local generation from the commissioned entry, complete hits, quota and tap menu.
use num_bigint::BigUint as N;
use std::io::{self, BufRead, Write};
fn grow(depth: usize, hits: u8, count: [u8; 4], phase: u32, obs: u32, out: &mut Vec<u32>) {
    if depth == 9 {
        assert_eq!(hits, 5);
        out.push(obs);
        return;
    }
    for a in 0..=4 {
        if depth == 4 {
            if a != 4 || hits & 16 != 0 {
                continue;
            }
        } else if a == 4 || count[a] >= 2 || hits & (1 << a) == 0 {
            continue;
        }
        let mut next = count;
        let mut q = phase;
        let mut h = hits;
        if a < 4 {
            for n in &count[a + 1..] {
                q ^= u32::from(n & 1)
            }
            next[a] += 1;
            h ^= 31 ^ (1 << a);
        }
        let mut o = obs | (q << (8 + depth));
        for (i, (d, tap)) in [(1, 1), (2, 3), (2, 5), (3, 5), (6, 3), (6, 5), (7, 3)]
            .iter()
            .copied()
            .enumerate()
        {
            if d == depth + 1 {
                o |= ((h & tap).count_ones() % 2) << i;
            }
        }
        grow(depth + 1, h, next, q, o, out);
    }
}
fn local() -> Vec<u32> {
    let mut w = vec![];
    grow(0, 5, [0; 4], 0, 0, &mut w);
    w
}
// Two sets of observed transcripts, indexed by incoming sign. Intersect
// equal projections. Only differences of outgoing signs need survive.
fn rel(mask: u32, words: &[u32]) -> u8 {
    let mut r = 1;
    for x in words {
        for y in words {
            let z = x ^ y;
            if z & mask == 0 {
                r |= 1 << (z >> 16);
            }
            if (z ^ (1023 << 7)) & mask == 0 {
                r |= 1 << (3 - (z >> 16));
            }
            if r == 15 {
                return r;
            }
        }
    }
    r
}
fn solve(s: &[u8], words: &[u32]) -> String {
    let m = s.iter().take_while(|&&b| b == b'1').count();
    if s.len() <= m
        || s.iter().any(|&b| b != b'0' && b != b'1')
        || (s.len() - 1) % 18 != 0
        || (s.len() - 1) / 18 != m
    {
        return "0".into();
    }
    let r: Vec<_> = s[m + 1..]
        .chunks_exact(17)
        .map(|a| {
            rel(
                a.iter().rev().fold(0, |x, b| 2 * x + u32::from(*b - b'0')),
                words,
            )
        })
        .collect();
    let mut suffix = vec![false; m + 1];
    for i in (0..m).rev() {
        suffix[i] = r[i] & 4 != 0 || suffix[i + 1] && r[i] & 8 != 0
    }
    let mut entry = false;
    let mut group = None;
    let mut id = vec![];
    let mut sizes = vec![];
    for i in 0..m {
        let has_switch = entry && r[i] & 4 != 0 || suffix[i + 1] && r[i] & 2 != 0;
        if !entry || !suffix[i] {
            group = None
        }
        let j = if has_switch {
            *group.get_or_insert_with(|| {
                sizes.push(0usize);
                sizes.len() - 1
            })
        } else {
            sizes.push(0);
            sizes.len() - 1
        };
        id.push(j);
        sizes[j] += 1;
        entry = r[i] & 2 != 0 || entry && r[i] & 8 != 0;
    }
    let mut ans = format!("1{}0", "1".repeat(sizes.len()));
    let mut n = N::from(1u8);
    let mut c = n.clone();
    for (j, k) in sizes.into_iter().enumerate() {
        for &t in &id {
            ans.push(if t == j { '1' } else { '0' })
        }
        let mut a = N::from(1u8);
        let (mut b, mut d, mut f) = (a.clone(), a.clone(), a.clone());
        for _ in 0..k {
            a *= 3u8;
            b *= 2u8;
            d *= 6u8;
            f *= 8u8;
        }
        n *= 2u8 * a - b;
        c *= d.max(f >> 1usize);
    }
    for x in [n, c] {
        let y = x.to_str_radix(2);
        ans.push_str(&"1".repeat(y.len()));
        ans.push('0');
        ans.push_str(&y)
    }
    ans
}
fn main() {
    let words = local();
    match std::env::args().nth(1).as_deref() {
        Some("--relations") => io::stdout()
            .lock()
            .write_all(&(0..131072).map(|m| rel(m, &words)).collect::<Vec<u8>>())
            .unwrap(),
        Some("--traces") => {
            for x in words {
                println!("{x}")
            }
        }
        None => {
            for line in io::stdin().lock().lines() {
                println!("{}", solve(line.unwrap().as_bytes(), &words))
            }
        }
        _ => panic!("use --relations, --traces or line protocol"),
    }
}
#[test]
fn cases() {
    let w = local();
    assert_eq!(w.len(), 44);
    assert_eq!(w.iter().filter(|&&x| x >> 16 == 1).count(), 16);
    assert_eq!(solve(b"0", &w), "10101101");
    assert_eq!(solve(b"100", &w), "0");
    assert_eq!(rel(106, &w), 9);
    assert_eq!(rel(0, &w), 15);
}
