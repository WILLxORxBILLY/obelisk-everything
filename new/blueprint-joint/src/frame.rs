//! Coordinate frame rebuilt from the packet at the start of each operation.
//! All choices depending on the packet or the proposed actor are gate wires.
use crate::{Bit, Net};
use std::array::from_fn;

pub type V = [Bit; 6];

#[derive(Clone, Copy)]
pub struct Frame {
    /// Invertible ambient columns. Columns below rank span the past actors.
    pub e: [V; 6],
    /// Current hit functional on that span, padded with zero.
    pub mu: V,
    /// Proposed actor expressed in e. Pop may set this to zero.
    pub b: V,
    /// One hot, including the full rank case.
    pub rank: [Bit; 7],
    /// Ambient sum of the past actors.
    pub shift: V,
}

fn dot(g: &Net, x: V, y: V) -> Bit {
    let z: V = from_fn(|i| g.and(x[i], y[i]));
    g.parity(&z)
}

fn ambient(g: &Net, e: &[V; 6], x: V) -> V {
    from_fn(|k| dot(g, x, e.map(|col| col[k])))
}

// Least set bit and its inclusive suffix mask. Both vanish for zero.
fn pivot(g: &Net, x: V) -> (V, V) {
    let mut seen = 0;
    let mut mask = [0; 6];
    let head = from_fn(|i| {
        let take = g.and(g.not(seen), x[i]);
        seen = g.xor(seen, take);
        mask[i] = seen;
        take
    });
    (head, mask)
}

impl Frame {
    pub fn root(fresh: V) -> Self {
        Self {
            e: from_fn(|i| from_fn(|k| usize::from(i == k))),
            mu: [0; 6],
            b: fresh,
            rank: [1, 0, 0, 0, 0, 0, 0],
            shift: [0; 6],
        }
    }

    // Binary 2^r and the mask for coordinates >= r, both truncated at six bits.
    fn tail(&self, g: &Net) -> (V, V) {
        let offset: V = from_fn(|i| self.rank[i]);
        let mut seen = 0;
        let mask = from_fn(|i| {
            seen = g.xor(seen, offset[i]);
            seen
        });
        (offset, mask)
    }

    /// Return allowed, outside and zero-based digit within the chosen class.
    pub fn encode(&self, g: &Net) -> (Bit, Bit, V) {
        let (offset, tail) = self.tail(g);
        let high: V = from_fn(|i| g.and(tail[i], self.b[i]));
        let outside = g.any(&high);
        let allowed = g.or(outside, dot(g, self.mu, self.b));
        let (ext, _) = g.arith(&self.b, &offset, true);
        // On the hit hyperplane the first nonzero mu coordinate is redundant.
        let (_, mask) = pivot(g, self.mu);
        let digit = from_fn(|i| {
            let next = self.b.get(i + 1).copied().unwrap_or(0);
            g.sel(outside, ext[i], g.sel(mask[i], next, self.b[i]))
        });
        (allowed, outside, digit)
    }

