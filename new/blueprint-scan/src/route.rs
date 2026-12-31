use crate::{
    dag::{remaining, Level, Scan, Weights, STEPS},
    space::{self, Geo, Record},
    Bit, Net,
};
use std::array::from_fn;
pub type Ordinal = [Bit; 44];
type Wave = Vec<Bit>;
// Merge only disjoint activations.
fn scatter(g: &Net, x: &Wave, level: &Level, bit: Bit, n: usize) -> Wave {
    let mut w = vec![0; n + 1];
    for (i, &z) in x.iter().enumerate().skip(1) {
        if z == 0 {
            continue;
        }
        let [a, b] = level.get(i);
        if a == b {
            if a != 0 {
                w[a] = g.xor(w[a], z)
            }
            continue;
        }
        let h = g.and(z, bit);
        if b != 0 {
            w[b] = g.xor(w[b], h)
        }
        if a != 0 {
            w[a] = g.xor(w[a], g.xor(z, h))
        }
    }
    w
}
// Shared XOR groups of mutually exclusive indicators.
fn columns(g: &Net, x: &Wave, w: &Weights, time: &[Bit; STEPS]) -> Ordinal {
    let mut out = [0; 44];
    let active: Vec<_> = x
        .iter()
        .skip(1)
        .zip(w.numbers())
        .filter(|(&v, _)| v != 0)
        .collect();
    for (t, &phase) in time.iter().enumerate() {
        let mut row = [0; 44];
        for part in active.chunks(6) {
            let mut bits = part.iter().fold(0, |v, p| v | p.1[t]);
            assert!(bits < 1 << 44);
            while bits > 0 {
                let h = bits.trailing_zeros() as usize;
                let mut y = 0;
                for &(v, z) in part {
                    if z[t] >> h & 1 != 0 {
                        y = g.xor(y, *v)
                    }
                }
                row[h] = g.xor(row[h], y);
                bits &= bits - 1;
            }
        }
        for k in 0..44 {
            out[k] = g.xor(out[k], g.and(phase, row[k]))
        }
    }
    out
}
struct Router<'a> {
    s: &'a Scan,
    w: &'a Weights,
    g: &'a Net,
    phase: [Bit; STEPS],
    data: [Bit; 12],
}
impl Router<'_> {
    /// Substitute unrevealed geometry in the weight of the active prefix
    /// or its left continuation. No scan decisions left in this cone.
    fn mass(&self, x: &Wave, p: usize, left: bool) -> Ordinal {
        let from = p + left as usize;
        let mut j = remaining(from);
        let size = |i: usize| {
            if i == 12 {
                self.w.numbers().len()
            } else {
                self.w.levels[i].children.len()
            }
        };
        let mut wave = vec![0; size(j) + 1];
        for (i, &v) in x.iter().enumerate().skip(1) {
            if v == 0 {
                continue;
            }
            let u = if left { self.s.levels[p].get(i)[0] } else { i };
            let k = self.w.totals[from][u];
            if k != 0 {
                wave[k] = self.g.xor(wave[k], v)
            }
        }
        while j < 12 {
            wave = scatter(self.g, &wave, &self.w.levels[j], self.data[j], size(j + 1));
            j += 1
        }
        columns(self.g, &wave, self.w, &self.phase)
    }
}
fn paired(g: &Net, m: &[Bit; 3], p: usize) -> Bit {
    match p {
        0 => g.or(m[1], m[2]),
        1 => m[2],
        _ => g.and(m[1], m[2]),
    }
}
fn encode(g: &Net, e: &Geo, a: [Bit; 6], v: [Bit; 6]) -> [Bit; 12] {
    from_fn(|k| {
        let i = k / 4 * 2;
        g.sel(
            paired(g, &e.m, k / 4),
            [a[i + 1], a[i], v[i + 1], v[i]][k % 4],
            [a[i], v[i], a[i + 1], v[i + 1]][k % 4],
        )
    })
}
fn decode(g: &Net, e: &Geo, b: [Bit; 12]) -> ([Bit; 6], [Bit; 6]) {
    let x: [Bit; 12] = from_fn(|k| {
        let i = k / 4 * 4;
        g.sel(paired(g, &e.m, k / 4), b[i + [1, 3, 0, 2][k % 4]], b[k])
    });
    (from_fn(|i| x[2 * i]), from_fn(|i| x[2 * i + 1]))
}
pub fn lower(s: &Scan, w: &Weights, undo: bool) -> Net {
    let g = Net::new();
    let rows: [Bit; 42] = g.input("row");
    let u = Record {
        rows: from_fn(|i| from_fn(|j| rows[7 * i + j])),
        shift: g.input("shift"),
    };
    let j: Ordinal = g.input("j");
    let time: [Bit; 4] = g.input("time");
    let actor = if undo { [0; 6] } else { g.input("actor") };
    let (dest, enabled) = if undo {
        (u, 1)
    } else {
        space::push(&g, &u, actor)
    };
    let e = space::analyze(&g, &dest);
    let old_ok = if undo { 1 } else { space::analyze(&g, &u).ok };
    let known = if undo {
        [0; 12]
    } else {
        let (a, n) = space::label(&g, &u, &e, actor);
        encode(&g, &e, a, n)
    };
    let phase = from_fn(|i| g.eqk(&time, i + 1));
    let data = from_fn(|k| {
        let i = k / 4 * 2 + 1 - k % 2;
        if k % 4 < 2 {
            e.l[i]
        } else {
            e.d[i]
        }
    });
    let r = Router {
        s,
        w,
        g: &g,
        phase,
        data,
    };
    let size = |i: usize| {
        if i == 24 {
            s.summary().1
        } else {
            s.levels[i].children.len()
        }
    };
    let mut wave = vec![0; size(0) + 1];
    for &(a, b, v) in &s.starts {
        wave[v] = g.xor(wave[v], g.and(g.eqk(&e.r, a), g.eqk(&e.m, b)));
    }
    let total = r.mass(&wave, 0, false);
    let mut left = Vec::new();
    let mut route = [0; 12];
    let mut residual = j;
    for p in 0..24 {
        let i = remaining(p);
        let digit = if p % 8 < 4 {
            data[i]
        } else {
            let l = r.mass(&wave, p, true);
            let k = p - i;
            let (diff, carry) = g.arith(&residual, &l, undo);
            let b = if undo { carry } else { known[k] };
            residual = from_fn(|i| g.sel(b, diff[i], residual[i]));
            left.extend(l);
            route[k] = b;
            b
        };
        wave = scatter(&g, &wave, &s.levels[p], digit, size(p + 1))
    }
    let width = r.mass(&wave, 24, false);
    let limit = if undo { total } else { width };
    let valid = g.all(&[old_ok, e.ok, enabled, g.not(g.arith(&j, &limit, true).1)]);
    let (out, letter) = if undo {
        let (a, n) = decode(&g, &e, route);
        space::pop(&g, &e, a, n)
    } else {
        (dest, actor)
    };
    g.output("outrow", &out.rows.concat());
    g.output("outshift", &out.shift);
    g.output("outj", &residual);
    if undo {
        g.output("outactor", &letter)
    }
    g.output("valid", &[valid]);
    g.output("route", &route);
    g.output("left", &left);
    g.output("total", &total);
    g.output("width", &width);
    g.output("rank", &e.r);
    g.output("m", &e.m);
    g.output("l", &e.l);
    g.output("d", &e.d);
    g
}

/// Two smaller native circuits make the representation across cuts compact.
/// They touch only the effect. The 44-bit ordinal is physically passed unchanged.
pub fn storage(load: bool) -> Net {
    let g = Net::new();
    if load {
        let key = g.input("key");
        let (u, ok) = space::unpack_effect(&g, key);
        g.output("outrow", &u.rows.concat());
        g.output("outshift", &u.shift);
        g.output("valid", &[g.and(ok, space::analyze(&g, &u).ok)]);
    } else {
        let bits: [Bit; 42] = g.input("row");
        let u = Record {
            rows: from_fn(|i| from_fn(|j| bits[i * 7 + j])),
            shift: g.input("shift"),
        };
        g.output("outkey", &space::pack_effect(&g, &u));
        g.output("valid", &[space::analyze(&g, &u).ok]);
    }
    g
}
