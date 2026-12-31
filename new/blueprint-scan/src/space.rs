//! Boolean wiring of the six-dimensional effect. All choices below depend on
//! gate values, except iteration counts and tap indices fixed by dimension.
//! The scan uses exactly the ordered paired basis of Report 07.

use crate::{Bit, Net};
use std::array::from_fn;

type Vec6 = [Bit; 6];
type Row = [Bit; 7];

/// Low-pivot RREF of equations B(start, actor)=rhs, zero rows last.
/// The shift is an ambient vector, not an index in a basis table.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Record {
    pub rows: [Row; 6],
    pub shift: Vec6,
}

pub struct Geo {
    pub r: [Bit; 3],
    pub m: [Bit; 3],
    pub l: Vec6,
    pub d: Vec6,
    pub ok: Bit,
    u: Record,
    basis: [Row; 6],
    dual: [Vec6; 6],
}

fn lhs(r: Row) -> Vec6 {
    from_fn(|i| r[i])
}

fn dot(g: &Net, x: Vec6, y: Vec6) -> Bit {
    let terms: Vec6 = from_fn(|i| g.and(x[i], y[i]));
    g.parity(&terms)
}

fn swap_pairs(x: Vec6) -> Vec6 {
    from_fn(|i| x[i ^ 1])
}

fn form(g: &Net, x: Vec6, y: Vec6) -> Bit {
    dot(g, x, swap_pairs(y))
}

fn plus<const W: usize>(g: &Net, x: [Bit; W], y: [Bit; W]) -> [Bit; W] {
    from_fn(|i| g.xor(x[i], y[i]))
}

fn axpy<const W: usize>(g: &Net, x: [Bit; W], a: Bit, y: [Bit; W]) -> [Bit; W] {
    from_fn(|i| g.xor(x[i], g.and(a, y[i])))
}

fn combine<const W: usize>(g: &Net, coeffs: Vec6, vs: &[[Bit; W]; 6]) -> [Bit; W] {
    from_fn(|i| {
        let terms: Vec6 = from_fn(|k| g.and(coeffs[k], vs[k][i]));
        g.parity(&terms)
    })
}

// One-hot least set bit, or all zero.
fn head(g: &Net, x: Vec6) -> Vec6 {
    let mut seen = 0;
    from_fn(|i| {
        let b = g.and(x[i], g.not(seen));
        seen = g.xor(seen, b);
        b
    })
}

// Does row x have a pivot strictly below the pivot index of y?
// This predicate treats an empty y as having pivot index 6.
fn before(g: &Net, x: Vec6, y: Vec6) -> Bit {
    let mut answer = 0;
    for i in (0..6).rev() {
        answer = g.and(g.not(y[i]), g.or(x[i], answer));
    }
    answer
}

// Conditional transposition. Each bit uses one AND with a shared difference.
fn exchange<const W: usize>(g: &Net, pick: Bit, data: &mut [[Bit; W]], i: usize) {
    let d: [Bit; W] = from_fn(|k| g.and(pick, g.xor(data[i][k], data[i + 1][k])));
    data[i] = plus(g, data[i], d);
    data[i + 1] = plus(g, data[i + 1], d);
}

// Stable extraction of the row named by one-hot mask 'choice'. The natural
// order of all other rows must survive for the next lexicographic pivot pair.
fn extract(g: &Net, v: &mut [Row; 6], f: &mut [Vec6; 6], lo: usize, choice: Vec6) {
    let mut move_left = 0;
    for i in (lo + 1..6).rev() {
        move_left = g.xor(move_left, choice[i]);
        exchange(g, move_left, v, i - 1);
        exchange(g, move_left, f, i - 1);
    }
}

