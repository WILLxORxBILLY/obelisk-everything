//! O33 rank-six packet circuit. The two live input banks supply a
//! nondegenerate alternating form (upper triangle) and its plus chart
//! (six singleton values). Neither is known when the network is built.
use crate::{Bit, Net};
use std::array::from_fn as arr;

type Word = [Bit; 45];
type V = [Bit; 6];
type Mask = [Bit; 64];
type Sizes = [Bit; 6]; // one hot in 0..=5, zero cherries means a fresh leaf
                       // Unit radix for fresh children simplifies the cherry block.
const C: [u64; 6] = [1, 20, 4800, 2_304_000, 1_382_400_000, 928_972_800_000];
const STRIDE: u64 = 930_357_508_820;
const LIMIT: u64 = 36 + 28 * STRIDE;
fn base(n: usize) -> u64 {
    C[1..n.max(1)].iter().sum()
}
fn offset(n: usize, i: usize) -> u64 {
    (1..i).map(|a| 12 * C[a] * C[n - a]).sum()
}

fn fixed<const N: usize>(v: u64) -> [Bit; N] {
    arr(|i| ((v >> i) & 1) as usize)
}
fn widen(a: &[Bit]) -> Word {
    arr(|i| a.get(i).copied().unwrap_or(0))
}
fn ms(g: &Net, p: Bit, x: Word, y: Word) -> Word {
    arr(|i| g.sel(p, x[i], y[i]))
}
fn add(g: &Net, x: Word, y: Word) -> Word {
    g.arith(&x, &y, false).0
}
fn sub(g: &Net, x: Word, y: Word) -> Word {
    g.arith(&x, &y, true).0
}
fn sh(x: Word, j: usize) -> Word {
    arr(|i| if i < j { 0 } else { x[i - j] })
}
fn ge(g: &Net, x: &[Bit], c: u64) -> Bit {
    x.iter().enumerate().fold(1, |p, (j, &b)| {
        if c >> j & 1 != 0 {
            g.and(p, b)
        } else {
            g.or(p, b)
        }
    })
}
fn rom(g: &Net, terms: &[(Bit, u64)]) -> Word {
    arr(|j| {
        terms
            .iter()
            .filter(|(_, v)| v >> j & 1 != 0)
            .fold(0, |a, &(b, _)| g.xor(a, b))
    })
}
fn offset_size(g: &Net, sz: Sizes) -> Word {
    rom(g, &(1..=5).map(|j| (sz[j], base(j))).collect::<Vec<_>>())
}
fn mac(g: &Net, mut a: Word, x: &[Bit], y: Word) -> Word {
    for (i, &b) in x.iter().enumerate() {
        a = add(g, a, arr(|j| if j < i { 0 } else { g.and(b, y[j - i]) }));
    }
    a
}
fn div(g: &Net, mut x: Word, d: Word, w: usize) -> (Word, Word) {
    let mut q = [0; 45];
    for i in (0..w).rev() {
        let (r, ok) = g.arith(&x, &sh(d, i), true);
        q[i] = ok;
        x = ms(g, ok, r, x);
    }
    (q, x)
}

