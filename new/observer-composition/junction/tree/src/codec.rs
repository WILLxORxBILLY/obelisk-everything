//! Both contracts use the same three address fields, with the mode public.
use crate::{
    shape::{self, Len, Shape},
    Bit, Net,
};
use std::array::from_fn;
type V = [Bit; 6];
type Digit = [Bit; 5];
type Word = [V; 10];
type Packet = [Bit; 69];

fn select(g: &Net, b: Bit, x: V, y: V) -> V {
    from_fn(|i| g.sel(b, x[i], y[i]))
}
fn add(g: &Net, x: V, y: V) -> V {
    from_fn(|i| g.xor(x[i], y[i]))
}
fn mask(g: &Net, b: Bit, x: V) -> V {
    x.map(|v| g.and(b, v))
}
fn pairing(g: &Net, x: V, y: V) -> Bit {
    let products: V = from_fn(|i| g.and(x[i ^ 1], y[i]));
    g.parity(&products)
}
fn pivot(g: &Net, x: V) -> (V, V) {
    let mut seen = 0;
    let mut prefix = [0; 6];
    let p = from_fn(|i| {
        let p = g.and(g.not(seen), x[i]);
        seen = g.xor(seen, p);
        prefix[i] = seen;
        p
    });
    (p, prefix)
}
fn drop(g: &Net, y: V, a: V) -> Digit {
    let (_, after) = pivot(g, from_fn(|i| y[i ^ 1]));
    from_fn(|i| g.sel(after[i], a[i + 1], a[i]))
}
fn insert(g: &Net, y: V, d: Digit) -> V {
    let (p, after) = pivot(g, from_fn(|i| y[i ^ 1]));
    let v = from_fn(|i| g.sel(after[i], d[i.saturating_sub(1)], *d.get(i).unwrap_or(&0)));
    add(g, v, mask(g, g.not(pairing(g, y, v)), p))
}