// Return basis, coordinate functionals, and occupied hyperbolic pair flags.
fn split(g: &Net, mut v: [Row; 6], mut f: [Vec6; 6]) -> ([Row; 6], [Vec6; 6], [Bit; 3]) {
    let mut pairs = [0; 3];
    for (p, active) in pairs.iter_mut().enumerate() {
        let lo = 2 * p;
        let mut left = [0; 6];
        let mut right = [0; 6];
        let mut found = 0;
        for i in lo..6 {
            for j in i + 1..6 {
                let hit = form(g, lhs(v[i]), lhs(v[j]));
                let take = g.and(hit, g.not(found));
                found = g.xor(found, take);
                left[i] = g.xor(left[i], take);
                right[j] = g.xor(right[j], take);
            }
        }
        *active = found;
        extract(g, &mut v, &mut f, lo, left);
        // The selected right index is strictly after the selected left index.
        // The first stable extraction therefore left it in place.
        extract(g, &mut v, &mut f, lo + 1, right);
        let (x, y) = (v[lo], v[lo + 1]);
        // In a paired basis the coordinate dual of x is B(-,y). If there is
        // no pair here, the remaining vectors already form the radical. Each
        // projected survivor has retained its old coefficient functional,
        // since only removed pair vectors were added to it.
        f[lo] = from_fn(|k| g.sel(found, y[k ^ 1], f[lo][k]));
        f[lo + 1] = from_fn(|k| g.sel(found, x[k ^ 1], f[lo + 1][k]));
        for t in &mut v[lo + 2..] {
            let dx = form(g, lhs(*t), lhs(y));
            let dy = form(g, lhs(*t), lhs(x));
            // With no pair both products are zero.
            *t = axpy(g, axpy(g, *t, dx, x), dy, y);
        }
    }
    (v, f, pairs)
}

/// Validate the effect record and expose the local coordinates to the scan.
/// Multiplicity at the requested duration is a separate check by the caller.
pub fn analyze(g: &Net, u: &Record) -> Geo {
    let piv = u.rows.map(|row| head(g, lhs(row)));
    let live = u.rows.map(|row| g.any(&row[..6]));
    let mut bad = Vec::new();
    for (i, row) in u.rows.iter().enumerate() {
        bad.push(g.and(g.not(live[i]), row[6]));
        if i != 0 {
            bad.push(g.and(live[i], g.not(before(g, lhs(u.rows[i - 1]), lhs(*row)))));
        }
        for (j, &p) in piv.iter().enumerate() {
            if i != j {
                bad.push(dot(g, lhs(*row), p));
            }
        }
    }
    // Convert unary dimensions to little-endian binary. In a prefix of
    // ones, parity of every 2^k-th entry is bit k of its length.
    let r = [
        g.parity(&live),
        g.parity(&[live[1], live[3], live[5]]),
        live[3],
    ];
    let (basis, dual, pairs) = split(g, u.rows, piv);
    let m = [0, g.parity(&pairs), pairs[1]];
    let l = basis.map(|row| row[6]);
    let d = dual.map(|q| dot(g, q, u.shift));
    let ambient = lhs(combine(g, d, &basis));
    bad.push(g.not(g.eq(&ambient, &u.shift)));
    let mu: Vec6 = from_fn(|i| g.xor(l[i], g.and(pairs[i / 2], d[i ^ 1])));
    bad.push(g.and(live[0], g.not(g.and(g.any(&l), g.any(&mu)))));
    Geo {
        r,
        m,
        l,
        d,
        ok: g.not(g.any(&bad)),
        u: *u,
        basis,
        dual,
    }
}

/// Insert one hit equation. Reduce its lhs against existing pivots, then
/// eliminate the fresh pivot from other rows and merge the one sorted row.
/// A zero residual with nonzero rhs is precisely an inconsistent extension.
pub fn push(g: &Net, u: &Record, a: Vec6) -> (Record, Bit) {
    let coeff = u.rows.map(|row| dot(g, head(g, lhs(row)), a));
    let rhs = g.not(form(g, u.shift, a));
    let ext: Row = from_fn(|i| if i == 6 { rhs } else { a[i] });
    let rem = plus(g, ext, combine(g, coeff, &u.rows));
    let pivot = head(g, lhs(rem));
    let ok = g.and(g.any(&a), g.or(g.any(&pivot), g.not(rem[6])));
    let mut merged: [Row; 7] = from_fn(|i| {
        if i == 6 {
            rem
        } else {
            let t = u.rows[i];
            axpy(g, t, dot(g, lhs(t), pivot), rem)
        }
    });
    for i in (0..6).rev() {
        exchange(g, before(g, lhs(rem), lhs(u.rows[i])), &mut merged, i);
    }
    (
        Record {
            rows: from_fn(|i| merged[i]),
            shift: plus(g, u.shift, a),
        },
        ok,
    )
}

