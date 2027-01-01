use std::collections::{HashMap, HashSet, VecDeque};
const B: [u16; 8] = [22, 41, 73, 134, 97, 146, 148, 104];
type State = [u16; 3];
fn dot(x: u16, y: u16) -> u16 {
    let mut z = 0;
    for (j, v) in B.iter().enumerate() {
        if x >> j & 1 == 1 {
            z ^= v
        }
    }
    ((z & y).count_ones() & 1) as u16
}
fn mul(x: u16, y: u16) -> u16 {
    let mut z = x ^ y;
    for (j, v) in B.iter().enumerate() {
        if x >> j & 1 == 1 {
            z ^= (((v & ((1 << j) - 1) | (1 << j)) & y).count_ones() as u16 & 1) << 8
        }
    }
    z
}
fn step(f: &[u16], mut s: State, i: u8) -> Option<State> {
    let (j, x) = match i {
        8 => (1, s[0]),
        9 => (2, s[0]),
        _ => (0, f[i as usize]),
    };
    if dot(x, s[j]) == 0 {
        return None;
    }
    s[j] = mul(s[j], x);
    Some(s)
}
fn reach(f: &[u16], start: State, menu: &[u8], goal: State) {
    let mut que = VecDeque::from([goal]);
    let mut dist = HashMap::from([(goal, 0u8)]);
    while let Some(s) = que.pop_front() {
        for &i in menu {
            if let Some(t) = step(f, s, i) {
                let q = step(f, step(f, t, i).unwrap(), i).unwrap();
                assert_eq!(step(f, q, i), Some(s));
                if !dist.contains_key(&q) {
                    dist.insert(q, 1 + dist[&s]);
                    que.push_back(q);
                }
            }
        }
    }
    assert_eq!((dist.len(), dist[&start]), (3200, 8));
    let mut sets = [HashSet::new(), HashSet::new()];
    let mut outer = sets.clone();
    // Preserve exact signed actor histogram and first and last two service indices.
    // A nibble stores the multiplicity of one role.
    let mut states = HashMap::from([((start, 0u64, 0u16, 0u16), 1u64)]);
    let mut record = [0u8; 4];
    for depth in 1..=12 {
        let mut next = HashMap::new();
        for ((s, h, first, last), n) in states {
            for &i in menu {
                if let Some(t) = step(f, s, i) {
                    if depth + dist[&t] > 12 {
                        continue;
                    }
                    let z = i as u16 + 1;
                    let a = if first < 16 && i < 8 {
                        16 * first + z
                    } else {
                        first
                    };
                    let b = if i < 8 { 16 * (last % 16) + z } else { last };
                    *next.entry((t, h + (1u64 << (4 * i)), a, b)).or_insert(0) += n;
                }
            }
        }
        states = next;
        let mut num = 0;
        for s in sets.iter_mut().chain(outer.iter_mut()) {
            s.clear()
        }
        for (&(s, h, a, b), &count) in &states {
            if s == goal {
                num += count;
                if [1, 2].contains(&(a >> 4)) {
                    let t = (a >> 4) as usize - 1;
                    sets[t].insert(h);
                    if (a, b) == [(0x14, 0x52), (0x26, 0x31)][t] {
                        outer[t].insert(h);
                    }
                }
            }
        }
        let mut j = 0;
        for q in [&sets, &outer] {
            for test in [
                !q[0].is_empty() && !q[1].is_empty(),
                !q[0].is_disjoint(&q[1]),
            ] {
                if record[j] == 0 && test {
                    record[j] = depth
                }
                j += 1
            }
        }
        if depth >= 8 {
            assert_eq!(
                num,
                if menu.len() == 8 {
                    [2, 0, 72, 0, 2876]
                } else {
                    [2, 13, 138, 1233, 9992]
                }[depth as usize - 8],
                "depth {}",
                depth
            );
        }
    }
    println!(
        "Rust signed endpoint, menu {} thresholds {:?}",
        menu.len(),
        record
    );
    assert_eq!(
        record,
        if menu.len() == 8 {
            [10, 12, 12, 12]
        } else {
            [10, 11, 11, 12]
        }
    );
}
fn main() {
    let mut count = 0;
    for r in [63, 94, 97, 104, 134, 176, 185, 209, 216, 238] {
        for s in [63, 94, 97, 104, 134, 176, 185, 209, 216, 238] {
            if r >= s || dot(r, s) == 0 {
                continue;
            }
            for flags in 0u16..16 {
                let g = |v: u16, j: usize| v ^ (((flags >> j) & 1) << 8);
                let (p, u, v, x) = (g(r ^ 36, 0), g(r ^ 100, 1), g(s ^ 100, 2), g(7, 3));
                let c = mul(p, u);
                let d = mul(v, u);
                let q = mul(v, c);
                let f = [u, v, p, p ^ 256, q, q ^ 256, c, d];
                let start = [x, d, c];
                let mut terminals = HashSet::new();
                for bits in 0..8u8 {
                    let t = bits & 1;
                    let a = bits >> 1 & 1;
                    let b = bits >> 2;
                    let w = [t, 8, 2 + t * 2 + a, 8, 9, 4 - t * 2 + b, 9, 1 - t];
                    let mut dest = start;
                    for &i in &w {
                        dest = step(&f, dest, i).unwrap();
                    }
                    assert!(terminals.insert(dest));
                    assert_eq!(
                        dest,
                        [
                            x ^ (((a ^ b) as u16) << 8),
                            f[(4 - 2 * t) as usize] ^ (((a ^ t) as u16) << 8),
                            f[(1 - t) as usize] ^ (((1 ^ b) as u16) << 8)
                        ]
                    );
                    if r == 63 && s == 94 && bits == 2 && flags == 0 {
                        for m in [
                            &[0, 1, 2, 3, 4, 5, 8, 9][..],
                            &[0, 1, 2, 3, 4, 5, 6, 7, 8, 9][..],
                        ] {
                            reach(&f, start, m, dest);
                        }
                    }
                    count += 1;
                }
            }
        }
    }
    assert_eq!(count, 3840);
    println!("Independent formulas at {count} signed endpoints");
}
