//! Deterministic circuit generator. All loops and ROM contents are public.
use crate::{chart::*, Bit, Net};
use std::array::from_fn as arr;
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Scheme {
    Dense,
    Stride,
    Wide,
}
use Scheme::*;
pub const H: usize = 10;
pub const D: u128 = 67 << 50;
pub const EMPTY: u128 = 3906 * D;
type W = [Bit; 68];
type Flags = [Bit; 11];
#[derive(Clone, Copy)]
struct Block {
    n: usize,
    t: usize,
    i: usize,
    u: usize,
    v: usize,
    o: u128,
    step: u128,
}
struct Table {
    c: [[u128; 2]; 11],
    base: [u128; 12],
    s: [u128; 11],
    local: [[u128; 2]; 12],
    blocks: Vec<Block>,
}
fn table() -> Table {
    let mut c = [[0; 2]; 11];
    c[1][1] = 1;
    let mut blocks = vec![];
    for n in 2..=H {
        for t in 0..2 {
            for i in 1..n {
                for u in 0..2 {
                    for v in 0..2 {
                        let step = c[i][u] * c[n - i][v];
                        if step == 0 {
                            continue;
                        }
                        let m = 16
                            - ((u, v) == (0, 0)) as u128
                            - ((u, v) == (0, t)) as u128
                            - ((u, v) == (t, 0)) as u128;
                        blocks.push(Block {
                            n,
                            t,
                            i,
                            u,
                            v,
                            o: c[n][t],
                            step,
                        });
                        c[n][t] += step * m;
                    }
                }
            }
        }
    }
    let mut base = [0; 12];
    let mut local = [[0; 2]; 12];
    let s = arr(|i| {
        if i == 0 {
            1
        } else {
            30 * c[i][0] + 32 * c[i][1]
        }
    });
    for i in 0..=H {
        base[i + 1] = base[i] + 63 * s[i];
        local[i + 1] = arr(|t| local[i][t] + c[i][t]);
    }
    assert_eq!(base[11], 288860735533098613311);
    assert!(local[11].iter().all(|&v| v < D) && EMPTY + 63 < 1 << 68);
    Table {
        c,
        base,
        s,
        local,
        blocks,
    }
}
fn k<const N: usize>(v: u128) -> [Bit; N] {
    arr(|i| (v >> i & 1) as usize)
}
fn wide(x: &[Bit]) -> W {
    arr(|i| x.get(i).copied().unwrap_or(0))
}
fn sh(x: &W, j: usize) -> W {
    arr(|i| if i < j { 0 } else { x[i - j] })
}
fn mux<const N: usize>(g: &Net, c: Bit, a: [Bit; N], b: [Bit; N]) -> [Bit; N] {
    arr(|i| g.sel(c, a[i], b[i]))
}
fn flag(g: &Net, c: Bit, j: usize) -> Bit {
    g.xor(c, 1 - j)
}
fn add(g: &Net, a: W, b: W) -> W {
    g.arith(&a, &b, false).0
}
fn sub(g: &Net, a: W, b: W) -> W {
    g.arith(&a, &b, true).0
}
fn ge(g: &Net, a: &[Bit], v: u128) -> Bit {
    if v >> a.len() != 0 {
        return 0;
    }
    a.iter().enumerate().fold(1, |b, (i, &x)| {
        if v >> i & 1 == 1 {
            g.and(x, b)
        } else {
            g.or(x, b)
        }
    })
}
// Balanced one-hot ROM with shared subexpressions across columns.
fn rom(g: &Net, rows: &[(Bit, u128)]) -> W {
    arr(|i| {
        g.parity(
            &rows
                .iter()
                .map(|&(a, v)| if v >> i & 1 == 1 { a } else { 0 })
                .collect::<Vec<_>>(),
        )
    })
}
fn lut(g: &Net, f: &Flags, v: impl Fn(usize) -> u128) -> W {
    rom(g, &(0..=H).map(|i| (f[i], v(i))).collect::<Vec<_>>())
}
fn mac(g: &Net, mut a: W, b: W, c: &[Bit]) -> W {
    for (i, &p) in c.iter().enumerate() {
        if p != 0 {
            a = add(g, a, arr(|j| if j < i { 0 } else { g.and(p, b[j - i]) }));
        }
    }
    a
}
// Restoring subtraction for the short fields. Each shifted denominator fits.
fn div<const N: usize>(g: &Net, mut a: W, b: W, width: usize) -> (W, W) {
    let mut q = [0; 68];
    for i in (0..width).rev() {
        let (diff, ok) = g.arith::<N>(
            a[..N].try_into().unwrap(),
            sh(&b, i)[..N].try_into().unwrap(),
            true,
        );
        a = mux(g, ok, wide(&diff), a);
        q[i] = ok;
    }
    (q, a)
}
// Non-restoring long division. -b <= signed remainder < b. Width 52
// covers one sign, a <=50-bit divisor and an extra bit.
fn long(g: &Net, a: W, b: W, w: usize) -> (W, W) {
    let mut q = [0; 68];
    let b: [Bit; 52] = b[..52].try_into().unwrap();
    let mut r: [Bit; 52] = arr(|i| if i + w < 57 { a[i + w] } else { 0 });
    for i in (0..w).rev() {
        let take = g.not(r[51]);
        let mut carry = take;
        r = arr(|j| {
            let x = if j == 0 { a[i] } else { r[j - 1] };
            let p = g.xor(x, g.xor(take, b[j]));
            let z = g.xor(carry, p);
            carry = g.xor(x, g.and(p, g.xor(x, carry)));
            z
        });
        q[i] = g.not(r[51]);
    }
    let fix = arr(|j| g.and(r[51], b[j]));
    (q, wide(&g.arith(&r, &fix, false).0))
}
#[derive(Clone, Copy)]
struct View {
    ok: Bit,
    f: Flags,
    x: V,
    z: V,
    t: Bit,
    r: W,
}
fn low(x: W) -> V {
    x[..6].try_into().unwrap()
}
fn plus(g: &Net, x: V) -> V {
    g.arith(&x, &k(1), false).0
}
fn minus(g: &Net, x: V) -> V {
    g.arith(&x, &k(1), true).0
}
fn dense(g: &Net, h: &Table, w: W) -> View {
    let cuts: [Bit; 12] = arr(|i| ge(g, &w, h.base[i]));
    let f = arr(|i| g.xor(cuts[i], cuts[i + 1]));
    let (a, r) = div::<68>(
        g,
        sub(g, w, lut(g, &f, |i| h.base[i])),
        lut(g, &f, |i| h.s[i]),
        6,
    );
    let x = plus(g, low(a));
    let (b, t) = g.arith(&r, &lut(g, &f, |i| 30 * h.c[i][0]), true);
    let c = mux(g, t, lut(g, &f, |i| h.c[i][1]), lut(g, &f, |i| h.c[i][0]));
    let (d, r) = div::<68>(g, mux(g, t, b, r), c, 5);
    let z = mux(g, f[0], x, end_name(g, x, t, d[..5].try_into().unwrap()));
    View {
        ok: g.not(cuts[11]),
        f,
        x,
        z,
        t,
        r,
    }
}
fn read(g: &Net, h: &Table, s: Scheme, w: &[Bit]) -> View {
    if s == Dense {
        return dense(g, h, wide(w));
    }
    let (x, z, r, empty, ok) = if s == Wide {
        let x: V = w[63..69].try_into().unwrap();
        let z: V = w[57..63].try_into().unwrap();
        (
            x,
            z,
            wide(&w[..57]),
            g.eq(&x, &z),
            g.and(g.any(&x), g.any(&z)),
        )
    } else {
        let (p, hi) = div::<18>(g, wide(&w[50..]), k(67), 12);
        let (a, b) = div::<12>(g, p, k(62), 6);
        let e = ge(g, w, EMPTY);
        let x = plus(g, low(a));
        let d = plus(g, low(b));
        let z = mux(g, g.eq(&x, &d), k(63), d);
        let r = arr(|i| if i < 50 { w[i] } else { hi[i - 50] });
        let y = plus(g, w[..6].try_into().unwrap());
        (
            mux(g, e, y, x),
            mux(g, e, y, z),
            mux(g, e, k(0), r),
            e,
            g.not(ge(g, w, EMPTY + 63)),
        )
    };
    let t = hit(g, x, z);
    let cuts: [Bit; 12] = arr(|i| g.sel(t, ge(g, &r, h.local[i][1]), ge(g, &r, h.local[i][0])));
    let f = arr(|i| {
        if i == 0 {
            empty
        } else {
            g.and(g.not(empty), g.xor(cuts[i], cuts[i + 1]))
        }
    });
    let offset = mux(
        g,
        t,
        lut(g, &f, |i| h.local[i][1]),
        lut(g, &f, |i| h.local[i][0]),
    );
    let ok = g.and(ok, g.sel(empty, g.not(g.any(&r)), g.not(cuts[11])));
    View {
        ok,
        f,
        x,
        z,
        t,
        r: sub(g, r, offset),
    }
}
// Keep the six fields of the physical view explicit at both encoders.
#[allow(clippy::too_many_arguments)]
fn write(g: &Net, h: &Table, s: Scheme, f: Flags, x: V, z: V, t: Bit, r: W) -> Vec<Bit> {
    if s == Dense {
        let a = mac(
            g,
            lut(g, &f, |i| h.base[i]),
            lut(g, &f, |i| h.s[i]),
            &minus(g, x),
        );
        let b = add(g, a, mux(g, t, lut(g, &f, |i| 30 * h.c[i][0]), k(0)));
        let c = mux(g, t, lut(g, &f, |i| h.c[i][1]), lut(g, &f, |i| h.c[i][0]));
        return add(g, mac(g, b, c, &end_digit(g, x, z)), r).to_vec();
    }
    let l = add(
        g,
        r,
        mux(
            g,
            t,
            lut(g, &f, |i| h.local[i][1]),
            lut(g, &f, |i| h.local[i][0]),
        ),
    );
    if s == Wide {
        return [&l[..57], &z, &x].concat();
    }
    let z1 = minus(g, mux(g, g.eqk(&z, 63), x, z));
    let m = wide(&minus(g, x));
    let p = add(g, sub(g, sh(&m, 6), sh(&m, 1)), wide(&z1));
    let top = add(g, add(g, sh(&p, 6), add(g, sh(&p, 1), p)), wide(&l[50..57]));
    let w = arr(|i| if i < 50 { l[i] } else { top[i - 50] });
    mux::<68>(g, f[0], add(g, k(EMPTY), m), w).to_vec()
}
fn emit(g: &Net, name: &str, valid: Bit, bits: &[Bit]) {
    g.output(
        name,
        &bits.iter().map(|&x| g.and(valid, x)).collect::<Vec<_>>(),
    );
}
fn terms(g: &Net, h: &Table, s: Scheme, bs: &[(Bit, Block)]) -> (W, W, W, Bit) {
    let lookup = |f: fn(Block, &Table, Scheme) -> u128| {
        rom(
            g,
            &bs.iter().map(|&(a, b)| (a, f(b, h, s))).collect::<Vec<_>>(),
        )
    };
    let o = lookup(|b, _, _| b.o);
    let step = lookup(|b, _, _| b.step);
    let d = lookup(|b, h, s| {
        if s != Dense && b.i > b.n - b.i {
            h.c[b.i][b.u]
        } else {
            h.c[b.n - b.i][b.v]
        }
    });
    let swap = lookup(|b, _, s| (s != Dense && b.i > b.n - b.i) as u128)[0];
    (o, step, d, swap)
}
pub fn build(s: Scheme, op: &str) -> Net {
    let bank = Net::new();
    let g = &bank;
    let h = &table();
    let input = |key: &str| {
        if s == Wide {
            g.input::<69>(key).to_vec()
        } else {
            g.input::<68>(key).to_vec()
        }
    };
    match op {
        "Load" => {
            let x = g.input("start");
            let a: V = g.input("actor");
            let e = g.eqk(&a, 0);
            let ok = g.and(g.any(&x), g.or(e, hit(g, x, a)));
            let z = arr(|i| g.xor(x[i], a[i]));
            let f = arr(|i| match i {
                0 => e,
                1 => g.not(e),
                _ => 0,
            });
            let out = if s == Dense {
                let m = minus(g, x);
                let leaf = add(g, k(63), wide(&[&end_digit(g, x, z)[..], &m].concat()));
                mux(g, e, wide(&m), leaf).to_vec()
            } else {
                write(g, h, s, f, x, z, g.not(e), k(0))
            };
            g.output("valid", &[ok]);
            emit(g, "out", ok, &out);
        }
        "Open" => {
            let a = read(g, h, s, &input("code"));
            g.output("valid", &[a.ok]);
            emit(g, "start", a.ok, &a.x);
            emit(g, "end", a.ok, &a.z);
            emit(g, "length", a.ok, &lut(g, &a.f, |i| i as u128)[..4]);
            emit(
                g,
                "actor",
                g.and(a.ok, a.f[1]),
                &arr::<_, 6, _>(|i| g.xor(a.x[i], a.z[i])),
            );
        }
        "Join" => {
            let l = input("left");
            let r = input("right");
            let a = read(g, h, s, &l);
            let b = read(g, h, s, &r);
            let t = hit(g, a.x, b.z);
            let f: Flags = arr(|n| {
                g.parity(
                    &(1..n)
                        .map(|i| g.and(a.f[i], b.f[n - i]))
                        .collect::<Vec<_>>(),
                )
            });
            let ok = g.all(&[
                a.ok,
                b.ok,
                g.parity(&f),
                g.eq(&a.z, &b.x),
                g.not(g.eq(&a.x, &b.z)),
            ]);
            let bs = h
                .blocks
                .iter()
                .map(|&d| {
                    let l = g.and(a.f[d.i], flag(g, a.t, d.u));
                    let r = g.and(b.f[d.n - d.i], flag(g, b.t, d.v));
                    (g.and(g.and(l, r), flag(g, t, d.t)), d)
                })
                .collect::<Vec<_>>();
            let (o, step, d, swap) = terms(g, h, s, &bs);
            let m = mid_digit(g, a.x, b.z, a.z);
            let (u, v, w) = if s != Dense {
                (mux(g, swap, b.r, a.r), mux(g, swap, a.r, b.r), 23)
            } else {
                (a.r, b.r, 50)
            };
            let r = add(g, mac(g, o, step, &m), mac(g, v, d, &u[..w]));
            let out = write(g, h, s, f, a.x, b.z, t, r);
            g.output("valid", &[ok]);
            emit(g, "out", ok, &out)
        }
        "Split" => {
            let a = read(g, h, s, &input("code"));
            let ok = g.and(a.ok, g.parity(&a.f[2..]));
            // Exactly one live interval. Share a single compare across all
            // public (length,type) subtrees at each median refinement round.
            let mut ranges = vec![];
            for n in 2..=H {
                for t in 0..2 {
                    let span = h
                        .blocks
                        .iter()
                        .copied()
                        .filter(|b| b.n == n && b.t == t)
                        .collect::<Vec<_>>();
                    ranges.push((g.and(a.f[n], flag(g, a.t, t)), span));
                }
            }
            while ranges.iter().any(|x| x.1.len() > 1) {
                let keys = ranges
                    .iter()
                    .filter(|x| x.1.len() > 1)
                    .map(|(f, v)| (*f, v[v.len() / 2].o))
                    .collect::<Vec<_>>();
                let bound = rom(g, &keys);
                let cmp = g
                    .arith::<57>(
                        a.r[..57].try_into().unwrap(),
                        bound[..57].try_into().unwrap(),
                        true,
                    )
                    .1;
                let mut next = vec![];
                for (f, mut v) in ranges {
                    if v.len() > 1 {
                        let right = v.split_off(v.len() / 2);
                        next.push((g.and(f, g.not(cmp)), v));
                        next.push((g.and(f, cmp), right));
                    } else {
                        next.push((f, v));
                    }
                }
                ranges = next;
            }
            let bs = ranges.iter().map(|(f, v)| (*f, v[0])).collect::<Vec<_>>();
            let (o, step, d, swap) = terms(g, h, s, &bs);
            let (m, q) = div::<68>(g, sub(g, a.r, o), step, 4);
            let (u, v) = long(g, q, d, if s == Dense { 50 } else { 23 });
            let which = |p: &dyn Fn(Block) -> bool| {
                g.parity(
                    &bs.iter()
                        .filter(|x| p(x.1))
                        .map(|x| x.0)
                        .collect::<Vec<_>>(),
                )
            };
            let l = which(&|b| b.u == 1);
            let r = which(&|b| b.v == 1);
            let y = mid_name(g, a.x, a.z, l, r, m[..4].try_into().unwrap());
            let left = write(
                g,
                h,
                s,
                arr(|i| which(&|b| b.i == i)),
                a.x,
                y,
                l,
                mux(g, swap, v, u),
            );
            let right = write(
                g,
                h,
                s,
                arr(|i| which(&|b| b.n - b.i == i)),
                y,
                a.z,
                r,
                mux(g, swap, u, v),
            );
            g.output("valid", &[ok]);
            emit(g, "left", ok, &left);
            emit(g, "right", ok, &right)
        }
        _ => panic!("operation"),
    }
    bank.trim()
}