/// Return the actual actor and predecessor hyperplane in the target frame.
pub fn label(g: &Net, old: &Record, new: &Geo, a: Vec6) -> (Vec6, Vec6) {
    let actor = new.dual.map(|q| dot(g, q, a));
    // Insertion either leaves the span fixed or introduces exactly one
    // new pivot. Reading the new pivot *after* eliminating all old rows
    // annihilates the predecessor span and sends a fresh actor to one.
    let p = old.rows.map(|t| head(g, lhs(t)));
    let q = new.u.rows.map(|t| head(g, lhs(t)));
    let fresh = plus(g, combine(g, [1; 6], &p), combine(g, [1; 6], &q));
    let rhs = old.rows.map(|t| dot(g, lhs(t), fresh));
    let functional = plus(g, fresh, combine(g, rhs, &p));
    let nu = new.basis.map(|t| dot(g, lhs(t), functional));
    (actor, nu)
}

/// Undo from the selected local symbol, without a prior actor input.
/// The scan ensures a legal (a,nu), including (1,1) at the first step.
pub fn pop(g: &Net, new: &Geo, a: Vec6, nu: Vec6) -> (Record, Vec6) {
    let actor = lhs(combine(g, a, &new.basis));
    let functional = combine(g, nu, &new.dual);
    let hits = new.u.rows.map(|row| dot(g, lhs(row), functional));
    // Drop the LAST row evaluating to one. Adding that row to earlier
    // hit rows preserves every surviving pivot and its reduced column.
    // A zero functional drops no row.
    let mut drop = [0; 6];
    let mut seen = 0;
    for i in (0..6).rev() {
        drop[i] = g.and(hits[i], g.not(seen));
        seen = g.xor(seen, drop[i]);
    }
    let removed = combine(g, drop, &new.u.rows);
    let mut rows: [Row; 6] = from_fn(|i| axpy(g, new.u.rows[i], hits[i], removed));
    let mut slide = 0;
    for i in 0..5 {
        slide = g.xor(slide, drop[i]);
        rows[i] = from_fn(|j| g.sel(slide, rows[i + 1][j], rows[i][j]));
    }
    rows[5] = rows[5].map(|v| g.and(v, g.not(seen)));
    (
        Record {
            rows,
            shift: plus(g, new.u.shift, actor),
        },
        actor,
    )
}

