//! Standalone verifier and operational alias scanner. Standard library only.
use std::collections::{HashSet, VecDeque};
#[derive(Copy, Clone, Debug, PartialEq, Eq, Hash)]
struct V(u8, bool);
fn eta(x: u8, y: u8) -> bool {
    let mut z = 0;
    for (i, r) in [22u8, 41, 73, 134, 97, 146, 148, 104].iter().enumerate() {
        if (x >> i) & 1 != 0 {
            z ^= (1 << i) | (r & ((1 << i) - 1));
        }
    }
    (z & y).count_ones() % 2 == 1
}
fn b(x: u8, y: u8) -> bool {
    eta(x, y) ^ eta(y, x)
}
fn t(a: V, x: V, back: bool) -> V {
    assert!(eta(a.0, a.0));
    if b(a.0, x.0) {
        V(a.0 ^ x.0, a.1 ^ x.1 ^ eta(a.0, x.0) ^ back)
    } else {
        x
    }
}
const C: [(usize, usize); 6] = [(0, 1), (1, 0), (0, 2), (2, 0), (1, 2), (2, 1)];
type Pair = ([V; 2], [V; 3]);
fn step(s: Pair, c: usize, signed: bool) -> Option<Pair> {
    let (mut a, mut q) = s;
    let (i, j) = C[c];
    let (i0, j0) = (i.min(1), j.min(1));
    if a[i0] != q[i] || a[j0] != q[j] {
        return None;
    }
    let mut x = t(a[i0], a[j0], false);
    assert_eq!(x, t(q[i], q[j], false));
    if !signed {
        x.1 = false
    }
    a[j0] = x;
    q[j] = x;
    Some((a, q))
}
fn shortest(x: u8, signed: bool) {
    let v = V(x, false);
    let a = V(3, false);
    let s = ([a, v], [a, v, v]);
    let mut q = VecDeque::from([(s, 0, 6, 6, 0)]);
    let mut seen = HashSet::new();
    while let Some((z, m, f, l, d)) = q.pop_front() {
        if z == s && m == 63 && f != l {
            assert_eq!(d, if signed { 14 } else { 12 });
            return;
        }
        if !seen.insert((z, m, f, l)) {
            continue;
        }
        for i in 0..6 {
            if l != i {
                if let Some(y) = step(z, i, signed) {
                    q.push_back((y, m | 1 << i, if f == 6 { i } else { f }, i, d + 1))
                }
            }
        }
    }
    panic!()
}
// Independent replay on every signed hot launch. Relative frame names are free to rotate.
fn service(start: Pair, word: &[usize], by: &mut [u32; 19], signs: &mut [u32; 4]) {
    for k in 0..18 {
        let mut shared = start.0;
        let mut seen = HashSet::new();
        let mut split = Some(start);
        for j in 0..18 {
            let c = word[(k + j) % 18];
            assert_ne!(c, word[(k + j + 1) % 18]);
            assert!(seen.insert((shared[1].0, c)));
            if let Some(q) = split {
                split = step(q, c, true);
                if split.is_none() {
                    by[j + 1] += 1
                }
            }
            let (i, l) = C[c];
            shared[l.min(1)] = t(shared[i.min(1)], shared[l.min(1)], false);
        }
        assert!(split.is_none());
        for i in 0..2 {
            assert_eq!(shared[i].0, start.0[i].0)
        }
        signs[(shared[0].1 ^ start.0[0].1) as usize + 2 * (shared[1].1 ^ start.0[1].1) as usize] +=
            1;
        for j in (0..18).rev() {
            let (i, l) = C[word[(k + j) % 18]];
            shared[l.min(1)] = t(shared[i.min(1)], shared[l.min(1)], true);
        }
        assert_eq!(shared, start.0);
    }
}
fn all_hot() {
    let word: Vec<usize> = include_str!("../generated/service.txt")
        .split_whitespace()
        .map(|x| {
            ["AL", "LA", "AR", "RA", "LR", "RL"]
                .iter()
                .position(|&y| x == y)
                .unwrap()
        })
        .collect();
    assert_eq!(word.len(), 18);
    let mut by = [0u32; 19];
    let mut signs = [0u32; 4];
    let mut total = 0;
    for x in 0..=255u8 {
        if !eta(x, x) {
            continue;
        }
        for a in 0..=255u8 {
            if !eta(a, a) || !b(a, x) {
                continue;
            }
            for z in 0..4 {
                let u = V(a, z & 1 != 0);
                let v = V(x, z & 2 != 0);
                let start = ([u, v], [u, v, v]);
                service(start, &word, &mut by, &mut signs);
                // Two distinct full direction cycles. The second returns to each name in every six.
                for w in [
                    [0, 1, 0, 1, 0, 1, 2, 3, 2, 3, 2, 3, 4, 5],
                    [0, 1, 0, 1, 0, 3, 4, 2, 3, 2, 3, 2, 1, 5],
                ] {
                    let mut s = start;
                    let mut hits = 0;
                    for c in w {
                        let (i, j) = C[c];
                        hits += b(s.1[i].0, s.1[j].0) as usize;
                        s = step(s, c, true).unwrap();
                    }
                    assert_eq!(hits, 12);
                    assert_eq!(s, start);
                }
                let mut s = start;
                for (i, c) in [0, 1, 0, 1, 0].into_iter().enumerate() {
                    s = step(s, c, true).unwrap();
                    assert_eq!(s.0[1] == v, i == 4);
                    for r in [2, 3, 4, 5] {
                        assert_eq!(step(s, r, true).is_some(), i == 4)
                    }
                }
                assert_eq!(s.0[0], t(v, u, true));
                let g = [0, 1, 0, 1, 0, 5, 2, 3, 2, 3, 2, 4]
                    .into_iter()
                    .fold(start, |q, c| step(q, c, true).unwrap());
                assert_eq!(g.1, [V(a, !u.1), v, v]);
                total += 1
            }
        }
    }
    assert_eq!(total, 26880);
    assert_eq!(signs, [483840, 0, 0, 0]);
    assert_eq!(&by[2..6], &[161280, 161280, 161280, 0]);
    println!("18 rotations x {total} launches, exposure by operation {:?}, signed deltas {:?}, exact undo",by,signs);
    println!("Signed hot launches {}, both complete cycles, first four interruptions and short sign failure verified",total);
}
fn parts(n: usize, p: &mut Vec<usize>, f: &mut impl FnMut(&[usize])) {
    if p.len() == n {
        f(p);
        return;
    }
    for i in 0..=p.iter().max().map(|x| x + 1).unwrap_or(0) {
        p.push(i);
        parts(n, p, f);
        p.pop();
    }
}
// The physical routing here is the only code that needs the placement.
// The reader gets a vector of returned comparison bits. Its label at i is public.
fn visit(roles: &mut [V], f: &mut [V], p: &[usize], undo: bool) {
    for j in 0..p.len() {
        let i = if undo { p.len() - j - 1 } else { j };
        let r = &mut roles[p[i]];
        if undo {
            *r = t(f[i], *r, true);
            f[i] = t(*r, f[i], true)
        } else {
            f[i] = t(*r, f[i], false);
            *r = t(f[i], *r, false)
        }
    }
}
fn scan(k: &[u8; 8], p: &[usize], neg: bool) -> Vec<usize> {
    let n = p.len();
    let mut prev = vec![0; n];
    let mut place = 1;
    let probe: Vec<u8> = (0..3)
        .map(|j| (0..8).filter(|i| i >> j & 1 == 1).fold(0, |s, i| s ^ k[i]))
        .collect();
    while place < n {
        let mut roles = vec![V(k[0], neg); n];
        let mut f: Vec<_> = (1..=n).map(|i| V(k[(i % n / place) % 8], false)).collect();
        let before = (roles.clone(), f.clone());
        visit(&mut roles, &mut f, p, false);
        for i in 0..n {
            for (j, &q) in probe.iter().enumerate() {
                let mask = t(before.1[i], V(q, false), false).0;
                if b(mask, f[i].0) {
                    prev[i] += place * (1 << j)
                }
            }
        }
        visit(&mut roles, &mut f, p, true);
        assert_eq!(before, (roles, f));
        place *= 8;
    }
    prev
}
fn verify(k: [u8; 8]) {
    for &x in &k {
        assert!(eta(x, x));
        for &y in &k {
            assert_eq!(b(x, y), x != y)
        }
    }
    let mut masks = HashSet::new();
    let mut total = 0;
    for n in 1..=9 {
        let mut seen = HashSet::new();
        parts(n, &mut vec![], &mut |p| {
            let v = scan(&k, p, false);
            assert_eq!(v, scan(&k, p, true));
            assert!(seen.insert(v.clone()));
            let mut bits = 0;
            for i in (0..n).rev() {
                assert_eq!(
                    v[i],
                    (0..i).rev().find(|j| p[*j] == p[i]).map_or(0, |u| u + 1)
                );
                bits = (bits << (usize::BITS - i.leading_zeros())) + v[i]
            }
            if n == 6 {
                assert!(masks.insert(bits));
            }
            total += 1
        });
    }
    let mut missing: HashSet<usize> = (0..2048).collect();
    for &i in &masks {
        for &j in &masks {
            missing.remove(&(i ^ j));
        }
    }
    assert!(missing.contains(&47) && missing.len() == 167);
    for &i in &missing {
        for &j in &missing {
            assert!(!missing.contains(&(i ^ j)));
        }
    }
    for n in [65, 513, 4097, 32769] {
        let p: Vec<_> = (0..n).map(|i| i * 79 % 37).collect();
        let r = scan(&k, &p, true);
        for i in 0..n {
            assert_eq!(r[i], if i < 37 { 0 } else { i + 1 - 37 })
        }
    }
    println!("Root {}. {} partitions n=1..9, both signs, signed restoration, 167 missing differences. Multi-pass through n=32769",k[0],total);
}
fn main() {
    all_hot();
    for k in [
        [1, 2, 5, 34, 69, 176, 216, 94],
        [14, 11, 32, 128, 10, 29, 124, 232],
    ] {
        shortest(k[0], false);
        shortest(k[0], true);
        verify(k)
    }
}
