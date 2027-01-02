use std::collections::BTreeSet;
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
fn t(a: u16, x: u16) -> u16 {
    x ^ (a * b(a, x))
}
const ACT: [u16; 4] = [2, 4, 16, 128];
const POLY: [&[i32]; 7] = [
    &[1, 2, 3, -4, -8, -12],
    &[0, 2, 3, 6, 8, 9, 10, 12],
    &[0, 1, 4, 6, 9, -10],
    &[4, 5, 8, 9],
    &[0, 4, -8, -12],
    &[0, -5, -9, 12],
    &[0, -2, 8, -10],
];
fn sig(mask: i32) -> i64 {
    if mask < 0 {
        -1
    } else {
        1
    }
}
fn action(mask: i32, mut x: u16) -> u16 {
    for (j, &a) in ACT.iter().enumerate() {
        if mask.abs() >> j & 1 != 0 {
            x = t(a, x)
        }
    }
    x
}
fn collect(w: &mut Vec<u16>, queries: &mut [BTreeSet<u16>; 3]) {
    let mut tests = vec![0, 1];
    for k in 1..=w.len() {
        tests.push(w[..k].iter().rev().fold(1, |x, &i| t(i, x)));
    }
    if w.len() >= 4 {
        for &x in &tests {
            for &y in &tests {
                queries[w.len() - 4].insert(x ^ y);
            }
        }
    }
    if w.len() < 6 {
        for j in 0..8 {
            w.push(1 << j);
            collect(w, queries);
            w.pop();
        }
    }
}
// Field minors. Exact upper checks use independent left/right kernel lifts in Python.
fn rank(f: &BTreeSet<u16>, points: &[u16], p: &[i32]) -> usize {
    const PRIME: i64 = 65537;
    let mut cols = vec![Vec::<i64>::new(); 135];
    for &x in f {
        let mut a: Vec<i64> = points
            .iter()
            .map(|&y| {
                p.iter()
                    .map(|&m| sig(m) * (1 - 2 * i64::from(b(x, action(m, y)))))
                    .sum::<i64>()
                    .rem_euclid(PRIME)
            })
            .collect();
        for i in 0..135 {
            if a[i] == 0 {
                continue;
            }
            if cols[i].is_empty() {
                cols[i] = a;
                break;
            }
            let (u, v) = (cols[i][i], a[i]);
            for j in i..135 {
                a[j] = (a[j] * u - v * cols[i][j]).rem_euclid(PRIME)
            }
        }
    }
    cols.iter().filter(|c| !c.is_empty()).count()
}
fn sets(a: &mut [u8; 12], start: usize, counts: [u8; 4], hist: &mut [usize; 8], req: &[usize]) {
    if start == 12 {
        if counts.iter().any(|&n| n < 2) {
            return;
        }
        hist[0] += 1;
        for (i, p) in POLY.iter().enumerate() {
            let mut n = 0;
            for &u in a.iter() {
                for &v in a.iter() {
                    let k = i32::from(u ^ v);
                    let sum: i64 = p
                        .iter()
                        .map(|&j| {
                            sig(j)
                                * if (j.abs() & k).count_ones() % 2 == 0 {
                                    1
                                } else {
                                    -1
                                }
                        })
                        .sum();
                    if sum != 0 {
                        n += 1
                    }
                }
            }
            if n < req[i] {
                return;
            }
            hist[i + 1] += 1;
        }
        return;
    }
    let lo = if start == 0 { 0 } else { a[start - 1] };
    for m in lo..16 {
        let mut next = counts;
        for (j, z) in next.iter_mut().enumerate() {
            *z += m >> j & 1
        }
        if next.iter().any(|&n| n > 3) {
            continue;
        }
        a[start] = m;
        sets(a, start + 1, next, hist, req)
    }
}
fn main() {
    let points: Vec<_> = (1..=255).filter(|x| q(*x) == 0).collect();
    let mut queries = Default::default();
    collect(&mut Vec::new(), &mut queries);
    assert_eq!(
        queries.each_ref().map(|f| rank(f, &points, &[0])),
        [113, 131, 135]
    );
    for j in [1, 2, 4, 8] {
        assert_eq!(rank(&queries[1], &points, &[0, -j]), 34);
        assert_eq!(rank(&queries[1], &points, &[0, j]), 97)
    }
    let req = POLY.map(|p| rank(&queries[0], &points, p));
    assert_eq!(req, [60, 69, 75, 58, 24, 25, 24]);
    let mut h = [0; 8];
    sets(&mut [0; 12], 0, [0; 4], &mut h, &req);
    assert_eq!(h, [5505, 1723, 608, 160, 85, 25, 7, 0]);
    println!(
        "Rust independent words and prime minors {:?}, sorted eigenrows {:?}",
        req, h
    );
    // Check inversion using comparison values, without arrays supplied by Python.
    for &x in &points {
        for &y in &points {
            let v = points
                .iter()
                .map(|&j| {
                    let score = if x == j {
                        40
                    } else if b(x, j) == 1 {
                        -5
                    } else {
                        4
                    };
                    let inv = if y == j {
                        515
                    } else if b(y, j) == 1 {
                        -4
                    } else {
                        -1
                    };
                    score * score * inv
                })
                .sum::<i64>();
            assert_eq!(v, if x == y { 4320 * 189 } else { 0 });
        }
    }
    println!("Rust all 18225 inverse identities");
}