// Optional boundary codec. For n unread columns after k pivots let F(n,k)
// count suffixes of canonical RREF forms with one RHS and one shift bit
// per pivot, before the two endpoint guards. The next column is free on
// k rows or is the next pivot. Therefore
// F(0,k)=1, F(n,k) = 2^k F(n-1,k) + 4 F(n-1,k+1).
// Keep column payload in the low bits of each part of this disjoint union.
// Decoding only needs comparison, subtraction and shifts. No list of
// effects, histories or predecessor intervals appears in this codec.
// At six columns F(6,0)=335213. Already 283752 effects occur at time
// ten, hence the 19-bit independent effect field is optimal there.
pub type Packed = [Bit; 19];
fn sizes() -> [[usize; 7]; 7] {
    let mut f = [[1; 7]; 7];
    for n in 1..=6 {
        for k in 0..=6 - n {
            f[n][k] = (f[n - 1][k] << k) + 4 * f[n - 1][k + 1];
        }
    }
    assert_eq!(f[6][0], 335213);
    f
}
fn choices(g: &Net, n: usize, live: Vec6, f: &[[usize; 7]; 7]) -> ([Bit; 6], Packed) {
    let first: Vec6 = from_fn(|i| g.xor(if i == 0 { 1 } else { live[i - 1] }, live[i]));
    let boundary: Packed = from_fn(|b| {
        let terms: Vec6 = from_fn(|i| {
            if (f[n - 1][i] << i) >> b & 1 == 1 {
                first[i]
            } else {
                0
            }
        });
        g.parity(&terms)
    });
    (first, boundary)
}
fn shift_by_live(g: &Net, z: Packed, first: Vec6, up: bool) -> Packed {
    from_fn(|i| {
        let terms: Vec6 = from_fn(|k| {
            let j = if up { i.wrapping_sub(k) } else { i + k };
            g.and(first[k], z.get(j).copied().unwrap_or(0))
        });
        g.parity(&terms)
    })
}
/// Encode a valid RREF record. The source validates before use.
/// Count k already-live rows. A nonpivot column emits its k free bits.
/// A fresh pivot emits a right side and one coefficient of the shift.
pub fn pack_effect(g: &Net, u: &Record) -> Packed {
    let f = sizes();
    let h = u.rows.map(|row| head(g, lhs(row)));
    let mut z = [0; 19];
    for j in (0..6).rev() {
        let live = from_fn(|i| g.parity(&h[i][..j]));
        let (first, boundary) = choices(g, 6 - j, live, &f);
        let flag: Vec6 = from_fn(|i| h[i][j]);
        let is_pivot = g.parity(&flag);
        let lambda = dot(g, flag, u.rows.map(|row| row[6]));
        let bits = from_fn(|i| match i {
            0 => lambda,
            1 => u.shift[j],
            _ => z[i - 2],
        });
        let p = g.arith(&bits, &boundary, false).0;
        let mut nonpivot = shift_by_live(g, z, first, true);
        for (x, t) in nonpivot.iter_mut().zip(&u.rows) {
            *x = g.xor(*x, t[j]);
        }
        z = from_fn(|i| g.sel(is_pivot, p[i], nonpivot[i]));
    }
    z
}
/// Decode a 19-bit carrier, rejecting unused top codes. The resulting
/// RREF still undergoes shape and duration checks by analyze and scan.
pub fn unpack_effect(g: &Net, mut z: Packed) -> (Record, Bit) {
    let f = sizes();
    let limit: Packed = from_fn(|i| (f[6][0] >> i) & 1);
    let ok = g.not(g.arith(&z, &limit, true).1);
    let mut rows = [[0; 7]; 6];
    let mut live = [0; 6];
    let mut shift_coeff = [0; 6];
    for j in 0..6 {
        let (first, boundary) = choices(g, 6 - j, live, &f);
        let (p, is_pivot) = g.arith(&z, &boundary, true);
        let n = shift_by_live(g, z, first, false);
        for i in 0..6 {
            let e = g.and(first[i], is_pivot);
            rows[i][j] = g.sel(is_pivot, first[i], g.and(live[i], z[i]));
            rows[i][6] = g.xor(rows[i][6], g.and(e, p[0]));
            shift_coeff[i] = g.xor(shift_coeff[i], g.and(e, p[1]));
            live[i] = g.xor(live[i], e);
        }
        z = from_fn(|i| g.sel(is_pivot, p.get(i + 2).copied().unwrap_or(0), n[i]));
    }
    let shift = lhs(combine(g, shift_coeff, &rows));
    (Record { rows, shift }, ok)
}

#[cfg(test)]
mod tests {
    use super::*;

    fn bits<const N: usize>(x: usize) -> [Bit; N] {
        from_fn(|i| (x >> i) & 1)
    }

    fn pack<const N: usize>(x: [Bit; N]) -> usize {
        x.into_iter().rev().fold(0, |z, b| 2 * z + b)
    }

    // Independent integer pairing, retaining augmented equation bits in rows.
    fn b(x: usize, y: usize) -> usize {
        let d = ((x & 0b01_01_01) << 1) | ((x & 0b10_10_10) >> 1);
        ((d & y).count_ones() % 2) as usize
    }

    fn domain(u: &Record, masks: &[u64; 64]) -> u64 {
        u.rows.iter().fold(!1, |set, &row| {
            let x = pack(row);
            set & if x & 64 == 0 {
                !masks[x & 63]
            } else {
                masks[x & 63]
            }
        })
    }

