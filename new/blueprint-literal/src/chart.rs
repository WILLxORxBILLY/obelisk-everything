//! Rank-six pivot charts for Literal. Inputs and digits are little-endian.
//! Callers guard legality. Only the tests enumerate names.
use crate::{Bit, Net};
use std::array::from_fn;

pub type V = [Bit; 6];
type E = [Bit; 5];
type M = [Bit; 4];

fn partner(x: V) -> V {
    from_fn(|i| x[i ^ 1])
}
fn dot<const N: usize>(g: &Net, a: [Bit; N], b: [Bit; N]) -> Bit {
    (0..N).fold(0, |c, i| g.xor(c, g.and(a[i], b[i])))
}
pub fn hit(g: &Net, x: V, z: V) -> Bit {
    dot(g, partner(x), z)
}

/// before[i] = i < pivot. Last flag is false since row is nonzero.
struct Row<const N: usize> {
    row: [Bit; N],
    before: [Bit; N],
}
impl<const N: usize> Row<N> {
    fn new(g: &Net, row: [Bit; N]) -> Self {
        let mut none = 1;
        let before = from_fn(|i| {
            none = if i + 1 == N {
                0
            } else {
                g.and(none, g.not(row[i]))
            };
            none
        });
        Self { row, before }
    }

    fn pivot(&self, g: &Net) -> [Bit; N] {
        from_fn(|i| g.xor(self.before[i], if i == 0 { 1 } else { self.before[i - 1] }))
    }

    fn del<const K: usize>(&self, g: &Net, name: [Bit; N]) -> [Bit; K] {
        assert_eq!(K + 1, N);
        from_fn(|i| g.sel(self.before[i], name[i], name[i + 1]))
    }

    fn fill<const K: usize>(&self, g: &Net, d: [Bit; K], rhs: Bit) -> [Bit; N] {
        assert_eq!(K + 1, N);
        // Temporarily duplicate a neighbor into the missing column. Exactly
        // the pivot must flip if the resulting equation fails.
        let name = from_fn(|i| {
            if i == 0 {
                d[0]
            } else if i == K {
                d[K - 1]
            } else {
                g.sel(self.before[i], d[i], d[i - 1])
            }
        });
        let flip = g.xor(rhs, dot(g, self.row, name));
        let p = self.pivot(g);
        from_fn(|i| g.xor(name[i], g.and(flip, p[i])))
    }
}

/// Higher differing bits override lower ones.
fn compare<const N: usize>(g: &Net, a: [Bit; N], b: [Bit; N], equal: Bit) -> Bit {
    (0..N).fold(equal, |gt, i| g.sel(g.xor(a[i], b[i]), a[i], gt))
}

/// Add or subtract a single bit. For subtraction carry out iff the old bit
/// was zero and borrow was set, i.e. borrow AND the new bit.
fn step<const N: usize>(g: &Net, a: [Bit; N], mut flag: Bit, sub: bool) -> [Bit; N] {
    from_fn(|i| {
        let out = g.xor(a[i], flag);
        if i + 1 != N {
            flag = g.and(flag, if sub { out } else { a[i] });
        }
        out
    })
}

fn skip<const N: usize>(g: &Net, d: [Bit; N], hole: [Bit; N], live: Bit) -> [Bit; N] {
    step(g, d, g.and(live, compare(g, d, hole, 1)), false)
}

pub fn end_digit(g: &Net, x: V, z: V) -> E {
    let row = Row::new(g, partner(x));
    let raw: E = row.del(g, z);
    // For t=0 both 0 and x are holes. Every legal raw then exceeds 0.
    let holes = g.not(hit(g, x, z));
    let past_x = g.and(holes, compare(g, raw, row.del(g, x), 0));
    step(g, step(g, raw, holes, true), past_x, true)
}

pub fn end_name(g: &Net, x: V, t: Bit, d: E) -> V {
    let row = Row::new(g, partner(x));
    let holes = g.not(t);
    let raw = skip(g, step(g, d, holes, false), row.del(g, x), holes);
    row.fill(g, raw, t)
}

struct Pair {
    a: Row<6>,
    b: Row<5>,
    eliminate: Bit,
    hx: M,
    hz: M,
}
impl Pair {
    fn new(g: &Net, x: V, z: V) -> Self {
        let a = Row::new(g, partner(x));
        let s = partner(z);
        let eliminate = dot(g, a.pivot(g), s);
        // Eliminate the first pivot and delete that column in one pass.
        // Removing the next pivot in this shortened row leaves the same
        // ordered free columns as removing both original pivots high first.
        let reduced: V = from_fn(|i| g.xor(s[i], g.and(eliminate, a.row[i])));
        let b = Row::new(g, a.del(g, reduced));
        let hx = b.del(g, a.del(g, x));
        let hz = b.del(g, a.del(g, z));
        Self {
            a,
            b,
            eliminate,
            hx,
            hz,
        }
    }
}

// Zero, x and z solve the two equations at (0,0), (0,t), (t,0).
fn holes(g: &Net, t: Bit, u: Bit, v: Bit) -> [Bit; 3] {
    let a = g.not(u);
    let b = g.not(v);
    [g.and(a, b), g.and(a, g.xor(b, t)), g.and(g.xor(a, t), b)]
}

