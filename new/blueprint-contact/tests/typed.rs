//! Scalar reference in numerical order. Enumerate coordinate masks only.
//! The circuit sees independent law and chart pins in each packed lane.
use contact12::{typed::build, Net};

const COUNT: [u64; 6] = [1, 20, 4800, 2_304_000, 1_382_400_000, 928_972_800_000];
const S: u64 = 930_357_508_820;
const END: u64 = 26_050_010_246_996;
const MAX: u64 = (1 << 45) - 1;

struct Batch {
    g: Net,
    len: u32,
    input: Vec<u64>,
    expected: Vec<u64>,
    checks: usize,
    op: &'static str,
}
impl Batch {
    fn new(op: &'static str) -> Self {
        let g = build(op);
        let (p, x) = g.stats();
        eprintln!(
            "{op}: {} pins {} taps {} products {} XORs {} peak",
            g.pins().len(),
            g.taps().len(),
            p,
            x,
            g.peak()
        );
        Self {
            input: vec![0; g.pins().len()],
            expected: vec![0; g.taps().len()],
            len: 0,
            checks: 0,
            g,
            op,
        }
    }
    fn flush(&mut self) {
        if self.len == 0 {
            return;
        }
        let actual = self.g.eval(&self.input);
        let mask = u64::MAX >> (64 - self.len);
        for (i, (got, want)) in actual.iter().zip(&self.expected).enumerate() {
            let err = (got ^ want) & mask;
            if err != 0 {
                let j = err.trailing_zeros();
                let x = self
                    .input
                    .iter()
                    .enumerate()
                    .fold(0u128, |a, (b, &x)| a | (((x >> j & 1) as u128) << b));
                panic!(
                    "{} check {} tap {} input {x}: got {}, expected {}",
                    self.op,
                    self.checks - self.len as usize + j as usize,
                    i,
                    (got >> j) & 1,
                    (want >> j) & 1
                );
            }
        }
        self.len = 0;
        self.input.fill(0);
        self.expected.fill(0);
    }
    fn push(&mut self, cfg: u64, x: u128, y: u128) {
        let input = (x << 21) | cfg as u128;
        assert!(input >> self.input.len() == 0 && y >> self.expected.len() == 0);
        for (i, p) in self.input.iter_mut().enumerate() {
            *p |= (((input >> i) & 1) as u64) << self.len;
        }
        for (i, p) in self.expected.iter_mut().enumerate() {
            *p |= (((y >> i) & 1) as u64) << self.len;
        }
        self.len += 1;
        self.checks += 1;
        if self.len == 64 {
            self.flush();
        }
    }
    fn done(mut self) {
        self.flush();
        eprintln!("{} exact checks {}", self.op, self.checks);
    }
}
fn pick(mut mask: u64, k: u64) -> usize {
    for _ in 0..k {
        mask &= mask - 1;
    }
    assert!(mask != 0);
    mask.trailing_zeros() as usize
}
fn rank(mask: u64, z: usize) -> u64 {
    assert!(mask >> z & 1 == 1);
    (mask & ((1 << z) - 1)).count_ones() as u64
}
struct Law {
    b: u64,
    zero_chart: u64,
    hit: [u64; 64],
}
impl Law {
    fn new(b: u64) -> Option<Self> {
        let mut h = [0u64; 6];
        let mut at = 0;
        let mut q = 0u64;
        for i in 0..6 {
            for j in i + 1..6 {
                if b >> at & 1 != 0 {
                    h[i] ^= 1 << j;
                    h[j] ^= 1 << i;
                    for x in 0..64 {
                        q ^= ((x >> i) & (x >> j) & 1) << x;
                    }
                }
                at += 1;
            }
        }
        let mut hit = [0u64; 64];
        for (i, r) in hit.iter_mut().enumerate().skip(1) {
            let lin = (0..6).filter(|j| i >> j & 1 != 0).fold(0, |v, j| v ^ h[j]);
            if lin == 0 {
                return None;
            }
            *r = linear(lin);
        }
        Some(Self {
            b,
            zero_chart: q,
            hit,
        })
    }
}
fn linear(k: u64) -> u64 {
    (0..64).fold(0u64, |m, i| m | (((i & k).count_ones() as u64 & 1) << i))
}
#[derive(Clone, Copy)]
struct View {
    z: usize,
    n: usize,
    d: u64,
}
struct Domain<'a> {
    cfg: u64,
    fresh: u64,
    mark: u64,
    l: &'a Law,
}
impl Domain<'_> {
    fn packet(&self, x: View) -> u64 {
        if x.n == 0 {
            return 1 + rank(self.fresh, x.z);
        }
        36 + rank(self.mark, x.z) * S + COUNT[1..x.n].iter().sum::<u64>() + x.d
    }
    fn read(&self, p: u64) -> Option<View> {
        if p == 0 || p >= END {
            return None;
        }
        if p <= 35 {
            return Some(View {
                z: pick(self.fresh, p - 1),
                n: 0,
                d: 0,
            });
        }
        let z = pick(self.mark, (p - 36) / S);
        let mut d = (p - 36) % S;
        for (n, &c) in COUNT.iter().enumerate().skip(1) {
            if d < c {
                return Some(View { z, n, d });
            }
            d -= c;
        }
        unreachable!()
    }
    fn pair(&self, a: u64, b: u64) -> u64 {
        let (Some(x), Some(y)) = (self.read(a), self.read(b)) else {
            return 0;
        };
        let i = x.n;
        let j = y.n;
        if self.l.hit[x.z] >> y.z & 1 == 0 || (i == 0) != (j == 0) || i + j > 5 {
            return 0;
        }
        let n = (i + j).max(1);
        let z = x.z ^ y.z;
        let k = rank(
            self.l.hit[z] & if n == 1 { self.fresh } else { self.mark },
            x.z,
        );
        let d = (1..i).map(|r| 12 * COUNT[r] * COUNT[n - r]).sum::<u64>()
            + (k * COUNT[i] + x.d) * COUNT[j]
            + y.d;
        self.packet(View { z, n, d })
    }
    fn children(&self, p: u64) -> (u64, u64) {
        let Some(View { z, n, mut d }) = self.read(p) else {
            return (0, 0);
        };
        if n == 0 {
            return (0, 0);
        }
        for (i, &ci) in COUNT.iter().enumerate().take(n).skip(usize::from(n > 1)) {
            let j = if n == 1 { 0 } else { n - i };
            let step = ci * COUNT[j];
            let m = self.l.hit[z] & if n == 1 { self.fresh } else { self.mark };
            let width = m.count_ones() as u64 * step;
            if d >= width {
                d -= width;
                continue;
            }
            let x = pick(m, d / step);
            let a = self.packet(View {
                z: x,
                n: i,
                d: (d % step) / COUNT[j],
            });
            let b = self.packet(View {
                z: x ^ z,
                n: j,
                d: d % COUNT[j],
            });
            return (a, b);
        }
        unreachable!()
    }
}
struct Judge {
    load: Batch,
    open: Batch,
    join: Batch,
    split: Batch,
}
impl Judge {
    fn new() -> Self {
        Self {
            load: Batch::new("Load"),
            open: Batch::new("Open"),
            join: Batch::new("Join"),
            split: Batch::new("Split"),
        }
    }
    fn inspect(&mut self, t: &Domain, p: u64) {
        let (a, b) = t.children(p);
        let z = match t.read(p) {
            None => 0,
            Some(v) => ((v.n as u128) << 7) | ((v.z as u128) << 1) | 1,
        };
        self.open.push(t.cfg, p as u128, z);
        self.split.push(
            t.cfg,
            p as u128,
            ((b as u128) << 46) | ((a as u128) << 1) | u128::from(a != 0),
        );
        if a != 0 {
            assert_eq!(self.join(t, a, b), p);
        }
    }
    fn join(&mut self, t: &Domain, a: u64, b: u64) -> u64 {
        let c = t.pair(a, b);
        self.join.push(
            t.cfg,
            ((b as u128) << 45) | (a as u128),
            ((c as u128) << 1) | u128::from(c != 0),
        );
        c
    }
    fn load(&mut self, t: &Domain, x: usize) {
        let out = if t.fresh >> x & 1 != 0 {
            2 * (rank(t.fresh, x) + 1) + 1
        } else {
            0
        };
        self.load.push(t.cfg, x as u128, out as u128);
    }
    fn done(self) {
        self.load.done();
        self.join.done();
        self.open.done();
        self.split.done();
    }
}

