// A second implementation. This one reads commit pulses instead of matching
// incoming and outgoing addresses, and explicitly executes each group word.
use std::{
    collections::{BTreeMap, BTreeSet},
    fs,
};
fn mul(a: &[usize], b: &[usize]) -> Vec<usize> {
    a.iter().map(|&x| b[x]).collect()
}
fn inv(a: &[usize]) -> Vec<usize> {
    let n = a.len();
    let mut b = vec![n; n];
    for i in 0..n {
        assert_eq!(b[a[i]], n);
        b[a[i]] = i;
    }
    b
}
fn rank(rows: &[u8]) -> u32 {
    let mut s = BTreeSet::from([0]);
    for &r in rows {
        let add: Vec<_> = s.iter().map(|x| x ^ r).collect();
        s.extend(add);
    }
    s.len().ilog2()
}
fn gcd(mut x: usize, mut y: usize) -> usize {
    while y > 0 {
        (x, y) = (y, x % y)
    }
    x
}
fn main() {
    let raw = fs::read("raw.bin").unwrap();
    let y: Vec<_> = raw
        .chunks_exact(8)
        .map(|a| u64::from_le_bytes(a.try_into().unwrap()))
        .collect();
    let live: Vec<_> = (0..8192)
        .filter(|&i| y[i | 6] != (i as u64 >> 3) << 48)
        .collect();
    let n = live.len();
    assert_eq!(n, 1848);
    let r: Vec<_> = y
        .iter()
        .enumerate()
        .map(|(i, &z)| {
            let j = (z >> 48 & 1023) as usize;
            let p = (z >> 58) & 31;
            if z >> 47 & 1 == 0 {
                assert_eq!(j, i / 8);
                i
            } else {
                assert_eq!(p.count_ones(), 1);
                8 * j
                    + if z >> 63 == 1 {
                        p.trailing_zeros() as usize
                    } else {
                        5
                    }
            }
        })
        .collect();
    assert!((0..8192).all(|i| r[r[i]] == i));
    let input = fs::read_to_string("generated/contours.csv").unwrap();
    let mut seen = BTreeSet::new();
    let mut hist = BTreeMap::new();
    let mut paid = BTreeMap::new();
    for row in input.lines().skip(1) {
        let (rot, t) = row.split_once(',').unwrap();
        assert!(
            seen.insert(rot)
                && rot.starts_with('0')
                && rot.len() == 8
                && rot.bytes().collect::<BTreeSet<_>>() == (48..56).collect()
        );
        let [k, e, d, i, j, z, l, s, b]: [usize; 9] = t
            .split(',')
            .map(|x| x.parse().unwrap())
            .collect::<Vec<_>>()
            .try_into()
            .unwrap();
        let mut c = [0; 8];
        for (x, y) in rot.bytes().zip(rot.bytes().cycle().skip(1)) {
            c[(x - 48) as usize] = (y - 48) as usize;
        }
        let mut o = vec![];
        let mut id = vec![n; 8192];
        let mut x = live[0];
        let mut pins = [0u8; 14];
        let mut hits = [0; 8];
        for a in 0..n {
            assert_eq!(id[x], n);
            o.push(x);
            id[x] = a;
            for p in 0..14 {
                if (x | 8192) >> p & 1 == 1 {
                    pins[p] ^= 1 << (a % 8)
                }
            }
            if r[x] != x {
                hits[a % 8] += 1;
            }
            x = (r[x] & !7) + c[r[x] % 8];
        }
        assert_eq!(x, live[0]);
        assert!(live.iter().all(|&v| id[v] < n));
        assert!(hits.iter().all(|h| *h > 0 && *h < 231 && *h % 2 == 0));
        let a: Vec<_> = o.iter().map(|&x| id[r[x]]).collect();
        assert!((0..n).all(|t| a[t] % 8 == t % 8));
        let sig = (0..8).fold(0u8, |x, p| x | (((hits[p] / 2) % 2) as u8) << p);
        assert_eq!(sig as usize, s);
        let signs: Vec<_> = (0..8).map(|u| sig.rotate_left(u)).collect();
        assert_eq!(rank(&signs) as usize, b);
        let shift = |u| -> Vec<usize> { (0..n).map(|v| (v + u) % n).collect() };
        let w = mul(&mul(&a, &shift(k)), &mul(&a, &shift(n - k)));
        let mut p = shift(0);
        for _ in 0..e {
            p = mul(&p, &w);
        }
        assert_eq!((0..n).filter(|&a| p[a] != a).count(), l);
        let q = mul(&mul(&shift(n - d), &p), &shift(d));
        let v = mul(&mul(&inv(&p), &inv(&q)), &mul(&p, &q));
        let mut tri = vec![i, j, z];
        tri.sort_unstable();
        assert_eq!((0..n).filter(|&u| v[u] != u).collect::<Vec<_>>(), tri);
        assert_eq!(gcd(n, gcd(i.abs_diff(j), i.abs_diff(z))), 8);
        *hist.entry(b).or_insert(0) += 1;
        let cost = 1840 + rank(&pins) - 14;
        *paid.entry(cost).or_insert(0) += 1;
        if rot == "01234567" {
            println!(
                "Default hits {:?}, sign rank {}, extra features {}",
                hits, b, cost
            );
        }
    }
    assert_eq!(seen.len(), 5040);
    println!(
        "5040 verified three-cycle supports. Sign ranks {hist:?}. Extra linear features {paid:?}."
    );
}
