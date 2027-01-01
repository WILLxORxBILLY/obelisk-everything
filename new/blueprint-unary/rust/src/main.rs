//! Independent finite verification. Counts labelled alternating placements
//! and compares the residual against tiny, direct triple partitions.
use num_bigint::BigUint as N;
use std::collections::HashMap;
use std::env;

type Slot = (u16, bool); // remaining requests, next slot is a (true) or b (false)
type Row = Vec<Slot>;
const MAX_STATES: usize = 800_000;
const MAX_HALF: usize = 150;

fn parse(args: &[String]) -> Row {
    let mut row = Vec::new();
    for a in args {
        let z = a.parse::<i32>().expect("expected signed quota");
        assert!((-300..=300).contains(&z), "maximum quota magnitude 300");
        if z != 0 {
            row.push((z.unsigned_abs() as u16, z > 0))
        }
    }
    row.sort_unstable();
    assert!(row.len() <= 30 && weight(&row) <= 300, "small replay limit");
    row
}
fn weight(row: &[Slot]) -> usize {
    row.iter().map(|x| x.0 as usize).sum()
}
fn demand(row: &[Slot]) -> (usize, usize) {
    let a: usize = row
        .iter()
        .map(|&(q, t)| ((q + t as u16) / 2) as usize)
        .sum();
    (a, weight(row) - a)
}
fn fact(k: usize) -> N {
    (1..=k).fold(N::from(1u8), |x, i| x * i)
}
fn copies(row: &[Slot]) -> impl Iterator<Item = (usize, usize)> + '_ {
    let mut i = 0;
    std::iter::from_fn(move || {
        if i == row.len() {
            return None;
        }
        let start = i;
        i += 1;
        while i < row.len() && row[start] == row[i] {
            i += 1
        }
        Some((start, i - start))
    })
}

// Literal payment guard. The chosen label keeps its bit and every other
// live label changes its bit. Duplicate states are grouped with multiplicity.
fn direct(row: &Row, memo: &mut HashMap<Row, N>) -> N {
    if row.is_empty() {
        return N::from(1u8);
    }
    if let Some(z) = memo.get(row) {
        return z.clone();
    }
    assert!(memo.len() < MAX_STATES, "direct replay limit");
    let mut z = N::default();
    for (i, k) in copies(row) {
        if !row[i].1 {
            continue;
        }
        let mut next = row.clone();
        let (q, t) = next.remove(i);
        for a in &mut next {
            a.1 = !a.1
        }
        if q > 1 {
            next.push((q - 1, t))
        }
        next.sort_unstable();
        z += direct(&next, memo) * k;
    }
    memo.insert(row.clone(), z.clone());
    z
}