pub fn mid_digit(g: &Net, x: V, z: V, y: V) -> M {
    let pair = Pair::new(g, x, z);
    let raw: M = pair.b.del(g, pair.a.del(g, y));
    let [zero, a, b] = holes(g, hit(g, x, z), hit(g, x, y), hit(g, y, z));
    let past_x = g.and(a, compare(g, raw, pair.hx, 0));
    let past_z = g.and(b, compare(g, raw, pair.hz, 0));
    let d = step(g, raw, zero, true);
    step(g, step(g, d, past_x, true), past_z, true)
}

pub fn mid_name(g: &Net, x: V, z: V, u: Bit, v: Bit, d: M) -> V {
    let pair = Pair::new(g, x, z);
    let t = hit(g, x, z);
    let [zero, a, b] = holes(g, t, u, v);
    // At t=1 at most one named hole is live. At t=0 the two
    // eligibility bits coincide so sorting needs no flag exchange.
    let swap = g.and(g.not(t), compare(g, pair.hx, pair.hz, 0));
    let mask: M = from_fn(|i| g.and(swap, g.xor(pair.hx[i], pair.hz[i])));
    let lo = from_fn(|i| g.xor(pair.hx[i], mask[i]));
    let hi = from_fn(|i| g.xor(pair.hz[i], mask[i]));
    let raw = skip(g, skip(g, step(g, d, zero, false), lo, a), hi, b);
    let rhs = g.xor(v, g.and(pair.eliminate, u));
    pair.a.fill(g, pair.b.fill(g, raw, rhs), u)
}

#[cfg(test)]
mod tests {
    use super::*;

    fn row(x: usize) -> usize {
        ((x & 21) << 1) | ((x & 42) >> 1)
    }
    fn b(x: usize, z: usize) -> usize {
        (row(x) & z).count_ones() as usize % 2
    }
    fn first(r: usize) -> usize {
        1 << r.trailing_zeros()
    }
    fn read(v: &[u64], lane: usize) -> usize {
        v.iter()
            .enumerate()
            .map(|(i, w)| (((w >> lane) & 1) as usize) << i)
            .sum()
    }
    fn broadcast(x: usize) -> [u64; 6] {
        from_fn(|i| 0_u64.wrapping_sub(((x >> i) & 1) as u64))
    }
    fn sweep() -> [u64; 6] {
        from_fn(|i| (0..64).fold(0, |w, y| w | (((y >> i) & 1_u64) << y)))
    }

    // Independent reference order: sort all allowed names by the original
    // integer with pivot positions masked out. Gaps preserve ordering, so
    // the ordinal must agree with the compact Literal digit without any
    // reference-side deletion, hole count or pivot reconstruction.
    #[test]
    fn endpoints() {
        let g = Net::new();
        let x = g.input("x");
        let z = g.input("z");
        let t = hit(&g, x, z);
        let d = end_digit(&g, x, z);
        let result = end_name(&g, x, t, d);
        g.output("t", &[t]);
        g.output("digit", &d);
        g.output("back", &result);
        let mut total = 0;
        for x in 1..64 {
            let p = first(row(x));
            let out = g.eval(&[broadcast(x), sweep()].concat());
            for t in 0..2 {
                let mut names: Vec<_> = (1..64).filter(|&z| z != x && b(x, z) == t).collect();
                names.sort_unstable_by_key(|z| z & !p);
                assert_eq!(names.len(), 30 + 2 * t);
                for (d, z) in names.into_iter().enumerate() {
                    assert_eq!(read(&out[..1], z), t);
                    assert_eq!(read(&out[1..6], z), d);
                    assert_eq!(read(&out[6..], z), z);
                    total += 1;
                }
            }
        }
        assert_eq!(total, 3906);
    }

    #[test]
    fn middles() {
        let g = Net::new();
        let x = g.input("x");
        let z = g.input("z");
        let y = g.input("y");
        let u = hit(&g, x, y);
        let v = hit(&g, y, z);
        let d = mid_digit(&g, x, z, y);
        let result = mid_name(&g, x, z, u, v, d);
        g.output("digit", &d);
        g.output("back", &result);
        let mut total = 0;
        for x in 1..64 {
            let a = row(x);
            let p = first(a);
            for z in (1..64).filter(|z| *z != x) {
                let s = row(z);
                let q = first(if s & p == 0 { s } else { s ^ a });
                let t = b(x, z);
                let out = g.eval(&[broadcast(x), broadcast(z), sweep()].concat());
                for u in 0..2 {
                    for v in 0..2 {
                        let mut names: Vec<_> = (1..64)
                            .filter(|&y| y != x && y != z && b(x, y) == u && b(y, z) == v)
                            .collect();
                        names.sort_unstable_by_key(|y| y & !(p | q));
                        let excluded = [(0, 0), (0, t), (t, 0)]
                            .iter()
                            .filter(|&&r| r == (u, v))
                            .count();
                        assert_eq!(names.len(), 16 - excluded);
                        for (d, y) in names.into_iter().enumerate() {
                            assert_eq!(read(&out[..4], y), d, "digit for {x} {y} {z}");
                            assert_eq!(read(&out[4..], y), y, "inverse for {x} {z} {u} {v} {d}");
                            total += 1;
                        }
                    }
                }
            }
        }
        assert_eq!(total, 238266);
    }
}
