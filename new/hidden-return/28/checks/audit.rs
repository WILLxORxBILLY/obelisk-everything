use std::collections::{BTreeSet, VecDeque};
fn b(x: u16, y: u16) -> u16 {
    let mut z = 0;
    for (i, j) in [
        (1, 2),
        (1, 4),
        (1, 16),
        (2, 8),
        (2, 32),
        (4, 8),
        (4, 64),
        (8, 128),
        (16, 32),
        (16, 64),
        (32, 128),
        (64, 128),
    ] {
        z ^= ((x & i != 0) && (y & j != 0)) as u16;
        z ^= ((y & i != 0) && (x & j != 0)) as u16;
    }
    z
}
fn q(x: u16) -> u16 {
    if x == 0 {
        return 0;
    }
    let low = x & x.wrapping_neg();
    1 ^ q(x ^ low) ^ b(low, x)
}
fn main() {
    let actors: Vec<u16> = (1..256).filter(|&x| q(x) == 1).collect();
    let mut all = BTreeSet::new();
    for &a in &actors {
        for &b0 in &actors {
            all.insert(a ^ b0);
        }
    }
    assert_eq!(all.len(), 256);
    for x in all {
        let y: i32 = actors.iter().map(|&a| 1 - 2 * i32::from(b(a, x))).sum();
        assert_eq!(
            y,
            if x == 0 {
                120
            } else if q(x) == 1 {
                8
            } else {
                -8
            }
        );
        for f in [2, 8] {
            let mut s = [0i32; 2];
            for &p in &actors {
                for &t in &actors {
                    let v = 1 - 2 * i32::from(b(p, x) ^ b(t, x));
                    if p ^ t == 1 {
                        s[0] += v;
                    }
                    if p ^ t == f {
                        s[1] += v;
                    }
                }
            }
            assert_eq!(s, [1, f].map(|i| 56 * (1 - 2 * i32::from(b(x, i)))));
        }
    }
    let mut seen = BTreeSet::new();
    let mut todo = VecDeque::from([[6, 33, 36]]);
    while let Some(u) = todo.pop_front() {
        if !seen.insert(u) {
            continue;
        }
        assert!(u.iter().all(|&x| x > 0 && q(x) == 0));
        for i in 0..3 {
            assert_eq!(b(u[i], u[(i + 1) % 3]), 1);
        }
        for &a in &actors[..8] {
            let mut w = u.map(|x| x ^ (a * b(x, a)));
            w.sort();
            todo.push_back(w);
        }
    }
    // The first eight odd masks need not be the eight installed generators.
    let mut eight = BTreeSet::new();
    let mut todo = VecDeque::from([[6, 33, 36]]);
    while let Some(u) = todo.pop_front() {
        if !eight.insert(u) {
            continue;
        }
        for i in 0..8 {
            let a = 1 << i;
            let mut w = u.map(|x| x ^ (a * b(x, a)));
            w.sort();
            todo.push_back(w);
        }
    }
    assert!(seen.is_subset(&eight) && seen.len() < eight.len());
    assert_eq!(eight.len(), 40320);
    println!(
        "Rust: 256 Fourier checks, {} triangles under wrong menu, {} under installed turns",
        seen.len(),
        eight.len()
    );
}