    /// Decode a valid digit. Inactive steps hold all wires and yield actor zero.
    pub fn advance(&self, g: &Net, live: Bit, outside: Bit, digit: V) -> (Self, V) {
        let (offset, tail) = self.tail(g);
        let (ext, _) = g.arith(&digit, &offset, false);
        let (head, mask) = pivot(g, self.mu);
        // Insert an arbitrary bit at the pivot, then toggle it iff mu misses.
        let t = from_fn(|i| g.sel(mask[i], digit[i.saturating_sub(1)], digit[i]));
        let miss = g.not(dot(g, self.mu, t));
        let c = from_fn(|i| {
            let hit = g.xor(t[i], g.and(miss, head[i]));
            g.sel(outside, ext[i], hit)
        });
        let actor = ambient(g, &self.e, c).map(|x| g.and(live, x));
        let shift = from_fn(|i| g.xor(self.shift[i], actor[i]));

        let grow = g.and(live, outside);
        let append = offset.map(|x| g.and(grow, x));
        let rank = from_fn(|i| {
            let from = if i == 0 { 0 } else { append[i - 1] };
            let to = append.get(i).copied().unwrap_or(0);
            g.xor(self.rank[i], g.xor(from, to))
        });
        // At old columns the functional changes by B(-,actor).
        // On a new column it takes value one by the hit and alternation.
        let dual = from_fn(|i| actor[i ^ 1]);
        let mu = from_fn(|i| {
            let toggle = g.and(g.not(tail[i]), dot(g, self.e[i], dual));
            g.xor(self.mu[i], g.xor(toggle, append[i]))
        });

        // Outside only: replace column j (first high 1) by actor, then swap j,r.
        // The append mask has priority if j = r.
        let high = from_fn(|i| g.and(tail[i], c[i]));
        let pick = pivot(g, high).0.map(|x| g.and(grow, x));
        let old_r = ambient(g, &self.e, append);
        let e = from_fn(|i| {
            from_fn(|k| {
                let moved = g.sel(pick[i], old_r[k], self.e[i][k]);
                g.sel(append[i], actor[k], moved)
            })
        });

        // Transport the proposed input through the inverse column operation.
        // For i != j, b_i becomes b_i + b_j*c_i. The old b_j goes to r.
        let bj = dot(g, pick, self.b);
        let adjusted = from_fn(|i| g.xor(self.b[i], g.and(bj, c[i])));
        let moved_r = dot(g, append, adjusted);
        let b = from_fn(|i| g.sel(append[i], bj, g.sel(pick[i], moved_r, adjusted[i])));
        (
            Self {
                e,
                mu,
                b,
                rank,
                shift,
            },
            actor,
        )
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    // Symbolic gate test. b is an independent spectator transported through
    // the frame change, never a copy of the actor being encoded.
    fn net() -> Net {
        let g = Net::new();
        let f = Frame {
            e: from_fn(|i| g.input(&format!("col{i}x"))),
            rank: g.input("rank"),
            mu: g.input("mu"),
            shift: g.input("shift"),
            b: g.input("spectator"),
        };
        let proposed = Frame {
            b: g.input("coeff"),
            ..f
        };
        let (ok, outside, digit) = proposed.encode(&g);
        let (u, actor) = f.advance(&g, ok, outside, digit);
        g.output("flag", &[ok, outside]);
        g.output("digit", &digit);
        g.output("actor", &actor);
        g.output("rankOut", &u.rank);
        g.output("muOut", &u.mu);
        g.output("shiftOut", &u.shift);
        g.output("spectatorOut", &u.b);
        for (i, col) in u.e.iter().enumerate() {
            g.output(&format!("new{i}x"), col);
        }
        g
    }

    fn value(cols: V, c: usize) -> usize {
        cols.into_iter()
            .enumerate()
            .fold(0, |y, (i, col)| y ^ (col * ((c >> i) & 1)))
    }

    // Bit set of actual nonzero ambient targets satisfying the current tests.
    fn targets(cols: V, r: usize, mu: usize) -> u64 {
        let mut out = 0;
        for y in 1..64 {
            let dual = ((y & 21) << 1) | ((y & 42) >> 1);
            if (0..r).all(|i| (dual & cols[i]).count_ones() as usize % 2 == (mu >> i) & 1) {
                out |= 1u64 << y;
            }
        }
        out
    }

    fn check(g: &Net, e: V, r: usize, mu: usize, spectator: usize) {
        let shift = value(e, (1 << r) - 1);
        let mut pins = vec![];
        let mut add = |x: usize, n| {
            pins.extend((0..n).map(|i: usize| 0u64.wrapping_sub(((x >> i) & 1) as u64)))
        };
        for col in e {
            add(col, 6);
        }
        add(1 << r, 7);
        for x in [mu, shift, spectator] {
            add(x, 6);
        }
        // Exercise every ambient letter, including zero, simultaneously.
        pins.extend((0..6).map(|i| (0..64u64).fold(0, |m, c| m | (((c >> i) & 1) << c))));
        let out = g.eval(&pins);
        let current = targets(e, r, mu);
        let mut used = [0u64; 2];
        for c in 0..64usize {
            let mut it = out.iter();
            let mut take = |n| {
                it.by_ref()
                    .take(n)
                    .enumerate()
                    .fold(0, |x, (i, word)| x | ((((word >> c) & 1) as usize) << i))
            };
            let ok = take(1);
            let side = take(1);
            let digit = take(6);
            let actor = take(6);
            let rank_bit = take(7);
            let next_mu = take(6);
            let next_shift = take(6);
            let next_b = take(6);
            let next_e = from_fn(|_| take(6));
            assert!(it.next().is_none());
            let candidate = value(e, c);
            let mut image = 0;
            for y in 1..64 {
                let dual = ((y & 21) << 1) | ((y & 42) >> 1);
                if current >> y & 1 == 1 && (dual & candidate).count_ones() % 2 == 1 {
                    image |= 1u64 << (y ^ candidate);
                }
            }
            assert_eq!(ok, usize::from(image != 0));
            assert_eq!(side, usize::from(c >= (1 << r)));
            assert_eq!(actor, candidate * ok);
            assert_eq!(next_shift, shift ^ actor);
            assert_eq!(value(next_e, next_b), value(e, spectator));
            let rank = r + side;
            assert_eq!(rank_bit, 1 << rank);
            assert_eq!(next_mu >> rank, 0);
            if ok == 0 {
                assert_eq!((next_e, next_b, next_mu), (e, spectator, mu));
                continue;
            }
            assert_eq!(used[side] & (1u64 << digit), 0);
            used[side] |= 1u64 << digit;
            assert_eq!(targets(next_e, rank, next_mu), image);
            let mut expected = e;
            if side == 1 {
                let j = r + (c >> r).trailing_zeros() as usize;
                expected[j] = candidate;
                expected.swap(j, r);
                assert_eq!(digit, c - (1 << r));
            } else {
                let low = (1 << mu.trailing_zeros()) - 1;
                assert_eq!(digit, (c & low) | ((c >> 1) & !low));
            }
            assert_eq!(next_e, expected);
        }
        assert_eq!(
            used,
            [(1u64 << ((1 << r) / 2)) - 1, (1u64 << (64 - (1 << r))) - 1]
        );
    }

    #[test]
    fn every_rank_functional_and_letter() {
        let g = net();
        let id = from_fn(|i| 1usize << i);
        // A second, nonsymplectic basis formed by elementary operations.
        let mut dense = id;
        for j in 0..11 {
            dense[j % 6] ^= dense[(j + 5) % 6];
        }
        for e in [id, dense] {
            for r in 0..=6 {
                for mu in usize::from(r > 0)..(1 << r) {
                    for b in [0, 1, 2, 4, 8, 16, 32, 63] {
                        check(&g, e, r, mu, b);
                    }
                }
            }
        }
    }
}