// A balanced, carry-preserving population count. The full mask excludes 0.
fn pop(g: &Net, m: &[Bit]) -> V {
    if m.len() == 1 {
        return [m[0], 0, 0, 0, 0, 0];
    }
    let (l, r) = m.split_at(m.len() / 2);
    g.arith(&pop(g, l), &pop(g, r), false).0
}
// rank(y) = popcount of eligible candidates below y.
fn rank(g: &Net, mask: Mask, y: V) -> V {
    // Build prefix flags once for each contiguous subinterval.
    let mut lt = vec![0];
    for &b in &y {
        lt = lt
            .iter()
            .map(|&v| g.or(v, b))
            .chain(lt.iter().map(|&v| g.and(v, b)))
            .collect();
    }
    pop(g, &arr::<_, 64, _>(|i| g.and(lt[i], mask[i])))
}
// Unrank the d-th set bit. At each step d is less than the selected total.
fn select(g: &Net, mut mask: Mask, mut d: V) -> V {
    let mut y = [0; 6];
    for i in (0..6).rev() {
        let half = 1 << i;
        let (r, hi) = g.arith(&d, &pop(g, &mask[..half]), true);
        y[i] = hi;
        d = arr(|j| g.sel(hi, r[j], d[j]));
        for j in 0..half {
            mask[j] = g.sel(hi, mask[j + half], mask[j]);
        }
    }
    y
}
struct Calibration {
    b: [V; 6],
    q: Mask,
}
impl Calibration {
    fn new(g: &Net, law: [Bit; 15], chart: V) -> Self {
        let mut b = [[0; 6]; 6];
        let mut at = 0;
        for i in 0..6 {
            for j in i + 1..6 {
                b[i][j] = law[at];
                b[j][i] = law[at];
                at += 1;
            }
        }
        let mut q = [0; 64];
        for x in 1usize..64 {
            let i = x.trailing_zeros() as usize;
            let y = x & (x - 1);
            let reading = (i + 1..6)
                .filter(|j| y >> j & 1 == 1)
                .fold(0, |v, j| g.xor(v, b[i][j]));
            q[x] = g.xor(q[y], g.xor(chart[i], reading));
        }
        Self { b, q }
    }
    fn value(&self, g: &Net, x: V) -> Bit {
        let mut layer = self.q;
        for (i, &p) in x.iter().enumerate() {
            for j in 0..(32 >> i) {
                layer[j] = g.sel(p, layer[2 * j + 1], layer[2 * j]);
            }
        }
        layer[0]
    }
    fn roles(&self, g: &Net, fresh: Bit) -> Mask {
        arr(|x| if x == 0 { 0 } else { g.xor(self.q[x], fresh) })
    }
    // For marked z, B(x,z)=1 implies Q(z+x)=Q(x). Thus one mask
    // gives the legal first makers of the requested role in numerical order.
    fn makers(&self, g: &Net, z: V, fresh: Bit) -> (Mask, V) {
        let row: V = arr(|i| (0..6).fold(0, |v, j| g.xor(v, g.and(z[j], self.b[i][j]))));
        let mut hit = [0; 64];
        for x in 1usize..64 {
            hit[x] = g.xor(hit[x & (x - 1)], row[x.trailing_zeros() as usize]);
        }
        let roles = self.roles(g, fresh);
        (arr(|i| g.and(hit[i], roles[i])), row)
    }
}
struct Data {
    valid: Bit,
    sz: Sizes,
    z: V,
    r: Word,
}
fn read(g: &Net, c: &Calibration, x: Word) -> Data {
    let valid = g.and(g.any(&x), g.not(ge(g, &x, LIMIT)));
    let (t, marked) = g.arith(&x, &fixed(36), true);
    let (id, v) = div(g, t, fixed(STRIDE), 5);
    let f = g.not(marked);
    let leaf = g.arith::<6>(x[..6].try_into().unwrap(), &fixed(1), true).0;
    let z = select(g, c.roles(g, f), arr(|i| g.sel(marked, id[i], leaf[i])));
    let cut: Sizes = arr(|i| {
        if i == 0 {
            1
        } else {
            g.and(marked, ge(g, &v, base(i)))
        }
    });
    let sz = arr(|i| g.xor(cut[i], *cut.get(i + 1).unwrap_or(&0)));
    let r = ms(g, marked, sub(g, v, offset_size(g, sz)), fixed(0));
    Data { valid, sz, z, r }
}
fn write(g: &Net, c: &Calibration, sz: Sizes, z: V, r: Word) -> Word {
    let id = rank(g, c.roles(g, sz[0]), z);
    let a = add(g, fixed(36), offset_size(g, sz));
    let parent = add(g, mac(g, a, &id[..5], fixed(STRIDE)), r);
    ms(g, sz[0], add(g, widen(&id), fixed(1)), parent)
}

