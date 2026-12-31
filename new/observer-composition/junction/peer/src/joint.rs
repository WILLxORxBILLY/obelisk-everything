//! One reusable acyclic circuit. Neither operation needs a time input.
//! All arithmetic below manipulates wires, except the public rank recurrence.
use crate::{
    frame::{Frame, V},
    tree::{inside, sizes, Row, B, H, N},
    Bit, Net,
};
use std::array::from_fn;
type Addr = [Bit; B];

fn bits<const W: usize>(x: u64) -> [Bit; W] {
    from_fn(|i| ((x >> i) & 1) as Bit)
}
fn mux<const W: usize>(g: &Net, c: Bit, y: [Bit; W], n: [Bit; W]) -> [Bit; W] {
    from_fn(|i| g.sel(c, y[i], n[i]))
}
fn mask<const W: usize>(g: &Net, c: Bit, x: [Bit; W]) -> [Bit; W] {
    from_fn(|i| g.and(c, x[i]))
}
fn left(x: Addr, n: usize) -> Addr {
    from_fn(|i| if i < n { 0 } else { x[i - n] })
}
fn choose(g: &Net, r: [Bit; N + 1], values: Row) -> Addr {
    from_fn(|i| {
        let lane: [Bit; N + 1] = from_fn(|k| if values[k] >> i & 1 == 1 { r[k] } else { 0 });
        g.parity(&lane)
    })
}
#[derive(Clone, Copy)]
struct Strides {
    inside: Addr,
    outside: Addr,
    skip: Addr,
}
impl Strides {
    fn at(g: &Net, r: [Bit; N + 1], w: Row) -> Self {
        Self {
            inside: choose(g, r, w),
            outside: choose(g, r, from_fn(|k| *w.get(k + 1).unwrap_or(&0))),
            skip: choose(g, r, from_fn(|k| inside(k) * w[k])),
        }
    }
    fn select(&self, g: &Net, grow: Bit) -> Addr {
        mux(g, grow, self.outside, self.inside)
    }
    // Capture the three strides for the first unused call slot only.
    fn capture(&mut self, g: &Net, en: Bit, x: Self) {
        for (dest, src) in [
            (&mut self.inside, x.inside),
            (&mut self.outside, x.outside),
            (&mut self.skip, x.skip),
        ] {
            for i in 0..B {
                dest[i] = g.xor(dest[i], g.and(en, src[i]));
            }
        }
    }
    fn descend(&self, g: &Net, z: Addr, width: usize) -> (Bit, Bit, V, Addr) {
        let (u, live) = g.arith(&z, &bits(1), true);
        let (v, ge) = g.arith(&u, &self.skip, true);
        let grow = g.and(live, ge);
        let stride = self.select(g, grow);
        let mut rem = mask(g, live, mux(g, ge, v, u));
        // Compute exactly six quotient bits, MSB first. For a legal node
        // the quotient is < 2^N and the selected stride is strictly positive.
        let mut q = [0; N];
        for i in (0..N).rev() {
            let (mut diff, take) = g.arith(&rem, &left(stride, i), true);
            diff[width..].fill(0);
            rem = mux(g, take, diff, rem);
            q[i] = g.and(live, take);
        }
        (live, grow, q, rem)
    }
    fn child(&self, g: &Net, z: Addr, grow: Bit, digit: V) -> Addr {
        let stride = self.select(g, grow);
        let mut out = g.arith(&z, &bits(1), false).0;
        out = g.arith(&out, &mask(g, grow, self.skip), false).0;
        for (i, b) in digit.into_iter().enumerate() {
            out = g.arith(&out, &mask(g, b, left(stride, i)), false).0;
        }
        out
    }
}
pub fn lower() -> Net {
    let g = Net::new();
    let code: Addr = g.input("code");
    let fresh: V = g.input("actor");
    let [undo] = g.input("undo");
    let table = sizes();
    let valid = g.not(g.arith(&code, &bits(table[H][0]), true).1);
    let mut frame = Frame::root(fresh);
    let mut append = Strides {
        inside: [0; B],
        outside: [0; B],
        skip: [0; B],
    };
    let mut prev = 1;
    let mut z = code;
    let mut last = [0; N];
    let mut last_rem = [0; B];
    let mut depth = [0; 4];
    let mut sides = vec![];
    let mut digits = vec![];
    let mut letters = vec![];
    let mut residuals = vec![];
    for h in (1..=H).rev() {
        let w = Strides::at(&g, frame.rank, table[h - 1]);
        let width = (u64::BITS - table[h].iter().max().unwrap().leading_zeros()) as usize;
        let (live, grow, digit, rem) = w.descend(&g, z, width);
        let (next, a) = frame.advance(&g, live, grow, digit);
        append.capture(&g, g.and(prev, g.not(live)), w);
        sides.push(grow);
        digits.extend(digit);
        letters.extend(mask(&g, live, a));
        residuals.extend(z);
        depth = mux(&g, live, bits((H + 1 - h) as u64), depth);
        last = mux(&g, live, a, last);
        last_rem = mux(&g, live, z, last_rem);
        frame = next;
        prev = live;
        z = rem;
    }
    let (hit, grow, digit) = frame.encode(&g);
    let add = append.child(&g, code, grow, digit);
    let remove = g.arith(&code, &last_rem, true).0;
    let can_add = g.and(g.not(prev), hit);
    let can_remove = g.and(g.any(&code), g.not(g.any(&fresh)));
    let ok = g.all(&[valid, g.not(g.any(&z)), g.sel(undo, can_remove, can_add)]);
    g.output("valid", &[ok]);
    g.output("outcode", &mux(&g, undo, remove, add));
    g.output("outactor", &mux(&g, undo, last, fresh));
    // Read-only probes of the incoming record. No diagnostic is a live pin.
    g.output("depth", &depth);
    let rank = choose(&g, frame.rank, from_fn(|r| r as u64));
    g.output("rank", &rank[..3]);
    g.output("shift", &frame.shift);
    g.output("mu", &frame.mu);
    g.output("basis", &frame.e.concat());
    g.output("side", &sides);
    g.output("digit", &digits);
    g.output("letter", &letters);
    g.output("rest", &residuals);
    g
}
