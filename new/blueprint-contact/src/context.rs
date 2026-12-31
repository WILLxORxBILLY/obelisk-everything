//! A reversible calibration code for all 499,968 rank-six plus domains.
//! Upper-triangle input order agrees with typed::build. No specimen table.
//! In particular code zero is a genuine calibration, never a failure flag.
use crate::{Bit, Net};
use std::array::from_fn as arr;

type W = [Bit; 13];
type Axis = [Bit; 6];
const LIMIT: usize = 31 * 7 * 36;
fn value(n: usize) -> W {
    arr(|i| n >> i & 1)
}
fn up(x: &[Bit]) -> W {
    arr(|i| x.get(i).copied().unwrap_or(0))
}
fn sh(x: W, n: usize) -> W {
    arr(|i| if i < n { 0 } else { x[i - n] })
}
fn add(g: &Net, x: W, y: W) -> W {
    g.arith(&x, &y, false).0
}
fn sub(g: &Net, x: W, y: W) -> W {
    g.arith(&x, &y, true).0
}
fn mux(g: &Net, b: Bit, x: W, y: W) -> W {
    arr(|i| g.sel(b, x[i], y[i]))
}
fn ge(g: &Net, x: W, c: usize) -> Bit {
    (0..13).fold(1, |p, i| {
        if c >> i & 1 != 0 {
            g.and(p, x[i])
        } else {
            g.or(p, x[i])
        }
    })
}
// Subtract a shifted odd constant only in the active window.
// A restored partial remainder is less than the divisor at every step.
fn divide<const N: usize>(g: &Net, mut x: W, d: usize, bits: usize) -> (W, W) {
    let skip = d.trailing_zeros() as usize;
    let odd = d >> skip;
    let mut q = [0; 13];
    let den = arr(|i| odd >> i & 1);
    for j in (0..bits).rev() {
        let a = arr::<_, N, _>(|i| x.get(i + j + skip).copied().unwrap_or(0));
        let (r, ok) = g.arith(&a, &den, true);
        q[j] = ok;
        for i in 0..N {
            if let Some(z) = x.get_mut(i + j + skip) {
                *z = g.sel(ok, r[i], a[i])
            }
        }
    }
    x[skip + N - 1..].fill(0);
    (q, x)
}

struct Pivot {
    one: Vec<Bit>, // first hit, indexed on the tail following the first axis
    seen: Vec<Bit>,
}
impl Pivot {
    fn new(g: &Net, row: &[Bit]) -> Self {
        let mut acc = 0;
        let mut one = vec![];
        let mut seen = vec![];
        for &v in row {
            let active = g.and(v, g.not(acc));
            one.push(active);
            acc = g.xor(acc, active);
            seen.push(acc);
        }
        Self { one, seen }
    }
    fn select(&self, g: &Net, tail: &[Bit]) -> Bit {
        self.one
            .iter()
            .zip(tail)
            .fold(0, |r, (&flag, &z)| g.xor(r, g.and(flag, z)))
    }
    fn remove(&self, g: &Net, tail: &[Bit]) -> Vec<Bit> {
        (0..tail.len() - 1)
            .map(|i| g.sel(self.seen[i], tail[i + 1], tail[i]))
            .collect()
    }
    fn insert(&self, g: &Net, v: &[Bit], at_pivot: Bit) -> Vec<Bit> {
        (0..self.one.len())
            .map(|i| {
                let before = v.get(i).copied().unwrap_or(0);
                let after = if i == 0 { 0 } else { v[i - 1] };
                g.sel(self.one[i], at_pivot, g.sel(self.seen[i], after, before))
            })
            .collect()
    }
}
type Matrix = Vec<Vec<Bit>>;
struct Form {
    b: Matrix,
    q: Vec<Bit>,
}
// For a pivot pair a,b with B(a,b)=1, project the other vectors v_j
// to v_j + row_j b + col_j a. This correction is involutive when the
// pivot data are held. The linear term includes the row*col cross term.
fn correct(g: &Net, form: &mut Form, row: &[Bit], col: &[Bit], pair: [Bit; 2]) {
    for i in 0..col.len() {
        form.q[i] = g.parity(&[
            form.q[i],
            g.and(row[i], pair[1]),
            g.and(col[i], pair[0]),
            g.and(row[i], col[i]),
        ]);
        for j in i + 1..col.len() {
            let x = g.parity(&[form.b[i][j], g.and(row[i], col[j]), g.and(row[j], col[i])]);
            form.b[i][j] = x;
            form.b[j][i] = x;
        }
    }
}
struct Digits {
    row: Vec<Bit>,
    col: Vec<Bit>,
    pair: [Bit; 2],
}
fn cut(g: &Net, f: Form) -> (Digits, Form) {
    let row = f.b[0][1..].to_vec();
    let p = Pivot::new(g, &row);
    let pair = [f.q[0], p.select(g, &f.q[1..])];
    let q = p.remove(g, &f.q[1..]);
    let mut col = vec![];
    let mut b = vec![];
    let reduced: Vec<_> = f.b[1..].iter().map(|r| p.remove(g, &r[1..])).collect();
    for j in 0..q.len() {
        let column: Vec<_> = reduced.iter().map(|r| r[j]).collect();
        col.push(p.select(g, &column));
        b.push(p.remove(g, &column));
    }
    let mut rest = Form { b, q };
    correct(g, &mut rest, &p.remove(g, &row), &col, pair);
    (Digits { row, col, pair }, rest)
}
fn paste(g: &Net, d: Digits, mut rest: Form) -> Form {
    let Digits { row, col, pair } = d;
    let p = Pivot::new(g, &row);
    correct(g, &mut rest, &p.remove(g, &row), &col, pair);
    let mut q = vec![pair[0]];
    q.extend(p.insert(g, &rest.q, pair[1]));
    let inserted: Vec<_> = rest
        .b
        .iter()
        .zip(&col)
        .map(|(r, &v)| p.insert(g, r, v))
        .collect();
    let pivot_col = p.insert(g, &col, 0);
    let mut b = vec![vec![0]];
    b[0].extend(&row);
    for (j, &v) in pivot_col.iter().enumerate() {
        let column: Vec<_> = inserted.iter().map(|r| r[j]).collect();
        let mut line = vec![row[j]];
        line.extend(p.insert(g, &column, v));
        b.push(line);
    }
    Form { b, q }
}