// Solve all hit equations in a fixed order. y+span(free) is the current
// affine set. The first live hit automatically excludes the zero start.
fn canonical(g: &Net, w: Word) -> (Bit, V) {
    let mut free: [V; 6] = from_fn(|i| from_fn(|j| usize::from(i == j)));
    let mut y = [0; 6];
    let mut shift = [0; 6];
    let mut ok = 1;
    for a in w {
        let hits = free.map(|v| pairing(g, a, v));
        let (p, after) = pivot(g, hits);
        let v = from_fn(|i| {
            let terms: V = from_fn(|j| g.and(p[j], free[j][i]));
            g.parity(&terms)
        });
        // Zero is an inactive slot.
        let miss = g.and(g.any(&a), g.not(pairing(g, y, a)));
        ok = g.and(ok, g.or(g.not(miss), after[5]));
        y = add(g, add(g, y, mask(g, miss, v)), a);
        shift = add(g, shift, a);
        free = from_fn(|j| add(g, free[j], mask(g, hits[j], v)));
    }
    (ok, add(g, y, shift))
}
fn used(g: &Net, n: Len, i: usize) -> Bit {
    g.parity(&n[i + 1..])
}
struct Read {
    ok: Bit,
    shape: Shape,
    n: Len,
    x: V,
    y: V,
    w: Word,
}
fn decode(g: &Net, mode: Bit, c: Packet) -> Read {
    let shape = from_fn(|i| c[56 + i]);
    let n = shape::length(g, shape);
    let x = from_fn(|i| c[i]);
    let mut y = x;
    let mut ok = g.and(g.any(&n), g.or(g.any(&x), g.and(g.not(mode), n[0])));
    let w = from_fn(|i| {
        let on = used(g, n, i);
        let d = from_fn(|j| c[6 + 5 * i + j]);
        ok = g.and(ok, g.or(on, g.not(g.any(&d))));
        let a = mask(g, on, insert(g, y, d));
        y = add(g, y, a);
        a
    });
    let (feasible, xc) = canonical(g, w);
    ok = g.and(ok, g.or(mode, g.and(feasible, g.eq(&xc, &x))));
    Read {
        ok,
        shape,
        n,
        x,
        y,
        w,
    }
}
fn write(g: &Net, mode: Bit, actual: V, w: Word, tag: Shape) -> (Bit, Packet) {
    let (possible, computed) = canonical(g, w);
    let x = select(g, mode, actual, computed);
    let mut y = x;
    let mut c = [0; 69];
    c[..6].copy_from_slice(&x);
    for (i, a) in w.into_iter().enumerate() {
        c[6 + 5 * i..11 + 5 * i].copy_from_slice(&drop(g, y, a));
        y = add(g, y, a);
    }
    c[56..].copy_from_slice(&tag);
    (possible, c)
}
// One-hot variable shift with zero extension.
fn translated(g: &Net, w: Word, n: Len, reverse: bool) -> Word {
    from_fn(|i| {
        let mut v = [0; 6];
        for (j, &a) in w.iter().enumerate() {
            let delta = if reverse {
                j.checked_sub(i)
            } else {
                i.checked_sub(j)
            };
            if let Some(d) = delta {
                v = add(g, v, mask(g, n[d], a));
            }
        }
        v
    })
}
pub fn join() -> Net {
    let g = Net::new();
    let [mode] = g.input("mode");
    let l = g.input("left");
    let r = g.input("right");
    let l = decode(&g, mode, l);
    let r = decode(&g, mode, r);
    let mut fits = 0;
    for i in 1..10 {
        fits = g.xor(fits, g.and(l.n[i], g.parity(&r.n[1..=10 - i])));
    }
    let suffix = translated(&g, r.w, l.n, false);
    let w = from_fn(|i| add(&g, l.w[i], suffix[i]));
    let tag = shape::join(&g, l.shape, r.shape);
    let (possible, c) = write(&g, mode, l.x, w, tag);
    let boundary = g.or(g.not(mode), g.eq(&l.y, &r.x));
    g.output("valid", &[g.all(&[l.ok, r.ok, fits, boundary, possible])]);
    g.output("out", &c);
    g
}
pub fn split() -> Net {
    let g = Net::new();
    let [mode] = g.input("mode");
    let c = g.input("code");
    let t = decode(&g, mode, c);
    let (ls, rs) = shape::split(&g, t.shape);
    let left = shape::length(&g, ls);
    let lw: Word = from_fn(|i| mask(&g, used(&g, left, i), t.w[i]));
    let rw = translated(&g, t.w, left, true);
    let mid = lw.iter().fold(t.x, |v, &a| add(&g, v, a));
    let (lv, l) = write(&g, mode, t.x, lw, ls);
    let (rv, r) = write(&g, mode, mid, rw, rs);
    g.output("valid", &[g.all(&[t.ok, g.any(&t.n[2..]), lv, rv])]);
    g.output("left", &l);
    g.output("right", &r);
    g
}
pub fn load() -> Net {
    let g = Net::new();
    let [mode] = g.input("mode");
    let x = g.input("start");
    let a = g.input("actor");
    let active = g.any(&a);
    let mut s = [0; 13];
    s[0] = active;
    let mut w = [[0; 6]; 10];
    w[0] = a;
    let (ok, c) = write(&g, mode, x, w, s);
    let pointed = g.and(g.any(&x), g.or(g.not(active), pairing(&g, x, a)));
    g.output(
        "valid",
        &[g.and(ok, g.sel(mode, pointed, g.not(g.any(&x))))],
    );
    g.output("out", &c);
    g
}
// No internal choice of seed is exported as an actual starting profile.
pub fn open() -> Net {
    let g = Net::new();
    let [mode] = g.input("mode");
    let c = g.input("code");
    let t = decode(&g, mode, c);
    g.output("valid", &[t.ok]);
    g.output("start", &mask(&g, mode, t.x));
    g.output("end", &mask(&g, mode, t.y));
    g.output(
        "length",
        &from_fn::<_, 4, _>(|k| {
            g.parity(
                &t.n.iter()
                    .enumerate()
                    .filter_map(|(i, &b)| (i >> k & 1 != 0).then_some(b))
                    .collect::<Vec<_>>(),
            )
        }),
    );
    g.output("word", &t.w.concat());
    g
}