fn ranges(j: &mut Judge, t: &Domain) {
    for x in 0..64 {
        j.load(t, x);
    }
    for p in [0, END, END + 1, MAX] {
        j.inspect(t, p);
    }
    // All possible blank and fresh pairs. All fresh against one cherry at
    // each root in both orders, covering hit-preserving wrong-role rejects.
    for a in 0..=35 {
        for b in 0..=35 {
            j.join(t, a, b);
        }
    }
    for z in 0..28 {
        let p = 36 + z * S;
        for a in 0..=35 {
            assert_eq!(j.join(t, a, p), 0);
            assert_eq!(j.join(t, p, a), 0);
        }
        for a in [p, p + S - 1, END, MAX] {
            assert_eq!(j.join(t, p, a), 0);
            assert_eq!(j.join(t, a, p), 0);
        }
        for y in 0..28 {
            assert_eq!(j.join(t, p + S - 1, 36 + y * S), 0);
            assert_eq!(j.join(t, 36 + y * S, p + S - 1), 0);
        }
        // Every root block edge, every first maker and extrema for both
        // independent ranks, including very asymmetric child sizes.
        for n in 2..=5 {
            let mut d = 0;
            for i in 1..n {
                let a = COUNT[i];
                let b = COUNT[n - i];
                for _maker in 0..12 {
                    for q in [0, b - 1, b, a * b / 2, a * b - b, a * b - 1] {
                        j.inspect(
                            t,
                            t.packet(View {
                                z: pick(t.mark, z),
                                n,
                                d: d + q,
                            }),
                        );
                    }
                    d += a * b;
                }
            }
            assert_eq!(d, COUNT[n]);
        }
    }
    // Every valid packet through two cherries.
    for p in 1..=35 {
        j.inspect(t, p);
    }
    for z in 0..28 {
        for d in 0..COUNT[1] + COUNT[2] {
            j.inspect(t, 36 + z * S + d);
        }
    }
}

