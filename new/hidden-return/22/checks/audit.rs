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
                            detector(&f, start, m);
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
// Grade-only reachability, followed by an upward closure on omitted reads.
// A set of omitted coordinates is unsafe if it contains a difference support.
fn detector(f: &[u16], start: State, menu: &[u8]) {
    let clean = |s: State| s.map(|u| u & 255);
    let profile = |s: State| {
        let r = [s[0], s[1], s[2], f[0], f[1], f[2], f[4]];
        let mut p = 0usize;
        for i in 0..3 {
            for j in i + 1..7 {
                p = p * 2 + dot(r[i], r[j]) as usize;
            }
        }
        p
    };
    let goals = [profile([7, f[4], f[1]]), profile([7, f[2], f[0]])];
    let mut rows = HashSet::from([clean(start)]);
    for i in 1..=14 {
        let old = rows.clone();
        for s in old {
            for &a in menu {
                if let Some(z) = step(f, s, a) {
                    rows.insert(clean(z));
                }
            }
        }
        if i != 8 && i != 14 {
            continue;
        }
        let n = 1 << 15;
        let mut bad = vec![0u8; n];
        let mut seen = HashSet::new();
        for &s in &rows {
            let r = profile(s);
            assert!(seen.insert(r));
            for j in 0..2 {
                if r != goals[j] {
                    bad[r ^ goals[j]] |= 1 << j
                }
            }
        }
        for b in 0..15 {
            for k in 0..n {
                bad[k] |= bad[k & !(1 << b)]
            }
        }
        let mut fixed = 16;
        let mut cost = [[16; 15]; 2];
        for m in 0..n {
            let d = 15 - m.count_ones();
            if bad[m] == 0 {
                fixed = fixed.min(d);
            }
            for j in 0..2 {
                if bad[m] & (1 << j) == 0 {
                    for b in 0..15 {
                        if (!m) & (goals[0] ^ goals[1]) & (1 << b) != 0 {
                            cost[j][b] = cost[j][b].min(d)
                        }
                    }
                }
            }
        }
        let adaptive = (0..15).map(|b| cost[0][b].max(cost[1][b])).min().unwrap();
        assert_eq!(
            (rows.len(), adaptive, fixed),
            if i == 14 {
                (400, 7, 9)
            } else if menu.len() == 8 {
                (245, 6, 8)
            } else {
                (273, 7, 8)
            }
        );
        println!(
            "Rust {} letters, cap {} grade profiles {}, adaptive {} fixed {}",
            menu.len(),
            i,
            rows.len(),
            adaptive,
            fixed
        );
    }
}
