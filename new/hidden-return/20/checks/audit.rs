// Independent replay. Act on four characters of the commuting difference algebra.
// Each reflection has angle code 1,3,5 or 7 modulo 8. All arithmetic is integral.
use std::collections::{BTreeMap as Map, BTreeSet as Set, VecDeque};
type State = (usize, [i32; 4]);
fn turn((v, mut old): State, s: usize, i: usize) -> State {
    let w = v ^ (1 << i);
    let (e, o) = if v.count_ones() % 2 == 0 {
        (v, w)
    } else {
        (w, v)
    };
    for (j, t) in old.iter_mut().enumerate() {
        let sig = |p: usize| ((s >> p) ^ (p & (j << 1)).count_ones() as usize) & 1;
        let a = match (sig(e), sig(o)) {
            (0, 0) => 1,
            (0, 1) => 7,
            (1, 0) => 3,
            _ => 5,
        };
        *t = (a - *t).rem_euclid(8);
    }
    (w, old)
}
fn opposite((v, r): State) -> State {
    (v, r.map(|x| (x + 4) % 8))
}
fn cubes() {
    let mut totals = Map::new();
    let start = (0, [0; 4]);
    for s in 0..256 {
        let mut seen = Map::from([(start, 0)]);
        let mut q = VecDeque::from([start]);
        while let Some(x) = q.pop_front() {
            for i in 0..3 {
                let y = turn(x, s, i);
                assert_eq!(turn(y, s, i), x);
                if !seen.contains_key(&y) {
                    seen.insert(y, seen[&x] + 1);
                    q.push_back(y);
                }
            }
        }
        let neg = seen.get(&opposite(start)).copied().unwrap_or(0);
        let price = seen.len() / 8;
        assert!(neg == 0 || neg >= 8);
        *totals.entry((price, neg)).or_insert(0) += 1;
        if s == 3 {
            let path = |w: [usize; 4]| w.into_iter().fold(start, |x, i| turn(x, s, i));
            assert_eq!(path([0, 1, 0, 2]), opposite(path([2, 0, 1, 0])));
        }
    }
    assert_eq!(
        totals,
        Map::from([((1, 0), 16), ((2, 0), 48), ((4, 0), 144), ((8, 8), 48)])
    );
    println!("All signed three-cubes (fiber, shortest negative loop): {totals:?}");
}
// Multiply on the right in the independent ordered basis, common denominator 2^k.
fn frozen() {
    let mut census = Map::new();
    for m in 0u32..16 {
        let mut anti = [2usize, 1, 8, 4];
        for i in 0..2 {
            for j in 0..2 {
                if (m >> (2 * i + j)) & 1 != 0 {
                    anti[i] |= 4 << j;
                    anti[2 + j] |= 1 << i
                }
            }
        }
        for phase in 0usize..16 {
            let mut a = [0i64; 16];
            a[0] = 1;
            let d = 2 + m.count_ones() % 2;
            let (mut h, mut l) = (0, 0);
            for k in 1..=12 {
                for g in [0, 2] {
                    let mut b = [0i64; 16];
                    for (x, &v) in a.iter().enumerate() {
                        for i in g..g + 2 {
                            let count = (anti[i] & x & !((2 << i) - 1)).count_ones() as usize;
                            b[x ^ (1 << i)] += if (count ^ (phase >> i)) & 1 == 0 {
                                v
                            } else {
                                -v
                            };
                        }
                    }
                    a = b;
                }
                if a[0].abs() == 1 << k {
                    assert!(a[1..].iter().all(|x| *x == 0));
                    if h == 0 {
                        h = k
                    }
                    if a[0] > 0 {
                        l = k;
                        break;
                    }
                }
            }
            *census.entry((2 * d, 2 * h, 2 * l)).or_insert(0) += 1;
        }
    }
    assert_eq!(
        census,
        Map::from([
            ((4, 4, 4), 16),
            ((4, 4, 8), 16),
            ((4, 8, 8), 32),
            ((4, 8, 16), 64),
            ((6, 12, 12), 64),
            ((6, 12, 24), 64)
        ])
    );
    println!("All 16 cross matrices × 16 parent signings: {census:?}");
}
fn lin(m: &[u16], x: u16) -> u16 {
    m.iter()
        .enumerate()
        .fold(0, |y, (i, v)| if x >> i & 1 == 1 { y ^ v } else { y })
}
fn histories() {
    let csv = std::fs::read_to_string("../19/source/packet.csv").unwrap();
    let xs: Vec<u16> = csv
        .lines()
        .map(|l| l.split(',').collect::<Vec<_>>())
        .filter(|v| v[0] == "286")
        .map(|v| v[8].parse().unwrap())
        .collect();
    assert_eq!(xs.len(), 512);
    let d = [32, 16, 8, 52, 10, 9];
    let j = [22, 41, 73, 134, 97, 146, 148, 104];
    let a = [96, 80, 136, 308, 522, 521, 68, 131, 304, 651];
    let r = [1, 2, 4, 8, 16, 32, 640, 256, 128, 320];
    let mut sizes = vec![];
    for mode in [1usize, 4, 8, 16, 32] {
        let mut states = Set::new();
        let mut origins = Set::new();
        for (i, &x) in xs.iter().enumerate() {
            let u = (x % 64, x % 64, x, 0usize);
            let mut v = VecDeque::from([u]);
            origins.insert((u, i));
            while let Some((z, y, p, t)) = v.pop_front() {
                states.insert((z, y, p, t));
                for c in 0..(if mode == 16 { 3 } else { 2 }) {
                    let w = if c == 2 {
                        (z, y, p, (t + 1) % 8)
                    } else {
                        let f = if c == 0 { lin(&r, z) } else { z };
                        let b = match mode {
                            16 => t,
                            32 => {
                                if c == 0 {
                                    t ^ 1 ^ ((t & 2) << 1)
                                } else {
                                    t ^ 2
                                }
                            }
                            _ => (t + 1) % mode,
                        };
                        (lin(&a, f), lin(&d, y), lin(&j, p), b)
                    };
                    if origins.insert((w, i)) {
                        v.push_back(w)
                    }
                }
            }
        }
        sizes.push((states.len(), origins.len()));
    }
    assert_eq!(
        sizes[..4],
        [(3977, 10421), (4000, 10480), (4296, 11264), (31816, 83368)]
    );
    assert_eq!(sizes[4].0, 15912);
    println!("Independent signal and phase traversal {sizes:?}");
}
fn main() {
    cubes();
    frozen();
    histories()
}