#[test]
fn acquired_domains() {
    assert_eq!(COUNT[1..].iter().sum::<u64>(), S);
    assert_eq!(36 + 28 * S, END);
    for n in 2..=5 {
        assert_eq!(
            COUNT[n],
            12 * (1..n).map(|i| COUNT[i] * COUNT[n - i]).sum::<u64>()
        );
    }
    let mut j = Judge::new();
    let mut nlaw = 0;
    let mut domains = 0;
    let standard = 1 + (1 << 9) + (1 << 14);
    for b in 0..(1 << 15) {
        let Some(law) = Law::new(b) else { continue };
        nlaw += 1;
        let mut plus = 0;
        for chart in 0..64 {
            let mark = law.zero_chart ^ linear(chart);
            if mark.count_ones() != 28 {
                continue;
            }
            let t = Domain {
                cfg: law.b | (chart << 15),
                fresh: !mark & !1,
                mark,
                l: &law,
            };
            domains += 1;
            plus += 1;
            let sample = t.cfg.wrapping_mul(0x9e3779b97f4a7c15);
            // One ten-leaf root per acquired law/chart exercises all four
            // entry points in different domains in each 64-lane evaluation.
            let p = t.packet(View {
                z: pick(t.mark, (sample >> 40) % 28),
                n: 5,
                d: sample % COUNT[5],
            });
            j.inspect(&t, p);
            let a = pick(t.fresh, sample % 35);
            j.load(&t, a);
            j.load(&t, pick(t.mark, sample % 28));
            assert_eq!(j.join(&t, (sample % 35) + 1, p), 0);
            if (b == standard && chart == 0) || domains == 2 {
                ranges(&mut j, &t);
            }
        }
        assert_eq!(plus, 36);
    }
    assert_eq!((nlaw, domains), (13888, 499968));
    eprintln!("{nlaw} nondegenerate laws, {domains} plus domains");
    j.done();
}
