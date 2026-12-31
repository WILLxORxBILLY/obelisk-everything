//! A closed rack. Only the last displacement sum leaves its through paths.
//! The process calling the methods supplies service. A site isn't an input to fire().
struct Cell {
    v: u8,
    first: u8,
    middle: bool,
    last: u8,
    signal: u8,
}
struct Rack {
    b: Vec<u8>,
    sites: Vec<Cell>,
    t: u8,
    u: u8,
    inv: Vec<u8>,
}
fn lin(b: &[u8], x: u8) -> u8 {
    b.iter()
        .enumerate()
        .fold(0, |ans, (j, w)| ans ^ ((x >> j & 1) * w))
}
fn dot(x: u8, y: u8) -> u8 {
    ((x & y).count_ones() & 1) as u8
}
fn step(b: &[u8], a: u8, y: u8) -> u8 {
    y ^ dot(lin(b, a), y) * a
}
impl Rack {
    fn install(n: usize, rival: bool) -> Self {
        let b = match n {
            2 => vec![2, 1],
            6 => vec![36, 20, 11, 4, 2, 1],
            8 => vec![22, 41, 73, 134, 97, 146, 148, 104],
            _ => panic!(),
        };
        let u = (255u16 >> (8 - n)) as u8;
        let mut inv = vec![0; n];
        for j in 0..n {
            inv[j] = (0..=u).find(|&x| lin(&b, x) == 1 << j).unwrap();
        }
        let t = lin(&inv, u);
        let sites = (0..n)
            .map(|i| {
                let v = (1 << i) ^ if rival && i < 4 { 15 } else { 0 };
                assert_eq!(dot(lin(&b, v), t), 1);
                Cell {
                    v,
                    first: v,
                    middle: true,
                    last: v,
                    signal: 0,
                }
            })
            .collect();
        Self {
            b,
            sites,
            t,
            u,
            inv,
        }
    }
    fn fire(&mut self, x: u8, y: u8) -> u8 {
        let mut total = 0;
        for c in &mut self.sites {
            let m = if c.middle { x } else { 0 };
            assert_eq!(c.signal, 0);
            c.signal ^= y;
            for a in [c.first, m] {
                c.signal = step(&self.b, a, c.signal)
            }
            let before = c.signal;
            c.signal = step(&self.b, c.last, c.signal);
            total ^= before ^ c.signal;
            for a in [c.last, m, c.first] {
                c.signal = step(&self.b, a, c.signal)
            }
            c.signal ^= y;
            assert_eq!(c.signal, 0);
        }
        total
    }
    fn accept(&mut self, p: &[u8]) -> bool {
        let mut ok = true;
        for &y in p {
            ok &= self.fire(self.t, y) == dot(self.u, y) * self.u;
        }
        ok
    }
    fn query(&mut self, x: u8, y: u8) -> u8 {
        self.fire(x, y) ^ lin(&self.b, y) ^ (dot(lin(&self.b, x), y) * lin(&self.b, x))
    }
    fn controls(&mut self, p: &[u8]) {
        let n = self.sites.len();
        let mut tried = 0;
        for i in 0..n {
            for j in 0..=n {
                for k in 0..=n {
                    for enabled in [false, true] {
                        self.sites[i].first = self.sites.get(j).map_or(0, |c| c.v);
                        self.sites[i].last = self.sites.get(k).map_or(0, |c| c.v);
                        self.sites[i].middle = enabled;
                        assert_eq!(self.accept(p), i == j && j == k && enabled);
                        tried += 1;
                    }
                }
            }
            self.sites[i].first = self.sites[i].v;
            self.sites[i].last = self.sites[i].v;
            self.sites[i].middle = true;
        }
        assert!(self.accept(p));
        // A common permutation is sound.
        self.sites.rotate_left(1);
        assert!(self.accept(p));
        for x in 0..=self.u {
            assert_eq!(self.query(x, x), lin(&self.b, x));
            for y in 0..=self.u {
                let q = self.query(x, y);
                let expected = self.sites.iter().fold(0, |s, c| {
                    s ^ c.v * (dot(lin(&self.b, x), c.v) & dot(lin(&self.b, y), c.v))
                });
                assert_eq!(q, expected);
                let w = lin(&self.inv, q);
                assert_eq!(self.query(x, w), q);
            }
        }
        println!(
            "n={n}: {tried} single-path settings and {} ordered launches with reuse and undo",
            1 << (2 * n)
        )
    }
}
fn valid(r: &Rack, masks: &[u8]) -> bool {
    let mut s = [0u8; 8];
    let mut c = 0;
    for (j, &y) in masks.iter().enumerate() {
        c |= dot(r.u, y) << j;
        let w = lin(&r.b, y);
        for (i, v) in r.sites.iter().enumerate() {
            s[i] |= dot(v.v, w) << j
        }
    }
    if c == 0 {
        return false;
    }
    for (i, v) in r.sites.iter().enumerate() {
        if s[i] == 0 || s[i] == c {
            return false;
        }
        for (k, w) in r.sites[..i].iter().enumerate() {
            let hit = dot(lin(&r.b, v.v), w.v) != 0;
            if (!hit && s[i] == s[k]) || (hit && s[i] ^ s[k] == c) {
                return false;
            }
        }
    }
    true
}
fn main() {
    let mut two = Rack::install(2, false);
    two.sites[0].first = 2;
    two.sites[1].first = 1;
    for c in &mut two.sites {
        c.middle = false;
    }
    assert!(two.accept(&[0, 1, 2, 3]));
    println!("Plane: uncovered middle swap accepted on all four launches");
    for (n, p) in [(6, &[5, 16, 35][..]), (8, &[246, 131, 233, 185][..])] {
        let mut base = Rack::install(n, false);
        let mut alt = Rack::install(n, true);
        for r in [&mut base, &mut alt] {
            assert!(valid(r, p));
            for i in 0..p.len() {
                let mut z = p.to_vec();
                z.remove(i);
                assert!(!valid(r, &z));
            }
            r.controls(p);
        }
        let mut census = [0u64; 3];
        for i in 1u16..=base.u as u16 {
            for j in i + 1..=base.u as u16 {
                for k in j + 1..=base.u as u16 {
                    let q = [i as u8, j as u8, k as u8];
                    let a = valid(&base, &q);
                    let b = valid(&alt, &q);
                    census[0] += 1;
                    census[1] += u64::from(a);
                    census[2] += u64::from(a && b);
                }
            }
        }
        println!("n={n} three distinct nonzero inputs: total, E, both {census:?}");
        if n == 8 {
            assert_eq!(census[1], 0)
        } else {
            assert!(census[2] > 0)
        }
    }
}