struct Block {
    flag: Bit,
    i: usize,
    j: usize,
}
fn intervals() -> Vec<(usize, usize)> {
    let mut v = vec![(0, 0)];
    for n in 2..=5 {
        for i in 1..n {
            v.push((i, n - i));
        }
    }
    v
}
fn left_sizes(g: &Net, bs: &[Block]) -> Sizes {
    arr(|i| {
        bs.iter()
            .filter(|b| b.i == i)
            .fold(0, |p, b| g.xor(p, b.flag))
    })
}
fn right_sizes(g: &Net, bs: &[Block]) -> Sizes {
    arr(|j| {
        bs.iter()
            .filter(|b| b.j == j)
            .fold(0, |p, b| g.xor(p, b.flag))
    })
}
fn bounds(g: &Net, bs: &[Block]) -> (Word, Word) {
    let get = |f: fn(usize, usize) -> u64| {
        rom(
            g,
            &bs.iter().map(|b| (b.flag, f(b.i, b.j))).collect::<Vec<_>>(),
        )
    };
    (get(|i, j| offset(i + j, i)), get(|i, j| C[i] * C[j]))
}
// Multiplication by C_j as a chain of small fixed factors.
// C_1=20 and the successive ratios are 240, 480, 600.
fn times_right(g: &Net, l: Word, js: Sizes) -> Word {
    let x = sh(add(g, sh(l, 2), l), 2);
    let y = sh(sub(g, sh(x, 4), x), 4);
    let t = sub(g, sh(y, 4), y);
    let w = sh(t, 5);
    let p = sub(g, sh(w, 4), w);
    let z = sh(add(g, p, sh(p, 2)), 3);
    arr(|i| {
        [x, y, w, z]
            .iter()
            .enumerate()
            .fold(0, |v, (j, a)| g.xor(v, g.and(a[i], js[j + 1])))
    })
}
// Restore at most one odd-divisor width plus one bit around each trial
// digit. Lower power-of-two columns pass straight through to the remainder.
fn by_constant<const N: usize>(g: &Net, a: Word, j: usize) -> (Word, Word) {
    let mut r = a;
    let mut q = [0; 45];
    let t = C[j].trailing_zeros() as usize;
    let d = C[j] >> t;
    assert_eq!(N as u32, 65 - d.leading_zeros());
    let end = (64 - (C[5 - j] - 1).leading_zeros()) as usize;
    for i in (0..end).rev() {
        let low = t + i;
        let v = arr::<_, N, _>(|k| r[low + k]);
        let (next, ok) = g.arith(&v, &fixed(d), true);
        q[i] = ok;
        for k in 0..N {
            r[low + k] = g.sel(ok, next[k], v[k]);
        }
    }
    r[(64 - (C[j] - 1).leading_zeros()) as usize..].fill(0);
    (q, r)
}
fn divide_right(g: &Net, a: Word, js: Sizes) -> (Word, Word) {
    let pairs = [
        by_constant::<4>(g, a, 1),
        by_constant::<8>(g, a, 2),
        by_constant::<12>(g, a, 3),
        by_constant::<18>(g, a, 4),
    ];
    let collect = |part: fn(&(Word, Word)) -> &Word| {
        arr(|i| {
            pairs
                .iter()
                .enumerate()
                .fold(0, |v, (j, p)| g.xor(v, g.and(js[j + 1], part(p)[i])))
        })
    };
    (collect(|p| &p.0), collect(|p| &p.1))
}
fn emit(g: &Net, name: &str, ok: Bit, y: &[Bit]) {
    g.output(name, &y.iter().map(|&b| g.and(ok, b)).collect::<Vec<_>>())
}
pub fn build(op: &str) -> Net {
    let bank = Net::new();
    let g = &bank;
    let law = g.input("law");
    let chart = g.input("chart");
    match op {
        "Load" => {
            let x = g.input("name");
            let c = Calibration::new(g, law, chart);
            let ok = g.and(g.any(&x), g.not(c.value(g, x)));
            let y = add(g, widen(&rank(g, c.roles(g, 1), x)), fixed(1));
            g.output("valid", &[ok]);
            emit(g, "out", ok, &y);
        }
        "Join" => {
            let x = g.input("left");
            let y = g.input("right");
            let c = Calibration::new(g, law, chart);
            let a = read(g, &c, x);
            let b = read(g, &c, y);
            let z = arr(|i| g.xor(a.z[i], b.z[i]));
            let (makers, row) = c.makers(g, z, a.sz[0]);
            let hit = (0..6).fold(0, |v, i| g.xor(v, g.and(a.z[i], row[i])));
            let bs: Vec<Block> = intervals()
                .into_iter()
                .map(|(i, j)| Block {
                    flag: g.and(a.sz[i], b.sz[j]),
                    i,
                    j,
                })
                .collect();
            let sz = arr(|n| {
                bs.iter()
                    .filter(|b| n == (b.i + b.j).max(1))
                    .fold(0, |v, b| g.xor(v, b.flag))
            });
            let ok = g.all(&[a.valid, b.valid, hit, g.parity(&sz)]);
            let (off, step) = bounds(g, &bs);
            let digit = rank(g, makers, a.z);
            let r = add(
                g,
                mac(g, off, &digit[..5], step),
                add(g, times_right(g, a.r, b.sz), b.r),
            );
            let code = write(g, &c, sz, z, r);
            g.output("valid", &[ok]);
            emit(g, "out", ok, &code);
        }
        "Open" | "Split" => {
            let x = g.input("code");
            let c = Calibration::new(g, law, chart);
            let a = read(g, &c, x);
            if op == "Open" {
                let size = rom(
                    g,
                    &a.sz
                        .iter()
                        .enumerate()
                        .map(|(i, &p)| (p, i as u64))
                        .collect::<Vec<_>>(),
                );
                g.output("valid", &[a.valid]);
                emit(g, "root", a.valid, &a.z);
                emit(g, "size", a.valid, &size[..3]);
            } else {
                let ok = g.and(a.valid, g.not(a.sz[0]));
                let mut bs = vec![];
                for (i, j) in intervals() {
                    let n = i + j;
                    let active = if n == 0 {
                        a.sz[1]
                    } else {
                        let lower = ge(g, &a.r, offset(n, i));
                        let upper = if j == 1 {
                            0
                        } else {
                            ge(g, &a.r, offset(n, i + 1))
                        };
                        g.and(a.sz[n], g.xor(lower, upper))
                    };
                    bs.push(Block { flag: active, i, j });
                }
                let (is, js) = (left_sizes(g, &bs), right_sizes(g, &bs));
                let (off, step) = bounds(g, &bs);
                let (d, rem) = div(g, sub(g, a.r, off), step, 5);
                let (l, r) = divide_right(g, rem, js);
                let left = select(g, c.makers(g, a.z, a.sz[1]).0, d[..6].try_into().unwrap());
                let right = arr(|i| g.xor(a.z[i], left[i]));
                let p = write(g, &c, is, left, l);
                let q = write(g, &c, js, right, r);
                g.output("valid", &[ok]);
                emit(g, "left", ok, &p);
                emit(g, "right", ok, &q);
            }
        }
        _ => panic!("unknown entry point"),
    }
    bank.trim()
}
