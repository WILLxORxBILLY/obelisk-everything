//! Ordered binary tree shapes, with the leaf count encoded by the shape itself.
//! Tag 0 is the empty load. Only positive sizes enter a proper join.
//! At each total size order by left size, then left rank, then right rank.
//! The compiler visits size pairs only. It never builds a list of trees.
use crate::{Bit, Net};
use std::array::from_fn;

const H: usize = 10;
const W: usize = 13;
pub type Shape = [Bit; W];
/// Exactly one high bit for a valid tag, all zero for padding.
pub type Len = [Bit; H + 1];

const fn catalog() -> ([usize; H + 1], [usize; H + 2]) {
    let mut count = [0; H + 1];
    count[0] = 1;
    count[1] = 1;
    let mut base = [0; H + 2];
    let mut n = 0;
    while n <= H {
        let mut i = 1;
        while i < n {
            count[n] += count[i] * count[n - i];
            i += 1;
        }
        base[n + 1] = base[n] + count[n];
        n += 1;
    }
    assert!(base[H + 1] < 1 << W);
    (count, base)
}

const COUNT: [usize; H + 1] = catalog().0;
const BASE: [usize; H + 2] = catalog().1;

// Carry from x + complement(k) + 1. Public threshold bits specialize each gate.
fn at_least(g: &Net, x: Shape, k: usize) -> Bit {
    debug_assert!(k < 1 << W);
    x.into_iter().enumerate().fold(1, |c, (i, bit)| {
        if k >> i & 1 == 0 {
            g.or(bit, c)
        } else {
            g.and(bit, c)
        }
    })
}

pub fn length(g: &Net, x: Shape) -> Len {
    let ge = BASE.map(|b| at_least(g, x, b));
    from_fn(|i| g.xor(ge[i], ge[i + 1]))
}

struct Parameters {
    start: Shape,
    left: Shape,
    right: Shape,
    radix: Shape,
}

// XOR is safe because the enabled terms are mutually exclusive.
// The only compile-time constants are determined by the two subtree sizes.
fn parameters(g: &Net, active: impl Fn(usize, usize, usize, usize) -> Bit) -> Parameters {
    let mut result = Parameters {
        start: [0; W],
        left: [0; W],
        right: [0; W],
        radix: [0; W],
    };
    for n in 2..=H {
        let mut start = BASE[n];
        for i in 1..n {
            let j = n - i;
            let end = start + COUNT[i] * COUNT[j];
            let enabled = active(i, j, start, end);
            for (bus, k) in [
                (&mut result.start, start),
                (&mut result.left, BASE[i]),
                (&mut result.right, BASE[j]),
                (&mut result.radix, COUNT[j]),
            ] {
                for (t, wire) in bus.iter_mut().enumerate() {
                    if k >> t & 1 != 0 {
                        *wire = g.xor(*wire, enabled);
                    }
                }
            }
            start = end;
        }
        debug_assert_eq!(start, BASE[n + 1]);
    }
    result
}

/// The enclosing circuit checks both tags, positivity and the total horizon.
/// For valid pairs this computes start + (l - base_i) * count_j + (r - base_j).
pub fn join(g: &Net, l: Shape, r: Shape) -> Shape {
    let (a, b) = (length(g, l), length(g, r));
    let p = parameters(g, |i, j, _, _| g.and(a[i], b[j]));
    let x = g.arith(&l, &p.left, true).0;
    let y = g.arith(&r, &p.right, true).0;
    let mut code = g.arith(&p.start, &y, false).0;
    for (i, k) in p.radix.into_iter().enumerate() {
        let term = from_fn(|t| if t >= i { g.and(k, x[t - i]) } else { 0 });
        code = g.arith(&code, &term, false).0;
    }
    code
}

/// The enclosing circuit checks validity and that the input has at least two leaves.
/// Only the parent tag enters this decoder. In particular no cut is supplied.
pub fn split(g: &Net, s: Shape) -> (Shape, Shape) {
    let p = parameters(g, |_, _, lo, hi| {
        g.xor(at_least(g, s, lo), at_least(g, s, hi))
    });
    let z = g.arith(&s, &p.start, true).0;
    let mut q = [0; W];
    let mut rem = [0; W];
    // Long division, MSB first. Each trial is bounded by the input prefix,
    // hence fits W bits. Every chosen remainder is below the positive radix.
    for i in (0..W).rev() {
        let trial = from_fn(|t| if t == 0 { z[i] } else { rem[t - 1] });
        let (diff, take) = g.arith(&trial, &p.radix, true);
        q[i] = take;
        rem = from_fn(|t| g.sel(take, diff[t], trial[t]));
    }
    (
        g.arith(&q, &p.left, false).0,
        g.arith(&rem, &p.right, false).0,
    )
}

#[cfg(test)]
mod tests {
    use super::*;

    fn bits(n: usize, k: usize) -> Vec<u64> {
        // Sixty-four successive integers in parallel.
        (0..k)
            .map(|b| (0..64).fold(0, |v, i| v | ((((n + i) >> b) & 1) as u64) << i))
            .collect()
    }

    fn read(x: &[u64], i: usize) -> usize {
        x.iter()
            .enumerate()
            .fold(0, |v, (k, &b)| v | (((b >> i) & 1) as usize) << k)
    }

    #[test]
    fn shape_all_codes_and_ordered_pairs() {
        let g = Net::new();
        let s = g.input("tag");
        let n = length(&g, s);
        let (l, r) = split(&g, s);
        let parent = join(&g, l, r);
        g.output("length", &n);
        g.output("left", &l);
        g.output("right", &r);
        g.output("parent", &parent);
        // Independent Catalan totals through 10 leaves, including empty.
        let boundaries = [0, 1, 2, 3, 5, 10, 24, 66, 198, 627, 2057, 6919];
        let mut total = 0;
        let mut left_size = 1;
        let mut left = 1;
        let mut right = 1;
        let mut pairs = 0;
        for start in (0..8192).step_by(64) {
            let out = g.eval(&bits(start, W));
            for lane in 0..64 {
                let tag = start + lane;
                let (size, tail) = out.split_at(H + 1);
                let (a, tail) = tail.split_at(W);
                let (b, c) = tail.split_at(W);
                if tag >= 6919 {
                    assert_eq!(read(size, lane), 0);
                    continue;
                }
                if tag == boundaries[total + 1] {
                    total += 1;
                    left_size = 1;
                    left = 1;
                    right = boundaries[total - 1];
                }
                assert_eq!(read(size, lane), 1 << total);
                if total < 2 {
                    continue;
                }
                assert_eq!(
                    (read(a, lane), read(b, lane), read(c, lane)),
                    (left, right, tag)
                );
                pairs += 1;
                let right_size = total - left_size;
                right += 1;
                if right == boundaries[right_size + 1] {
                    left += 1;
                    right = boundaries[right_size];
                    if left == boundaries[left_size + 1] {
                        left_size += 1;
                        left = boundaries[left_size];
                        right = boundaries[total - left_size];
                    }
                }
            }
        }
        assert_eq!(pairs, 6917);
        println!(
            "8192 tags including 1273 padding, 6917 legal ordered pairs, both inverse directions"
        );
    }
}
