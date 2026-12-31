// Independent comparison registers, no interpreter imports. Least-significant bit first.
use std::fs;
type V = u16;
fn dot(x: V, y: V) -> V {
    ((x & y).count_ones() & 1) as V
}
fn mul(f: &[V], x: V, y: V) -> V {
    f.iter().fold(0, |m, &v| m ^ (dot(x, v) * dot(y, v) * v))
}
fn apply(cols: &[V], x: V) -> V {
    cols.iter()
        .enumerate()
        .fold(0, |a, (i, &v)| a ^ (((x >> i) & 1) * v))
}
struct Rack {
    b: Vec<V>,
    d: Vec<V>,
    f: Vec<V>,
    n: usize,
    turns: usize,
    pulses: Vec<V>,
}
impl Rack {
    fn new(f: Vec<V>) -> Self {
        let n = f.len();
        let b = match n {
            6 => vec![36, 20, 11, 4, 2, 1],
            8 => vec![22, 41, 73, 134, 97, 146, 148, 104],
            _ => panic!(),
        };
        let d: Vec<_> = (0..n)
            .map(|i| (1..1 << n).find(|&v| apply(&b, v) == 1 << i).unwrap())
            .collect();
        for (i, &v) in f.iter().enumerate() {
            assert_eq!(apply(&d, apply(&b, v)), v);
            for (j, &w) in f.iter().enumerate() {
                assert_eq!(dot(v, w), V::from(i == j));
            }
        }
        let pulses = if n == 6 {
            vec![apply(&d, 63)]
        } else {
            vec![3, 252]
        };
        Rack {
            f,
            b,
            d,
            n,
            pulses,
            turns: 0,
        }
    }
    fn turn(&mut self, a: V, r: &mut V) {
        self.turns += 1;
        *r ^= dot(apply(&self.b, a), *r) * a;
    }
    fn service(&mut self, xx: V, yy: V, zz: V) -> V {
        let n = self.n;
        let x = apply(&self.d, xx);
        let y = apply(&self.d, yy);
        let z = apply(&self.d, zz);
        let mut signal = vec![y; n];
        let mut total = 0;
        for i in 0..n {
            let mut site = self.f[i];
            for j in 0..self.pulses.len() {
                self.turn(self.pulses[j], &mut site)
            }
            assert_eq!(dot(apply(&self.b, self.f[i]), site), 1);
            for j in (0..self.pulses.len()).rev() {
                self.turn(self.pulses[j], &mut site)
            }
            assert_eq!(site, self.f[i]);
            let p = &mut signal[i];
            self.turn(site, p);
            self.turn(x, p);
            total ^= *p;
            self.turn(site, p);
            total ^= *p;
        }
        for i in (0..n).rev() {
            for a in [self.f[i], x, self.f[i]] {
                self.turn(a, &mut signal[i]);
            }
            assert_eq!(signal[i], y)
        }
        let reply = total ^ yy ^ dot(apply(&self.b, x), y) * xx;
        assert_eq!(reply, mul(&self.f, xx, yy));
        dot(apply(&self.b, z), reply)
    }
}
fn native() {
    let src = fs::read_to_string("evidence/requests.jsonl").unwrap();
    let paired = fs::read_to_string("evidence/paired.json").unwrap();
    let mut extra = Vec::new();
    for block in paired.split("\"requests\":[").skip(1) {
        for item in block.split("],\"answer\"").next().unwrap().split("],[") {
            extra.push(item);
        }
    }
    assert_eq!(extra.len(), 30);
    let mut lines = src.lines().chain(extra);
    let mut count = 0;
    let mut flips = 0;
    let mut turns = 0;
    for (n, u, k) in [
        (6, 0, 6),
        (6, 1, 6),
        (8, 0, 17),
        (8, 1, 17),
        (6, 0, 21),
        (6, 1, 21),
        (8, 0, 65),
        (8, 1, 65),
        (6, 1, 1080),
        (6, 2, 433),
        (6, 0, 4),
        (6, 1, 4),
        (8, 0, 11),
        (8, 1, 11),
    ] {
        let mut f: Vec<V> = (0..n).map(|i| 1 << i).collect();
        if u == 1 {
            f[..4].copy_from_slice(&[14, 13, 11, 7]);
        }
        if u == 2 {
            f = vec![7, 38, 16, 37, 8, 35];
        }
        let mut rack = Rack::new(f);
        for _ in 0..k {
            let row = lines.next().unwrap().trim_end_matches(']');
            let v: Vec<V> = row.split(',').skip(1).map(|s| s.parse().unwrap()).collect();
            assert_eq!(v.len(), 5);
            assert_eq!(rack.service(v[0], v[1], v[2]), v[3]);
            flips += v[3] ^ v[4];
            count += 1;
        }
        turns += rack.turns;
    }
    assert!(lines.next().is_none());
    assert_eq!((count, flips), (1761, 36));
    println!("Scalar records {count}, injected flips {flips}, service turns {turns}");
}

fn splits(f: &[V]) -> usize {
    let n = f.len();
    let u: V = (1 << n) - 1;
    for x in 1..u {
        let a = x.trailing_zeros() as usize;
        let b = (x ^ u).trailing_zeros() as usize;
        let mut h = [0u16; 8];
        let mut r = [0u16; 8];
        let mut edges = 0;
        for i in 0..n {
            if i == a || i == b {
                continue;
            }
            h[i] = 1 << i;
            h[if x & (1 << i) != 0 { a } else { b }] |= 1 << i;
            for j in 0..i {
                if j == a || j == b {
                    continue;
                }
                edges += 1;
                let c = (mul(f, x, 1 << i) >> j) & 1;
                r[i] |= c << j;
                r[j] |= c << i;
            }
        }
        assert_eq!(edges, (n - 2) * (n - 3) / 2);
        for i in 0..n {
            let mut v = x & (1 << i);
            let t = apply(&r, h[i]);
            for j in 0..n {
                v ^= dot(t, h[j]) << j;
            }
            assert_eq!(v, mul(f, x, 1 << i));
            assert_eq!(mul(f, x, v), v);
        }
    }
    (u - 1) as usize
}
fn enumerate(n: usize, f: &mut Vec<V>, candidates: &[V]) -> (usize, usize) {
    if n == f.len() {
        return (1, splits(f));
    }
    let mut m = 0;
    let mut q = 0;
    for (i, &x) in candidates.iter().enumerate() {
        if candidates.len() - i + f.len() < n {
            break;
        }
        let c: Vec<_> = candidates[i + 1..]
            .iter()
            .copied()
            .filter(|&v| dot(v, x) == 0)
            .collect();
        f.push(x);
        let (a, b) = enumerate(n, f, &c);
        m += a;
        q += b;
        f.pop();
    }
    (m, q)
}
fn main() {
    native();
    for n in 4..=8 {
        let c: Vec<V> = (1..1 << n).filter(|&x| dot(x, x) == 1).collect();
        let (m, q) = enumerate(n, &mut vec![], &c);
        assert_eq!(m, [2, 6, 32, 288, 4608][n - 4]);
        println!("rank {n}, {m} unordered frames, {q} complete selectors");
    }
}