    // Definition by ordered removal and projection. This also checks the
    // gate circuit's stable pair order rather than mere isometry.
    fn literal_basis(u: &Record) -> (Vec<usize>, usize) {
        let mut v: Vec<_> = u.rows.map(pack).into_iter().filter(|&x| x != 0).collect();
        let mut out = Vec::new();
        loop {
            let p = (0..v.len()).find_map(|i| {
                (i + 1..v.len())
                    .find(|&j| b(v[i], v[j]) == 1)
                    .map(|j| (i, j))
            });
            let Some((i, j)) = p else { break };
            let y = v.remove(j);
            let x = v.remove(i);
            out.extend([x, y]);
            for z in &mut v {
                *z ^= (b(*z, y) * x) ^ (b(*z, x) * y);
            }
        }
        let m = out.len();
        out.extend(v);
        (out, m)
    }

    // Assemble one symbolic circuit. For each record feed actors 0..63 in
    // parallel lanes. No branch accepts the concrete row or actor at build.
    fn build() -> Net {
        let g = Net::new();
        let u = Record {
            rows: from_fn(|i| g.input(&format!("old{i}row"))),
            shift: g.input("shift"),
        };
        let a = g.input("actor");
        let (next, ok) = push(&g, &u, a);
        let geo = analyze(&g, &next);
        let (actor, nu) = label(&g, &u, &geo, a);
        let (prior, letter) = pop(&g, &geo, actor, nu);
        let mut checks = vec![geo.ok, g.eq(&prior.shift, &u.shift), g.eq(&letter, &a)];
        for (x, y) in prior.rows.iter().zip(u.rows) {
            checks.push(g.eq(x, &y))
        }
        let original = analyze(&g, &u);
        g.output("guard", &[original.ok, ok, g.all(&checks)]);
        for (i, row) in next.rows.iter().enumerate() {
            g.output(&format!("new{i}row"), row)
        }
        g.output("next", &next.shift);
        g.output("r", &original.r);
        g.output("m", &original.m);
        g.output("l", &original.l);
        g.output("d", &original.d);
        for (i, row) in original.basis.iter().enumerate() {
            g.output(&format!("basis{i}row"), row);
            g.output(&format!("dual{i}row"), &original.dual[i]);
        }
        g
    }

    fn read<const N: usize>(outs: &mut &[u64], lane: usize) -> [Bit; N] {
        let (a, b) = outs.split_at(N);
        *outs = b;
        from_fn(|i| ((a[i] >> lane) & 1) as Bit)
    }

    fn verify(g: &Net, u: &Record, masks: &[u64; 64]) -> u32 {
        let mut wires: Vec<_> = u
            .rows
            .iter()
            .flatten()
            .chain(&u.shift)
            .map(|&b| if b == 0 { 0 } else { u64::MAX })
            .collect();
        for k in 0..6 {
            wires.push((0u64..64).fold(0, |z, a| z | (((a >> k) & 1) << a)));
        }
        let out = g.eval(&wires);
        let initial = domain(u, masks);
        let shift = pack(u.shift);
        assert_eq!(out[0], u64::MAX);
        assert_eq!(out[1] & !out[2], 0, "inverse or shape failed");
        let (target, mut v) = out[3..].split_at(48);
        for (a, &hits) in masks.iter().enumerate() {
            let allowed = initial & if b(shift, a) == 1 { !hits } else { hits };
            assert_eq!((out[1] >> a) & 1, u64::from(allowed != 0));
            if allowed == 0 {
                continue;
            }
            let mut dst = target;
            let next = Record {
                rows: from_fn(|_| read(&mut dst, a)),
                shift: read(&mut dst, a),
            };
            assert_eq!(domain(&next, masks), allowed);
            assert_eq!(pack(next.shift), shift ^ a);
        }
        // Check the basis once for this source record. This includes every
        // record the circuit could ever output on a valid transition.
        let (expected, m) = literal_basis(u);
        assert_eq!(pack(read::<3>(&mut v, 0)), expected.len());
        assert_eq!(pack(read::<3>(&mut v, 0)), m);
        let l: Vec6 = read(&mut v, 0);
        let d: Vec6 = read(&mut v, 0);
        let mut ambient = 0;
        for i in 0..6 {
            let row = expected.get(i).copied().unwrap_or_default();
            assert_eq!(pack(read::<7>(&mut v, 0)), row);
            let dual = pack(read::<6>(&mut v, 0));
            for (j, t) in expected.iter().enumerate() {
                assert_eq!((dual & t).count_ones() & 1, u32::from(i == j));
            }
            assert_eq!(l[i], row >> 6);
            ambient ^= (row & 63) * d[i];
        }
        assert_eq!(ambient, shift);
        assert!(v.is_empty());
        out[1].count_ones()
    }