// For i lower digit pairs the numbers of even and odd signatures are
// (4^i + 2^i)/2 and (4^i - 2^i)/2. Only pair 11 flips the signature.
fn widths(i: usize) -> (usize, usize) {
    let a = 1 << (2 * i);
    let b = 1 << i;
    ((a + b) / 2, (a - b) / 2)
}
fn rank_chart(g: &Net, q: Axis) -> (W, Bit) {
    let mut odd = 0;
    let mut rank = [0; 13];
    for i in (0..3).rev() {
        let (a, b) = widths(i);
        let width = mux(g, odd, value(b), value(a));
        let lo = q[2 * i];
        let hi = q[2 * i + 1];
        rank = add(g, rank, mux(g, lo, width, value(0)));
        rank = add(g, rank, mux(g, hi, sh(width, 1), value(0)));
        odd = g.xor(odd, g.and(lo, hi));
    }
    (rank, g.not(odd))
}
fn chart_at(g: &Net, mut r: W) -> Axis {
    let mut odd = 0;
    let mut q = [0; 6];
    for i in (0..3).rev() {
        let (a, b) = widths(i);
        let flag = |k| g.sel(odd, ge(g, r, k * b), ge(g, r, k * a));
        let (x, y, z) = (flag(1), flag(2), flag(3));
        q[2 * i] = g.xor(g.xor(x, y), z);
        q[2 * i + 1] = y;
        let width = mux(g, odd, value(b), value(a));
        r = sub(g, r, mux(g, q[2 * i], width, value(0)));
        r = sub(g, r, mux(g, q[2 * i + 1], sh(width, 1), value(0)));
        odd = g.xor(odd, z);
    }
    q
}
fn emit(g: &Net, key: &str, valid: Bit, data: &[Bit]) {
    g.output(
        key,
        &data.iter().map(|&x| g.and(valid, x)).collect::<Vec<_>>(),
    )
}
pub fn build(op: &str) -> Net {
    let bank = Net::new();
    let g = &bank;
    match op {
        "Pack" => {
            let law = g.input::<15>("law");
            let q = g.input::<6>("chart").to_vec();
            let mut b = vec![vec![0; 6]; 6];
            let mut k = 0;
            for i in 0..6 {
                for j in i + 1..6 {
                    b[i][j] = law[k];
                    b[j][i] = law[k];
                    k += 1;
                }
            }
            let (d1, f) = cut(g, Form { b, q });
            let (d2, f) = cut(g, f);
            let (digit, plus) = rank_chart(
                g,
                [
                    d1.pair[0], d1.pair[1], d2.pair[0], d2.pair[1], f.q[0], f.q[1],
                ],
            );
            let good = g.all(&[g.any(&d1.row), g.any(&d2.row), f.b[0][1], plus]);
            let a = sub(g, up(&d1.row), value(1));
            let b = sub(g, up(&d2.row), value(1));
            let index = add(g, sub(g, sh(a, 3), a), b);
            let high = add(g, add(g, sh(index, 5), sh(index, 2)), digit);
            let packet = [&d2.col[..], &d1.col[..], &high[..]].concat();
            g.output("valid", &[good]);
            emit(g, "out", good, &packet);
        }
        "Expand" => {
            let code = g.input::<19>("code");
            let high = up(&code[6..]);
            let good = g.not(ge(g, high, LIMIT));
            let (index, digit) = divide::<5>(g, high, 36, 8);
            let (a, b) = divide::<4>(g, index, 7, 5);
            let q = chart_at(g, digit);
            let tail = Form {
                b: vec![vec![0, 1], vec![1, 0]],
                q: q[4..].to_vec(),
            };
            let next = paste(
                g,
                Digits {
                    row: add(g, b, value(1))[..3].to_vec(),
                    col: code[..2].to_vec(),
                    pair: [q[2], q[3]],
                },
                tail,
            );
            let full = paste(
                g,
                Digits {
                    row: add(g, a, value(1))[..5].to_vec(),
                    col: code[2..6].to_vec(),
                    pair: [q[0], q[1]],
                },
                next,
            );
            let law: Vec<_> = full
                .b
                .iter()
                .enumerate()
                .flat_map(|(i, row)| row[i + 1..].iter().copied())
                .collect();
            g.output("valid", &[good]);
            emit(g, "law", good, &law);
            emit(g, "chart", good, &full.q);
        }
        _ => panic!("unknown calibration command"),
    }
    bank.trim()
}
