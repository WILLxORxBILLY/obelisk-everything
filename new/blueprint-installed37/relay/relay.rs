//! Exhaust unweighted installed name graphs, actual signed turns and receipts.
//! Graph enumeration and the avoidance oracle are independent.
use std::collections::HashSet;
const N: usize = 6;
type G = [usize; N];
fn put(g: &mut G, i: usize, j: usize, undir: bool) {
    g[i] |= 1 << j;
    if undir {
        g[j] |= 1 << i;
    }
}
fn generate(p: &mut [usize], i: usize, undir: bool, want: &mut HashSet<G>) {
    let m = p.len() - 1;
    if i <= m {
        for j in i..=m {
            p.swap(i, j);
            generate(p, i + 1, undir, want);
            p.swap(i, j)
        }
        return;
    }
    let mut path = [0; N];
    for w in p.windows(2) {
        put(&mut path, w[0], w[1], undir)
    }
    if undir {
        want.insert(path);
        for i in 0..m - 1 {
            let mut q = path;
            put(&mut q, p[m], p[i], true);
            want.insert(q);
        }
        return;
    }
    for exits in 0..(1 << m) {
        let mut q = path;
        for j in 0..m {
            if exits >> j & 1 != 0 {
                put(&mut q, p[m], p[j], false)
            }
        }
        want.insert(q);
    }
    for k in 2..=m {
        let i = m - k;
        let mut q = path;
        q[p[i]] = 0;
        put(&mut q, p[m], p[i + 1], false);
        for choice in 0usize..(1 << k) {
            if choice.count_ones() < 2 {
                continue;
            }
            let mut r = q;
            for j in 0..k {
                if choice >> j & 1 != 0 {
                    put(&mut r, p[i], p[i + j + 1], false)
                }
            }
            want.insert(r);
        }
    }
}
// For each forbidden name, detect infinite avoidance by a repeated relay state.
// Dead ends count only in the real graph, never in a deleted subgraph.
fn avoids(g: &G, noback: bool, p: usize, i: usize, x: usize, seen: u64) -> bool {
    let mark = 1u64 << (p * N + i);
    if seen & mark != 0 {
        return true;
    }
    let mut poss = g[i];
    if noback {
        poss &= !(1 << p)
    }
    if poss == 0 {
        return true;
    }
    poss &= !(1 << x);
    while poss > 0 {
        let j = poss.trailing_zeros() as usize;
        poss &= poss - 1;
        if avoids(g, noback, if noback { i } else { N }, j, x, seen | mark) {
            return true;
        }
    }
    false
}
fn graphs(m: usize, undir: bool) {
    let mut perm = (0..=m).collect::<Vec<_>>();
    let mut want = HashSet::new();
    generate(&mut perm, 1, undir, &mut want);
    let fact = (1..=m).product::<usize>();
    let count = if undir {
        fact + (m - 1) * fact / 2
    } else {
        (fact << m)
            + (2..=m)
                .map(|k| fact / k * ((1 << k) - 1 - k))
                .sum::<usize>()
    };
    assert_eq!(want.len(), count);
    let mut edges = vec![];
    for i in 0..=m {
        for j in 0..=m {
            if i != j && (!undir || i < j) {
                edges.push((i, j))
            }
        }
    }
    let mut actual = 0;
    for mask in 0usize..1 << edges.len() {
        let mut g = [0; N];
        let mut code = mask;
        while code != 0 {
            let (i, j) = edges[code.trailing_zeros() as usize];
            code &= code - 1;
            put(&mut g, i, j, undir)
        }
        let ok = (1..=m).all(|x| !avoids(&g, undir, N, 0, x, 0));
        if ok {
            assert!(want.remove(&g));
            actual += 1
        }
        if undir {
            assert!((1..=m).any(|x| avoids(&g, false, N, 0, x, 0)))
        }
    }
    assert!(want.is_empty());
    println!(
        "m={m} {}: {actual}/{} pass",
        if undir {
            "symmetric no-back"
        } else {
            "directed"
        },
        1 << edges.len()
    );
}
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
struct V(u8, bool);
fn dot(a: u8, v: u8) -> bool {
    let mut e = 0;
    for (i, r) in [22, 41, 73, 134, 97, 146, 148, 104].iter().enumerate() {
        if a >> i & 1 != 0 {
            e ^= (r & ((1 << i) - 1)) | (1 << i);
        }
    }
    (v & e).count_ones() % 2 == 1
}
fn turn(s: &mut [V], i: usize, j: usize, inv: bool) -> bool {
    let (a, v) = (s[i], s[j]);
    let hit = dot(a.0, v.0) ^ dot(v.0, a.0);
    if hit {
        s[j] = V(a.0 ^ v.0, a.1 ^ v.1 ^ dot(a.0, v.0) ^ inv)
    }
    hit
}
fn parts(m: usize, p: &mut Vec<usize>, k: usize, f: &mut impl FnMut(&[usize], usize)) {
    if p.len() > m {
        f(p, k);
        return;
    }
    for j in 1..=k + 1 {
        p.push(j);
        parts(m, p, k.max(j), f);
        p.pop();
    }
}
fn signed(m: usize, x: u8) {
    let mut seen = HashSet::new();
    let mut cnt = 0;
    parts(m, &mut vec![0], 0, &mut |p, k| {
        cnt += 1;
        for z in 0..4 {
            let mut q = vec![V(x, z & 1 != 0); k + 1];
            q[0] = V(3, z & 2 != 0);
            let init = q.clone();
            let mut hits = 0usize;
            let mut first = 0;
            let mut count = 0;
            let mut saved = vec![false; m + 1];
            for j in 1..=m {
                let h = turn(&mut q, p[j - 1], p[j], false);
                if j == 1 {
                    assert!(h);
                    continue;
                }
                saved[j] = h;
                if h {
                    hits |= 1 << (j - 2);
                    if first == 0 {
                        first = j
                    }
                    count = (count + 1) % m
                }
            }
            seen.insert(hits);
            assert_eq!(count == 0, k == 1);
            assert_eq!(first, p.iter().position(|&i| i > 1).unwrap_or(0));
            for j in (1..=m).rev() {
                let bit = turn(&mut q, p[j - 1], p[j], true);
                if j > 1 {
                    assert_eq!(bit, saved[j]);
                    count = (count + m - bit as usize) % m;
                }
            }
            assert_eq!(count, 0);
            assert_eq!(q, init);
        }
    });
    assert_eq!(seen.len(), 1 << (m - 1));
    println!(
        "root={x} m={m}: {cnt} partitions x 4 signs, {} hit words, exact undo",
        seen.len()
    );
}
fn main() {
    for n in 2..=4 {
        graphs(n, false)
    }
    for n in 2..=5 {
        graphs(n, true)
    }
    for x in [1, 14] {
        for m in 2..=9 {
            signed(m, x)
        }
    }
}
