//! Independent finite audit. No numeric square roots, no controller calls.
use std::collections::{HashMap, HashSet, VecDeque};
type Poly = [i32; 16];
fn anti(a: usize, b: usize, m: usize) -> bool {
    if a / 2 == b / 2 {
        return a != b;
    }
    let (i, j) = (a.min(b), a.max(b));
    (m >> (i * 2 + j - 2)) & 1 != 0
}
fn unit() -> Poly {
    let mut p = [0; 16];
    p[0] = 1;
    p
}
fn neg(mut p: Poly) -> Poly {
    for x in &mut p {
        *x = -*x;
    }
    p
}
fn ad(p: Poly) -> Poly {
    if *p.iter().find(|x| **x != 0).unwrap() < 0 {
        neg(p)
    } else {
        p
    }
}
fn append(p: Poly, site: usize, h: u8, t: u8, m: usize) -> Poly {
    let mut q = [0; 16];
    for j in 0..2 {
        let b = site * 2 + j;
        for (a, &v) in p.iter().enumerate() {
            if v == 0 {
                continue;
            }
            let mut e = h ^ ((j as u8) * t);
            for i in (b + 1)..4 {
                if a >> i & 1 != 0 && anti(i, b, m) {
                    e ^= 1;
                }
            }
            q[a ^ (1 << b)] += if e == 1 { -v } else { v };
        }
    }
    // Each product is a unit. Integer numerators up to a positive factor
    // specify that unit fully. Remove every common factor of two.
    assert!(q.iter().any(|x| *x != 0));
    while q.iter().all(|x| x % 2 == 0) {
        for v in &mut q {
            *v /= 2;
        }
    }
    q
}
fn run(w: &[usize], h: u8, t: u8, m: usize) -> Poly {
    w.iter().fold(unit(), |p, &a| {
        append(p, a / 2, (h >> a) & 1, (t >> a) & 1, m)
    })
}
fn matrices() {
    let mut hist = [0; 3];
    for m in 0..16 {
        for s in 0..16 {
            let h = (s & 1) | (s & 4);
            let t = (s ^ (s >> 1)) & 5;
            let a = run(&[0, 2], h, t, m);
            let b = run(&[2, 0], h, t, m);
            assert_eq!(a == b, m == 0);
            assert_eq!(a == neg(b), m == 15);
            hist[if a == b {
                0
            } else if a == neg(b) {
                2
            } else {
                1
            }] += 1;
        }
    }
    println!("Four-term products over masks and coefficients [same,mixed,opposite] {hist:?}");
}
fn machine(m: usize) {
    let mut q = VecDeque::new();
    let mut reps: HashMap<u8, Vec<usize>> = HashMap::new();
    let mut tables = HashSet::new();
    let mut actions = HashSet::new();
    let mut fixed = HashSet::new();
    let mut edges = 0;
    q.push_back((0u8, vec![]));
    while let Some((s, w)) = q.pop_front() {
        if reps.contains_key(&s) {
            continue;
        }
        let mut table = vec![];
        let mut acts = vec![];
        for t in 0..16 {
            for h in 0..16 {
                let p = run(&w, h, t, m);
                let x = s & 15;
                let canonical = (0..4).filter(|a| x >> a & 1 != 0).collect::<Vec<_>>();
                let phase =
                    (s >> 6) ^ ((s >> 4) & (t ^ (t >> 1)) & 1) ^ ((s >> 5) & (t >> 2 ^ t >> 3) & 1);
                let r = run(&canonical, h, t, m);
                assert_eq!(p, if phase != 0 { neg(r) } else { r });
                if h == 0 {
                    acts.push(ad(p));
                }
                if h == 0 && t == 0 {
                    fixed.insert(p);
                }
                table.push(p);
            }
        }
        assert!(tables.insert(table));
        actions.insert(acts);
        for a in 0..4 {
            let mut t = s ^ (1 << a);
            if a == 0 && s & 2 != 0 {
                t ^= 16;
            }
            if a == 2 && s & 8 != 0 {
                t ^= 32;
            }
            if a < 2 && m == 15 && (s & 12).count_ones() % 2 != 0 {
                t ^= 64;
            }
            let mut u = w.clone();
            u.push(a);
            for eta in 0..16 {
                let r = run(&u, 0, eta, m);
                assert_eq!(append(r, a / 2, 0, eta >> a & 1, m), run(&w, 0, eta, m));
                if let Some(v) = reps.get(&t) {
                    assert_eq!(r, run(v, 0, eta, m));
                }
            }
            q.push_back((t, u));
            edges += 1;
        }
        reps.insert(s, w);
    }
    assert_eq!(tables.len(), if m == 0 { 64 } else { 128 });
    assert_eq!(actions.len(), 16);
    assert_eq!(fixed.len(), if m == 0 { 4 } else { 8 });
    println!("mask {m}, 256 valuations, literal functions {}, Ad functions {}, stable literals {}, edges {edges}",tables.len(),actions.len(),fixed.len());
}
fn b(cols: &[u16], a: u16, d: u16) -> bool {
    let mut r = 0;
    for (j, c) in cols.iter().enumerate() {
        if a >> j & 1 != 0 {
            r ^= c;
        }
    }
    (r & d).count_ones() % 2 != 0
}
fn audit(cols: &[u16], p: u16, d: u16) {
    let n = cols.len();
    let a = 32;
    let q = p ^ a;
    let x = 7;
    let y = x ^ a;
    let z = y ^ d;
    let r = x ^ p;
    let s = r ^ d;
    let cmp = |x, y| b(cols, x, y);
    let turn = |u, v| if cmp(u, v) { u ^ v } else { v };
    for (l, h) in [(p, q), (q, p)] {
        let k = turn(turn(l, x), turn(y, h));
        assert_eq!(k, r);
        assert_eq!(turn(d, k), s);
    }
    let mut closure = HashSet::from([x, y, z, p, q]);
    loop {
        let old = closure.clone();
        for &u in &old {
            for &v in &old {
                if cmp(u, v) {
                    closure.insert(u ^ v);
                }
            }
        }
        if old == closure {
            break;
        }
    }
    assert_eq!(closure.len(), 10);
    for (actor, one, two, other) in [(a, p, q, d), (d, r, s, a)] {
        let ts: HashSet<_> = closure
            .iter()
            .copied()
            .filter(|&v| cmp(v, actor) && !cmp(v, other) && closure.contains(&(v ^ actor)))
            .collect();
        assert_eq!(ts, HashSet::from([one, two]));
    }
    let mut hist = [0; 2];
    for u in 0..1 << n {
        if !cmp(a, u) || cmp(d, u) {
            continue;
        }
        for v in 0..1 << n {
            if !cmp(d, v) || cmp(a, v) {
                continue;
            }
            hist[cmp(u, v) as usize] += 1;
            let f = [u, u ^ a, v, v ^ d];
            for i in 0..4 {
                for j in 0..4 {
                    assert_eq!(
                        cmp(f[i], f[j]),
                        if i / 2 == j / 2 { i != j } else { cmp(u, v) }
                    );
                }
            }
        }
    }
    assert_eq!(hist, [1 << (2 * n - 5); 2]);
    println!("rank {n}, pair ({p},{q}) -> ({r},{s}), positive closure 10, ordered solutions outside restriction by cross bit {hist:?}");
    for u in [false, true] {
        let mut f: Vec<_> = (0..n).map(|i| 1u16 << i).collect();
        if u {
            f[..4].copy_from_slice(&[14, 13, 11, 7]);
        }
        let mut count = [0; 5];
        for i in 0..n {
            for j in i + 1..n {
                if cmp(f[i], f[j]) {
                    for k in i + 1..n {
                        for l in k + 1..n {
                            if k != j && l != j && cmp(f[k], f[l]) {
                                let m = [(i, k), (i, l), (j, k), (j, l)]
                                    .iter()
                                    .filter(|&&(h, t)| cmp(f[h], f[t]))
                                    .count();
                                count[m] += 1;
                            }
                        }
                    }
                }
            }
        }
        assert_eq!(
            count,
            match (n, u) {
                (6, false) => [1, 4, 0, 0, 0],
                (6, true) => [1, 2, 6, 6, 0],
                (8, false) => [6, 24, 12, 0, 0],
                _ => [2, 0, 64, 32, 12],
            }
        );
        println!("rank {n}, U={u}, disjoint positive pairings by cross weight {count:?}");
    }
}
fn main() {
    matrices();
    machine(0);
    machine(15);
    audit(&[36, 20, 11, 4, 2, 1], 1, 16);
    audit(&[22, 41, 73, 134, 97, 146, 148, 104], 3, 64);
}