    #[test]
    fn all_subspaces() {
        let g = build();
        let masks: [u64; 64] = from_fn(|a| (1..64).fold(0, |s, x| s | ((b(x, a) as u64) << x)));
        let (mut n, mut records, mut legal) = (0, 0, 0);
        for mask in 0usize..64 {
            let mut base = [0; 6];
            let mut free = Vec::new();
            for (i, k) in (0..6).filter(|k| mask >> k & 1 == 1).enumerate() {
                base[i] = 1 << k;
                for j in k + 1..6 {
                    if mask >> j & 1 == 0 {
                        free.push((i, j));
                    }
                }
            }
            let r = mask.count_ones() as usize;
            for choice in 0usize..1 << free.len() {
                n += 1;
                let mut rows = base;
                for (slot, &(i, j)) in free.iter().enumerate() {
                    rows[i] |= (choice >> slot & 1) << j;
                }
                // Enumerate the root or every functional and shift in
                // the span with both endpoint functionals nonzero.
                for ell in usize::from(r > 0)..1 << r {
                    let equations = from_fn(|i| bits(rows[i] | ((ell >> i & 1) << 6)));
                    for d in 0usize..1 << r {
                        let shift = rows
                            .iter()
                            .enumerate()
                            .fold(0, |z, (i, &t)| z ^ (t * (d >> i & 1)));
                        if r > 0
                            && rows
                                .iter()
                                .enumerate()
                                .all(|(i, &t)| b(shift, t) == ell >> i & 1)
                        {
                            continue;
                        }
                        let u = Record {
                            rows: equations,
                            shift: bits(shift),
                        };
                        records += 1;
                        legal += verify(&g, &u, &masks);
                    }
                }
            }
        }
        assert_eq!(
            (n, records, 64 * records, legal),
            (2825, 289486, 18527104, 15955065)
        );
    }

    #[test]
    fn reject_bad_records() {
        let g = Net::new();
        for (x, y, shift) in [
            (0, 0, 1),   // root with nonzero shift
            (64, 0, 0),  // contradiction at zero row
            (0, 65, 0),  // gap
            (65, 65, 0), // repeated pivot
            (66, 1, 0),  // pivot order
            (67, 2, 0),  // later pivot uncleared
            (1, 2, 0),   // zero initial functional
            (65, 2, 2),  // zero final functional
            (65, 0, 4),  // shift outside span
        ] {
            let u = Record {
                rows: [x, y, 0, 0, 0, 0].map(bits),
                shift: bits(shift),
            };
            assert_eq!(analyze(&g, &u).ok, 0);
        }
    }

    #[test]
    fn packed_exhaustive() {
        // Every valid index round-trips through the symbolic decoder and
        // encoder. Shape checks leave exactly the full rank-six population
        // plus the empty history. Time constraints are checked separately.
        let g = Net::new();
        let input = g.input("packed");
        let (u, ok) = unpack_effect(&g, input);
        let roundtrip = pack_effect(&g, &u);
        let shape = analyze(&g, &u);
        g.output("status", &[ok, g.eq(&input, &roundtrip), shape.ok]);
        let mut legal = 0;
        for j in (0usize..1 << 19).step_by(64) {
            let raw: [u64; 19] =
                from_fn(|i| (0..64).fold(0, |z, k| z | ((((j + k) >> i & 1) as u64) << k)));
            let v = g.eval(&raw);
            let expected = (0..64).fold(0, |z, k| z | (u64::from(j + k < 335213) << k));
            assert_eq!(v[0], expected);
            assert_eq!(v[1] & expected, expected);
            legal += (v[2] & expected).count_ones();
        }
        assert_eq!(legal, 289486)
    }
}
