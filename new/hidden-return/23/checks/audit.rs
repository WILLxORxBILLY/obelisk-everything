use std::collections::{BTreeMap, BTreeSet, VecDeque};
type S = (u8, u8, u8);
// The four independent vertices have comparison one off diagonal.
// Represent actual grades as coordinate subsets, not hot masks.
fn cmp(a: u8, b: u8) -> u8 {
    (((a.count_ones() * b.count_ones()) ^ (a & b).count_ones()) % 2) as u8
}
fn view((x, y, z): S) -> u8 {
    4 * x + 2 * cmp(x, y) + cmp(x, z)
}
fn go((x, y, z): S, a: u8) -> S {
    match a {
        16 => (x, y ^ x * cmp(x, y), z),
        17 => (x, y, z ^ x * cmp(x, z)),
        _ => (x ^ a * cmp(x, a), y, z),
    }
}
fn check(wide: bool) {
    let mut acts = vec![3, 6, 12, 9, 16, 17];
    if wide {
        acts.extend([5, 10]);
    }
    let root: S = (1, 10, 5);
    let mut q = VecDeque::from([root]);
    let mut dist = BTreeMap::from([(root, 0usize)]);
    while let Some(x) = q.pop_front() {
        for &a in &acts {
            let z = go(x, a);
            assert_eq!(go(z, a), x);
            if !dist.contains_key(&z) {
                dist.insert(z, dist[&x] + 1);
                q.push_back(z);
            }
        }
    }
    let mut shell = vec![0u128; 1 + *dist.values().max().unwrap()];
    let mut fibres = BTreeMap::<u8, Vec<S>>::new();
    for (&x, &d) in &dist {
        shell[d] += 1;
        fibres.entry(view(x)).or_default().push(x);
    }
    assert_eq!(dist.len(), 400);
    assert_eq!(fibres.len(), 16);
    // All 400 points are separated by a single Hamiltonian walk of the target from each start.
    let mut traces = BTreeSet::new();
    for &s in dist.keys() {
        let mut t = s;
        let mut v = vec![view(t)];
        for _ in 0..3 {
            let next = if t.0 == 8 { 1 } else { t.0 * 2 };
            t = go(t, t.0 ^ next);
            v.push(view(t));
        }
        assert!(traces.insert(v));
    }
    let mut queue: VecDeque<_> = fibres.into_values().collect();
    let mut seen = BTreeSet::new();
    let mut freq = BTreeMap::new();
    while let Some(v) = queue.pop_front() {
        if !seen.insert(v.clone()) {
            continue;
        }
        *freq.entry(view(v[0])).or_insert(0usize) += 1;
        for &a in &acts {
            let mut split = BTreeMap::<u8, Vec<S>>::new();
            for &x in &v {
                let y = go(x, a);
                split.entry(view(y)).or_default().push(y);
            }
            for mut u in split.into_values() {
                u.sort();
                queue.push_back(u);
            }
        }
    }
    assert_eq!(
        (seen.len(), *freq.values().max().unwrap()),
        if wide { (992, 85) } else { (932, 81) }
    );
    let mut totals = vec![400u128];
    for k in [1u128, 2, 8, 32, 100, 200, 399, 400] {
        totals.truncate(1);
        for t in 1..=32 {
            let mut z = 0;
            for (d, c) in shell.iter().enumerate() {
                z += c * if d >= t {
                    1
                } else {
                    totals[t - d - 1].div_ceil(k)
                };
            }
            totals.push(z)
        }
        println!("{} {} {} {} {}", wide, seen.len(), k, totals[6], totals[32]);
    }
}
fn main() {
    check(false);
    check(true);
}
