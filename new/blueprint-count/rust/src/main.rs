//! Lines of ordered decimal quotas, "-q" starts disabled. Empty line = empty bank.
use num_bigint::{BigInt as Z, BigUint as N};
use std::collections::BTreeMap;
use std::io::{self, BufRead};
include!("../../native/generated/branch.rs");

type Key = Vec<(u8, usize, usize)>; // initial bit, quota, multiplicity
type Pair = [N; 2];
type Step = (Key, [usize; 2]);
fn key(v: &[(u8, usize)]) -> (Key, usize) {
    let mut counts = BTreeMap::<(u8, usize), usize>::new();
    let mut order = Vec::new();
    for &(p, q) in v {
        if q == 0 {
            continue;
        }
        *counts.entry((1 - p, q)).or_default() += 1;
        if q % 2 == 1 {
            order.push((1 - p, q))
        }
    }
    // Parity of stable sorting restricted to the odd subsequence by cycle removal.
    let mut perm: Vec<_> = (0..order.len()).collect();
    perm.sort_by_key(|&i| order[i]);
    let mut parity = 0;
    for i in 0..perm.len() {
        while perm[i] != i {
            let j = perm[i];
            perm.swap(i, j);
            parity ^= 1;
        }
    }
    (
        counts
            .into_iter()
            .map(|((p, q), m)| (1 - p, q, m))
            .collect(),
        parity,
    )
}
fn reduce(v: &Key, j: usize) -> Key {
    let mut u = v.clone();
    let (p, q, m) = v[j];
    if m == 1 {
        u.remove(j);
    } else {
        u[j].2 -= 1;
    }
    if q != 1 {
        if j > 0 && v[j - 1].0 == p && v[j - 1].1 == q - 1 {
            u[j - 1].2 += 1
        } else {
            u.insert(j, (p, q - 1, 1))
        }
    }
    u
}
// Last-hit deletion. Evaluate the two possible suffix parities with the compiled native branch.
fn edges(v: &Key) -> Vec<Step> {
    let k: usize = v.iter().map(|&(_, q, m)| q * m).sum();
    let mut odd = [0usize; 2];
    for &(p, q, m) in v {
        odd[p as usize] += (q % 2) * m;
    }
    if odd[1] != odd[0] + k % 2 || v[0].0 == 0 {
        return vec![];
    }
    let mut higher = 0;
    let mut result = vec![];
    for (j, &(p, q, m)) in v.iter().enumerate().rev() {
        let mut coeff = [0usize; 2];
        for off in 0..2 {
            let copies = if off == 0 { m - m / 2 } else { m / 2 };
            let [ok, flip] = branch(
                p,
                ((k - 1) & 1) as u8,
                ((q - 1) & 1) as u8,
                (higher ^ (off & (q & 1))) as u8,
                (copies != 0) as u8,
            );
            if ok != 0 {
                coeff[flip as usize] += copies
            }
        }
        if coeff != [0, 0] {
            result.push((reduce(v, j), coeff))
        }
        higher ^= (q & m) & 1;
    }
    result
}
fn combine(a: &mut Pair, b: &Pair, [x, y]: [usize; 2]) {
    for t in 0..2 {
        a[t] += &b[t] * x + &b[1 - t] * y;
    }
}
#[derive(Default)]
struct Solver {
    memo: BTreeMap<Key, Pair>,
    arcs: usize,
    terms: usize,
    count_bits: u128,
    bins: u128,
    depth: usize,
}
impl Solver {
    fn solve(&mut self, root: Key) -> Pair {
        self.memo
            .entry(vec![])
            .or_insert_with(|| [1u8.into(), 0u8.into()]);
        if !self.memo.contains_key(&root) {
            let mut pending = vec![(root.clone(), edges(&root), [N::default(), N::default()])];
            while !pending.is_empty() {
                self.depth = self.depth.max(pending.len());
                let (v, t, a) = pending.last_mut().unwrap();
                if let Some((u, w)) = t.last() {
                    if let Some(b) = self.memo.get(u) {
                        combine(a, b, *w);
                        self.arcs += 1;
                        self.terms += w.iter().filter(|&&k| k > 0).count();
                        t.pop();
                    } else {
                        let nxt = (u.clone(), edges(u), [N::default(), N::default()]);
                        pending.push(nxt);
                    }
                } else {
                    self.count_bits += (a[0].bits() + a[1].bits()) as u128;
                    self.bins += v.len() as u128;
                    let (k, _, z) = pending.pop().unwrap();
                    self.memo.insert(k, z);
                }
            }
        }
        self.memo[&root].clone()
    }
    fn count(&mut self, v: &[(u8, usize)]) -> Pair {
        let (k, s) = key(v);
        let mut pair = self.solve(k);
        pair.swap(0, s);
        pair
    }
}
// Independent three-letter cancellation from Blueprint 26.
fn imbalance(v: &[(u8, usize)]) -> Z {
    let (mut s, mut a) = (0usize, 0usize);
    let mut odd = vec![];
    let mut f = N::from(1u8);
    for &(p, c) in v {
        if c % 2 == 1 {
            odd.push(p);
        }
        if odd.len() > 2 {
            return Z::from(0);
        }
        let k = c / 2;
        for j in 1..=k.min(s) {
            f *= s + k - j + 1;
            f /= j;
        }
        s += k;
        a += k * p as usize;
    }
    match odd.as_slice() {
        [] if s == 0 => 1.into(),
        [] => {
            let z = f * a;
            assert_eq!(&z % s, N::default());
            (z / s).into()
        }
        [p] => Z::from(f) * (*p as i32),
        [p, r] => Z::from(f) * (*p as i32 - *r as i32),
        _ => unreachable!(),
    }
}
fn parse(s: &str) -> Vec<(u8, usize)> {
    let mut length = 0usize;
    s.split_whitespace()
        .map(|x| {
            let p = (!x.starts_with('-')) as u8;
            let t = x.strip_prefix(['+', '-']).unwrap_or(x);
            assert!(!t.is_empty() && t.bytes().all(|b| b.is_ascii_digit()));
            let q = t.parse::<usize>().expect("quota exceeds this platform");
            length = length.checked_add(q).expect("length exceeds this platform");
            (p, q)
        })
        .collect()
}
fn main() {
    for line in io::stdin().lock().lines() {
        let v = parse(&line.unwrap());
        let mut s = Solver::default();
        let [e, o] = s.count(&v);
        let t = &e + &o;
        let diff = imbalance(&v);
        assert_eq!(Z::from(e.clone()) - Z::from(o.clone()), diff);
        println!(
            r#"{{"even":"{e}","odd":"{o}","total":"{t}","delta":"{diff}","states":{},"arcs":{},"terms":{},"bits":{},"bins":{},"stack":{}}}"#,
            s.memo.len(),
            s.arcs,
            s.terms,
            s.count_bits + 1,
            s.bins,
            s.depth
        );
    }
}
#[cfg(test)]
mod tests {
    use super::*;
    fn literal(v: &mut [(u8, usize)]) -> [u64; 2] {
        if v.iter().all(|x| x.1 == 0) {
            return [1, 0];
        }
        let mut a = [0; 2];
        for j in 0..v.len() {
            if v[j].1 == 0 || v[j].0 == 0 {
                continue;
            }
            v[j].1 -= 1;
            for (i, x) in v.iter_mut().enumerate() {
                if i != j {
                    x.0 ^= 1
                }
            }
            let b = literal(v);
            let t = v[..j].iter().map(|x| x.1).sum::<usize>() % 2;
            a[0] += b[t];
            a[1] += b[t ^ 1];
            for (i, x) in v.iter_mut().enumerate() {
                if i != j {
                    x.0 ^= 1
                }
            }
            v[j].1 += 1;
        }
        a
    }
    #[test]
    fn all_branch_answers() {
        for j in 0u8..32 {
            let [p, k, c, h, a] = [0, 1, 2, 3, 4].map(|i| (j >> i) & 1);
            let legal = a & (p ^ k ^ c);
            assert_eq!(branch(p, k, c, h, a), [legal, legal & h]);
        }
    }
    #[test]
    fn individual_orders() {
        let mut s = Solver::default();
        for n in 0..=5 {
            for mut a in 0..6usize.pow(n) {
                let mut v = (0..n)
                    .map(|_| {
                        let x = a % 6;
                        a /= 6;
                        ((x % 2) as u8, x / 2)
                    })
                    .collect::<Vec<_>>();
                let r = literal(&mut v);
                assert_eq!(s.count(&v), r.map(N::from));
                assert_eq!(imbalance(&v), Z::from(r[0]) - Z::from(r[1]));
            }
        }
    }
    #[test]
    fn marker_fixture() {
        let mut s = Solver::default();
        assert_eq!(s.count(&parse("2 -2 2 -2")), [28u8.into(), 16u8.into()]);
        assert_eq!(s.count(&parse("3 -3 2 -2")), [102u8.into(), 78u8.into()]);
        assert_eq!(s.count(&parse("-3 3 2 -2")), [78u8.into(), 102u8.into()]);
    }
}
