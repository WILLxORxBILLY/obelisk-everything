//! Enumerate every possible one-product live sender up to affine output changes.
//! Sole input is the newly generated relation. No precomputed encodings.
use std::{env, fs};
fn bit(x: usize) -> usize {
    x.count_ones() as usize & 1
}
fn add(eq: &mut [usize; 24], mut y: usize) -> bool {
    while y > 1 {
        let n = y.ilog2() as usize;
        if eq[n] == 0 {
            eq[n] = y;
            return true;
        }
        y ^= eq[n];
    }
    y == 0
}
fn triple(x: usize, w: [usize; 3]) -> usize {
    bit(w[0] & x) + 2 * bit(w[1] & x) + 4 * bit(w[2] & x)
}
fn main() {
    let path = env::args().nth(1).unwrap();
    let b = fs::read(path).unwrap();
    assert_eq!(b.len(), 65536);
    let mut xs = vec![];
    let mut live = [false; 1024];
    for (i, block) in b.chunks_exact(64).enumerate() {
        if block
            .chunks_exact(8)
            .any(|z| u64::from_le_bytes(z.try_into().unwrap()) != (i as u64) << 48)
        {
            xs.push(i);
            live[i] = true;
        }
    }
    assert_eq!(xs.len(), 231);
    let mut adj = vec![[0u64; 16]; 1024];
    let mut sec = vec![vec![]; 1024];
    let mut safe = vec![];
    for a in 1..1024 {
        for &x in &xs {
            if live[x ^ a] {
                sec[a].push(x);
            }
        }
        if sec[a].is_empty() {
            safe.push(a)
        }
        for d in 1..1024 {
            if d != a && !sec[a].iter().any(|x| live[x ^ d]) {
                adj[a][d / 64] |= 1u64 << (d % 64)
            }
        }
    }
    for a in &safe {
        for d in &safe {
            assert!(!safe.contains(&(a ^ d)))
        }
    }
    eprintln!("Live {} Safe {} triangle-free", xs.len(), safe.len());
    let ok = |x: usize, y: usize| adj[x][y / 64] >> (y % 64) & 1 == 1;
    let (mut p, mut sub, mut solv, mut count) = (0, 0, 0, 0);
    let mut all: Vec<([usize; 10], [usize; 3])> = vec![];
    for a in 1..1024 {
        for b in a + 1..1024 {
            if a ^ b <= b || !ok(a, b) {
                continue;
            }
            p += 1;
            for h in 0..16 {
                let mut q = adj[a][h] & adj[b][h] & adj[a ^ b][h];
                while q != 0 {
                    let c = h * 64 + q.trailing_zeros() as usize;
                    q &= q - 1;
                    if c <= b || c >= (c ^ a) || c >= (c ^ b) || c >= (c ^ a ^ b) {
                        continue;
                    }
                    let w = [0, a, b, a ^ b, c, c ^ a, c ^ b, c ^ a ^ b];
                    if w[1..]
                        .iter()
                        .any(|&x| w[1..].iter().any(|&y| x != y && !ok(x, y)))
                    {
                        continue;
                    }
                    sub += 1;
                    let basis = [a, b, c];
                    for i in 0..8 {
                        'masks: for j in i + 1..8 {
                            if i != 0 && i ^ j <= j {
                                continue;
                            }
                            let mut eq = [0usize; 24];
                            for d in 1..8 {
                                let u = bit(d & i);
                                let v = bit(d & j);
                                if !add(&mut eq, (w[d] << 1) | u) || !add(&mut eq, (w[d] << 11) | v)
                                {
                                    continue 'masks;
                                }
                                for &x in &sec[w[d]] {
                                    if x < x ^ w[d]
                                        && !add(
                                            &mut eq,
                                            (v * x << 1)
                                                | (u * x << 11)
                                                | (d << 21)
                                                | (1 ^ (u & v)),
                                        )
                                    {
                                        continue 'masks;
                                    }
                                }
                            }
                            solv += 1;
                            let free = (1..24).filter(|&t| eq[t] == 0).count();
                            for mut choice in 0..1usize << free {
                                let mut t = 1usize;
                                for l in 1..24 {
                                    let v = if eq[l] == 0 {
                                        let r = choice & 1;
                                        choice >>= 1;
                                        r
                                    } else {
                                        bit(t & eq[l])
                                    };
                                    t |= v << l;
                                }
                                let mut forms = [0usize; 10];
                                let mut rows = [0usize; 24];
                                let mut k = 0;
                                let mut best = 11;
                                let mut raw: Vec<_> = (1usize..1024).collect();
                                raw.sort_by_key(|v| v.count_ones());
                                for x in raw {
                                    let l = triple(x, basis);
                                    if l == 0 {
                                        let old = rows;
                                        assert!(add(&mut rows, x << 1));
                                        if rows != old {
                                            forms[k] = x;
                                            k += 1
                                        }
                                    }
                                    if l == t >> 21 && x.count_ones() < best {
                                        best = x.count_ones();
                                        forms[7] = x;
                                    }
                                }
                                assert_eq!(k, 7);
                                forms[8] = t >> 1 & 1023;
                                forms[9] = t >> 11 & 1023;
                                let mut labels = [false; 256];
                                for &x in &xs {
                                    let mut val = (bit(x & forms[8]) & bit(x & forms[9])) << 7;
                                    for r in 0..8 {
                                        val ^= bit(x & forms[r]) << r;
                                    }
                                    assert!(!labels[val]);
                                    labels[val] = true;
                                }
                                all.push((forms, basis));
                                count += 1;
                            }
                        }
                    }
                }
            }
        }
    }
    eprintln!(
        "Compatible two-spaces {p} kernels {sub} consistent systems {solv} sender charts {count}"
    );
    let mut hist = std::collections::BTreeMap::new();
    let mut best = None;
    for (f, w) in all {
        // Inverse partially defined on 231 points. Fill holes with 25 independent unknowns.
        let mut a = [0u64; 256];
        let mut seen = [false; 256];
        for &x in &xs {
            let mut z = 0;
            for j in 0..8 {
                z |= bit(f[j] & x) << j;
            }
            z ^= (bit(f[8] & x) & bit(f[9] & x)) << 7;
            a[z] = x as u64;
            seen[z] = true;
        }
        let mut hole = 10;
        for i in 0..256 {
            if !seen[i] {
                a[i] = 1 << hole;
                hole += 1;
            }
        }
        assert_eq!(hole, 35);
        for j in 0..8 {
            for i in 0..256 {
                if i & (1 << j) != 0 {
                    a[i] ^= a[i ^ (1 << j)]
                }
            }
        }
        let mut lin = [0u64; 35];
        let mut degrees = Vec::new();
        for deg in (2..=8).rev() {
            for i in 0usize..256 {
                if i.count_ones() != deg {
                    continue;
                }
                let mut row = a[i];
                while row != 0 {
                    let p = row.ilog2() as usize;
                    if lin[p] == 0 {
                        lin[p] = row;
                        if p < 10 {
                            degrees.push(deg)
                        }
                        break;
                    }
                    row ^= lin[p];
                }
            }
        }
        assert_eq!(degrees.len(), 3);
        *hist.entry(degrees.clone()).or_insert(0usize) += 1;
        let weight = f.iter().map(|i| i.count_ones()).sum::<u32>();
        let entry = (degrees, weight, f, w);
        if best.as_ref().is_none_or(|b| &entry < b) {
            best = Some(entry)
        }
    }
    for (d, n) in &hist {
        eprintln!("inverse lifted degrees {d:?}: {n}");
    }
    let (d, weight, f, w) = best.unwrap();
    eprintln!("best lexicographic degrees {d:?} then input weight {weight}, kernel {w:?}");
    println!("{f:?}");
}