struct Net {
    edges: [Vec<Vec<(usize, u32)>>; 2],
    final_id: usize,
}
impl Net {
    fn new(row: &Row) -> Self {
        let mut ids = HashMap::from([(row.clone(), 0usize)]);
        let mut queue = vec![row.clone()];
        let mut edges = [vec![], vec![]];
        let mut i = 0;
        while i < queue.len() {
            let parent = std::mem::take(&mut queue[i]);
            for e in &mut edges {
                e.push(vec![])
            }
            for (j, k) in copies(&parent) {
                let mut next = parent.clone();
                let (q, t) = next.remove(j);
                if q > 1 {
                    next.push((q - 1, !t));
                    next.sort_unstable()
                }
                let id = *ids.entry(next.clone()).or_insert_with(|| {
                    let id = queue.len();
                    assert!(id < MAX_STATES, "placement replay limit");
                    queue.push(next);
                    id
                });
                // BFS order strictly lowers remaining total. Reverse updates
                // stop a site from being consumed twice at this slot.
                assert!(id > i);
                edges[usize::from(!t)][i].push((id, k as u32));
            }
            i += 1;
        }
        let final_id = ids[&vec![]];
        Net { edges, final_id }
    }
    fn sample(&self, m: usize, modulus: Option<u32>) -> Vec<N> {
        assert!(m <= MAX_HALF, "half-length replay limit");
        let size = self.edges[0].len();
        let mut layers: Vec<N> = vec![N::default(); size];
        layers[0] = N::from(1u8);
        let mut out = vec![layers[self.final_id].clone()];
        for _ in 0..m {
            for g in &self.edges {
                for i in (0..size).rev() {
                    let (head, tail) = layers.split_at_mut(i + 1);
                    let v = &mut head[i];
                    if *v == N::default() {
                        continue;
                    }
                    if let Some(p) = modulus {
                        *v %= p
                    }
                    for &(j, k) in &g[i] {
                        if k == 1 {
                            tail[j - i - 1] += &*v
                        } else {
                            tail[j - i - 1] += &*v * k
                        }
                    }
                }
            }
            let mut z = layers[self.final_id].clone();
            if let Some(p) = modulus {
                z %= p
            }
            out.push(z)
        }
        out
    }
}
fn delta(mut v: Vec<N>) -> N {
    for d in (1..v.len()).rev() {
        for i in 0..d {
            v[i] = &v[i + 1] - &v[i]
        }
    }
    v.remove(0)
}
fn prime(p: usize) -> bool {
    p > 1 && (2..p).take_while(|t| t * t <= p).all(|t| p % t != 0)
}
fn residue(c: &[N], p: usize, r: usize) -> usize {
    let mut z = 0;
    let mut binom = 1;
    for j in 0..=r {
        let x = usize::try_from(&c[j * p] % p).unwrap();
        let f = if (r - j) % 2 == 1 { p - 1 } else { 1 };
        z = (z + binom * x * f) % p;
        binom = binom * (r - j) / (j + 1)
    }
    z
}
// Small control. Start with the least unused actor so no order of
// triples is counted twice. Equal quotas still belong to distinct actors.
fn reference(row: &[Slot], p: usize) -> (usize, usize) {
    if row.is_empty() {
        return (1, 1);
    }
    let mut n = 0;
    let mut v = 0;
    for j in 1..row.len() {
        for k in j + 1..row.len() {
            let tri = [row[0], row[j], row[k]];
            if weight(&tri) != p + 2 {
                continue;
            }
            let mut next = row.to_vec();
            next.remove(k);
            next.remove(j);
            next.remove(0);
            let (h, u) = reference(&next, p);
            n += h;
            // 8 times the three-actor finite-difference weight. For all odd
            // and all positive, each ordered path contributes +1.
            let mut t = 0;
            for (a, &(_, x)) in tri.iter().enumerate() {
                for (b, &(q, y)) in tri.iter().enumerate() {
                    if a != b {
                        t += if (x == y) == (q % 2 == 1) { 1 } else { p - 1 }
                    }
                }
            }
            v = (v + u * t) % p;
        }
    }
    (n, v)
}
fn inv(k: usize, p: usize) -> usize {
    (1..p).find(|&x| x * k % p == 1).unwrap()
}
fn check(p: usize, row: &Row, exact: bool) -> usize {
    let r = row.len() / 3;
    assert!(
        r > 0
            && r <= 3
            && 3 * r == row.len()
            && p <= MAX_HALF
            && prime(p)
            && p > 2 * r + 1
            && p * r <= MAX_HALF
            && weight(row) == r * (p + 2)
    );
    // Direct finite check of the required spacing: no nonempty
    // wrong-size block can pay a multiple of p with loss <=2r.
    for mask in 1usize..1 << row.len() {
        let sum = row
            .iter()
            .enumerate()
            .filter(|(i, _)| mask >> i & 1 == 1)
            .map(|(_, a)| a.0 as usize)
            .sum::<usize>();
        let k = mask.count_ones() as usize;
        if sum % p <= 2 * r {
            assert_eq!(k, 3 * (sum / p), "bad spacing")
        }
    }
    let net = Net::new(row);
    let c = net.sample(p * r, if exact { None } else { Some(p as u32) });
    let z = residue(&c, p, r);
    let (n, u) = reference(row, p);
    let y = (1..=r).fold(u, |x, j| (x * inv(8, p) * j) % p);
    assert_eq!(z, y);
    if row.iter().all(|&(q, t)| t && q % 2 == 1) {
        assert_eq!(z, (1..=r).fold(n, |x, j| x * 3 * j * inv(4, p) % p));
    }
    println!(
        "p={p} bank={row:?} states={} partitions={n} Lucas residues={:?} Delta mod p={z}",
        net.edges[0].len(),
        (0..=r).map(|i| &c[i * p] % p).collect::<Vec<_>>()
    );
    if exact {
        let d = delta(c);
        assert_eq!(&d % p, N::from(z));
        println!("  exact Delta={d}");
    }
    z
}
fn padded(row: &Row, m: usize, coeff: &N) -> N {
    let (a, b) = demand(row);
    assert!(m >= a && m >= b && m <= MAX_HALF);
    let mut ext = row.clone();
    ext.extend(std::iter::repeat_n((1, true), m - a));
    ext.extend(std::iter::repeat_n((1, false), m - b));
    ext.sort_unstable();
    let z = direct(&ext, &mut HashMap::new());
    assert_eq!(z, coeff * fact(m - a) * fact(m - b));
    z
}
fn panel() {
    let row = vec![(3, true); 3];
    let c = Net::new(&row).sample(10, None);
    for m in 6..=10 {
        println!(
            "bank=[3,3,3] pairs={m} C={} direct={}",
            c[m],
            padded(&row, m, &c[m])
        )
    }
    for (p, raw, exact) in [
        (7, "3 3 3", true),
        (13, "3 3 9", true),
        (7, "-3 3 3", true),
        (13, "4 5 6", true),
        (13, "3 5 7", true),
        (19, "5 5 7 7 9 9", true),
        (19, "5 5 5 9 9 9", true),
        (19, "7 7 7 7 7 7 7 7 7", true),
        (31, "9 11 11 11 11 11 11 11 13", false),
    ] {
        check(
            p,
            &parse(&raw.split(' ').map(str::to_owned).collect::<Vec<_>>()),
            exact,
        );
    }
}
fn main() {
    let args = env::args().skip(1).collect::<Vec<_>>();
    match args.first().map(String::as_str) {
        None | Some("panel") => panel(),
        Some("direct") => println!("{}", direct(&parse(&args[1..]), &mut HashMap::new())),
        Some("exact") | Some("mod") => {
            check(
                args[1].parse().unwrap(),
                &parse(&args[2..]),
                args[0] == "exact",
            );
        }
        Some("pad") => {
            let m = args[1].parse().unwrap();
            let row = parse(&args[2..]);
            let c = Net::new(&row).sample(m, None);
            println!("C={} direct={}", c[m], padded(&row, m, &c[m]));
        }
        _ => panic!("panel | direct q... | (exact|mod|pad) p_or_m q..."),
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn direct_historical() {
        let mut row = vec![(2, true), (2, false), (2, true), (2, false)];
        row.sort_unstable();
        assert_eq!(direct(&row, &mut HashMap::new()), N::from(44u8));
        assert_eq!(Net::new(&row).sample(4, None)[4], N::from(44u8));
    }

    #[test]
    fn pad_check() {
        for x in -3i32..=3 {
            for y in -3i32..=3 {
                let row = parse(&[x.to_string(), y.to_string()]);
                let c = Net::new(&row).sample(6, None);
                let (a, b) = demand(&row);
                for m in a.max(b)..=6 {
                    padded(&row, m, &c[m]);
                }
            }
        }
    }

    #[test]
    fn varied_prime_and_sign() {
        for p in [7, 11, 13, 17, 19] {
            for a in 3..p {
                for b in a..=p - a {
                    let c = p + 2 - a - b;
                    if c < b {
                        continue;
                    }
                    for flags in 0..8 {
                        let mut row = vec![
                            (a as u16, flags & 1 == 1),
                            (b as u16, flags & 2 == 2),
                            (c as u16, flags & 4 == 4),
                        ];
                        row.sort_unstable();
                        check(p, &row, true);
                    }
                }
            }
        }
    }

    #[test]
    fn multiple_blocks() {
        for (row, expected) in [
            (
                vec![
                    (5, true),
                    (5, true),
                    (7, true),
                    (7, true),
                    (9, true),
                    (9, true),
                ],
                14,
            ),
            (
                vec![
                    (5, true),
                    (5, true),
                    (5, true),
                    (9, true),
                    (9, true),
                    (9, true),
                ],
                0,
            ),
            (vec![(7, true); 9], 1),
        ] {
            assert_eq!(check(19, &row, true), expected)
        }
    }

    #[test]
    #[should_panic(expected = "bad spacing")]
    fn reject_small_singleton() {
        check(7, &vec![(1, true), (3, true), (5, true)], true);
    }
}
