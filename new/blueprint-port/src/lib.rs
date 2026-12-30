//! Type i contains 2^width[i] current, distinguishable labels.
//! An edge projects the declared payload to the destination's lower bits.
mod chart;
use blueprint_binary::{tight_sets, words};
use blueprint_cyclic::{Graph, Proof};
use num_bigint::{BigInt as Z, Sign};
use num_integer::Integer;
use serde_json::{json, Value};
use std::collections::BTreeMap;

#[derive(Clone)]
struct Load {
    i: usize,
    terms: Vec<(usize, Z)>,
    fixed: Z,
}
impl Load {
    fn sum(&self, c: &[Z]) -> Z {
        self.terms
            .iter()
            .fold(self.fixed.clone(), |x, (j, a)| x + a * &c[*j])
    }
}
fn pos(x: &Z) -> bool {
    x.sign() == Sign::Plus
}
fn neg(x: &Z) -> bool {
    x.sign() == Sign::Minus
}

// Fraction-free exact dual tableau, adapted from blueprint-cyclic::Graph.
// An extra constant on the RHS never adds an actuator.
fn certify(n: usize, rows: &[Load]) -> Proof {
    let m = rows.len();
    let rhs = m + n;
    let mut tab = vec![vec![Z::ZERO; rhs + 1]; n + 1];
    for (j, r) in rows.iter().enumerate() {
        tab[r.i][j] += 2;
        for (s, p) in &r.terms {
            tab[*s][j] -= p;
        }
        tab[n][j] = Z::from(2) - &r.fixed - r.terms.iter().map(|e| &e.1).sum::<Z>();
    }
    for (i, row) in tab.iter_mut().take(n).enumerate() {
        row[m + i] = 1.into();
        row[rhs] = 1.into();
    }
    let mut basis = (m..rhs).collect::<Vec<_>>();
    let mut den = Z::from(1);
    let proof = loop {
        let Some(j) = (0..rhs).find(|&j| neg(&tab[n][j])) else {
            let cap = (0..n).map(|i| &den + &tab[n][m + i]).collect();
            let mut price = vec![Z::ZERO; m];
            for (i, &b) in basis.iter().enumerate() {
                if b < m {
                    price[b] = tab[i][rhs].clone()
                }
            }
            break Proof::Finite { cap, den, price };
        };
        let leave = (0..n).filter(|&i| pos(&tab[i][j])).min_by(|&a, &b| {
            (&tab[a][rhs] * &tab[b][j])
                .cmp(&(&tab[b][rhs] * &tab[a][j]))
                .then(basis[a].cmp(&basis[b]))
        });
        let Some(i) = leave else {
            let mut ray = vec![Z::ZERO; m];
            if j < m {
                ray[j] = den
            }
            for (h, &b) in basis.iter().enumerate() {
                if b < m {
                    ray[b] = -&tab[h][j];
                }
            }
            break Proof::Impossible { ray };
        };
        let row = tab[i].clone();
        let pivot = &row[j];
        for (h, line) in tab.iter_mut().enumerate() {
            if h == i {
                continue;
            }
            let q = line[j].clone();
            for (v, p) in line.iter_mut().zip(&row) {
                let tmp = &*v * pivot - &q * p;
                debug_assert!((&tmp % &den) == Z::ZERO);
                *v = tmp / &den;
            }
        }
        den = pivot.clone();
        basis[i] = j;
    };
    proof
}

#[derive(Clone)]
pub struct Plan {
    pub widths: Vec<usize>,
    pub lo: Vec<Z>,
    pub hi: Vec<Z>,
    pub cert: Vec<Value>,
    starts: Vec<Z>,
    charts: BTreeMap<(usize, usize), chart::Chart>,
    // Forward and inverse on source type intervals, never per-payload.
    f: BTreeMap<(usize, usize), (usize, Z)>,
    b: BTreeMap<(usize, usize), Vec<(Z, usize)>>,
}
fn total(w: &[usize], c: &[Z]) -> Z {
    w.iter().zip(c).map(|(&k, x)| x << k).sum()
}
fn bits(n: Z) -> u64 {
    (n - 1u8).bits()
}
impl Plan {
    pub fn chart(&mut self, a: usize, i: usize, rows: Vec<Z>, offset: Z) -> Result<(), String> {
        let (t, _) = self.f.get(&(a, i)).ok_or("missing edge")?;
        if rows.len() != self.widths[*t] || self.charts.contains_key(&(a, i)) {
            return Err("wrong width or repeated chart".into());
        }
        self.charts
            .insert((a, i), chart::Chart::new(self.widths[i], rows, offset)?);
        Ok(())
    }
    pub fn summary(&self) -> Value {
        let l = total(&self.widths, &self.lo);
        let u = total(&self.widths, &self.hi);
        let a = bits(l.clone());
        let b = bits(u.clone());
        json!({"lo":words(&self.lo),"hi":words(&self.hi),"lower":l.to_string(),"upper":u.to_string(),
            "lower_bits":a,"bits":b,"gap":b-a,"equal":self.lo==self.hi,"components":self.cert})
    }
    pub fn pack(&self, i: usize, x: &Z, c: &Z) -> Option<Z> {
        let cap = self.hi.get(i)?;
        if neg(x) || x.bits() > self.widths[i] as u64 || neg(c) || c >= cap {
            return None;
        }
        Some(&self.starts[i] + x * cap + c)
    }
    pub fn unpack(&self, z: &Z) -> Option<(usize, Z, Z)> {
        let i = self.starts.partition_point(|e| e <= z).checked_sub(1)?;
        let (x, c) = (z - &self.starts[i]).div_rem(self.hi.get(i)?);
        Some((i, x, c))
    }
    pub fn call(&self, a: usize, z: &Z) -> Option<(Z, u8)> {
        let (i, x, c) = self.unpack(z)?;
        let (t, base) = self.f.get(&(a, i))?;
        let x = match self.charts.get(&(a, i)) {
            None => x,
            Some(m) => m.forward(&x),
        };
        let high = &x >> self.widths[*t];
        let low = x - (&high << self.widths[*t]);
        let k = base + high * &self.hi[i] + c;
        Some((self.pack(*t, &low, &(&k >> 1usize))?, k.is_odd() as u8))
    }
    pub fn undo(&self, a: usize, z: &Z, d: u8) -> Option<Z> {
        if d > 1 {
            return None;
        }
        let (t, x, c) = self.unpack(z)?;
        let k = 2u8 * c + d;
        let v = self.b.get(&(a, t))?;
        let i = v.get(v.partition_point(|(end, _)| end <= &k))?.1;
        let (high, j) = (k - &self.f.get(&(a, i))?.1).div_rem(&self.hi[i]);
        let y = x + (high << self.widths[t]);
        let x = match self.charts.get(&(a, i)) {
            None => y,
            Some(m) => m.inverse(&y),
        };
        self.pack(i, &x, &j)
    }
}

fn sweep(rows: &[Load], v: &[Z]) -> Vec<Z> {
    let mut next = v.to_vec();
    for r in rows {
        let x = (r.sum(v) + 1u8) >> 1usize;
        if x > next[r.i] {
            next[r.i] = x
        }
    }
    next
}

fn local(n: usize, rows: &[Load], budget: usize) -> (Vec<Z>, Vec<Z>, Value) {
    let p = certify(n, rows);
    let Proof::Finite {
        ref cap, ref den, ..
    } = p
    else {
        panic!("transient")
    };
    let mut lo: Vec<_> = cap.iter().map(|x| x.div_ceil(den)).collect();
    let mut rounds = 0;
    while rounds < budget {
        let next = sweep(rows, &lo);
        if next == lo {
            break;
        }
        lo = next;
        rounds += 1;
    }
    let mut hi = lo.clone();
    let mut trail = vec![];
    if sweep(rows, &lo) != lo {
        hi = cap.iter().map(|x| x / den).collect();
        let mut marked = rows.to_vec();
        loop {
            let add: Vec<_> = rows
                .iter()
                .enumerate()
                .filter_map(|(j, r)| (r.sum(&hi) > 2u8 * &hi[r.i]).then_some(j))
                .collect();
            if add.is_empty() {
                break;
            }
            for &j in &add {
                assert_eq!(marked[j].fixed, rows[j].fixed);
                marked[j].fixed += 1u8
            }
            let q = certify(n, &marked);
            let Proof::Finite {
                ref cap, ref den, ..
            } = q
            else {
                panic!("mark")
            };
            hi = cap.iter().map(|x| x / den).collect();
            trail.push(json!({"add":add,"lp":q.json()}));
        }
    }
    assert!(lo.iter().zip(&hi).all(|(x, y)| x <= y));
    (lo, hi, json!({"lp":p.json(),"rounds":rounds,"trail":trail}))
}

pub fn compile(
    w: Vec<usize>,
    edges: &[(usize, usize, usize)],
    budget: usize,
) -> Result<Plan, String> {
    let n = w.len();
    let g = Graph::edges(n, edges)?;
    if edges.iter().any(|&(a, s, t)| a > 1 || w[t] > w[s]) {
        return Err("expected binary projections".into());
    }
    let sinks = tight_sets(&g);
    let mut groups = g.components();
    let mut lo = vec![Z::ZERO; n];
    let mut hi = lo.clone();
    let mut cert = vec![];
    while !groups.is_empty() {
        let index = groups
            .iter()
            .position(|(s, _)| {
                g.rows()
                    .iter()
                    .filter(|r| s.contains(&r.target))
                    .all(|r| r.sources.iter().all(|j| s.contains(j) || pos(&lo[*j])))
            })
            .unwrap();
        let (s, block) = groups.remove(index);
        let m = s.len();
        let loads = |c: &[Z]| {
            g.rows()
                .iter()
                .filter(|r| s.contains(&r.target))
                .map(|r| {
                    let mut z = Load {
                        i: s.binary_search(&r.target).unwrap(),
                        terms: vec![],
                        fixed: Z::ZERO,
                    };
                    for &j in &r.sources {
                        if let Ok(i) = s.binary_search(&j) {
                            z.terms.push((i, Z::from(1)))
                        } else {
                            z.fixed += &c[j] << (w[j] - w[r.target]);
                        }
                    }
                    z
                })
                .collect::<Vec<_>>()
        };
        let l = loads(&lo);
        let u = loads(&hi);
        let (lower, upper, ev) = if sinks.iter().any(|(v, _)| s == *v) {
            if let Some(r) = l.iter().find(|r| !r.terms.is_empty() && pos(&r.fixed)) {
                return Err(format!("saturated leak into type {} in {:?}", s[r.i], s));
            }
            let Proof::Finite { cap, .. } = block.certify(2) else {
                unreachable!()
            };
            let gcd = cap.iter().fold(Z::ZERO, |x, y| x.gcd(y));
            let p: Vec<_> = cap.iter().map(|x| x / &gcd).collect();
            let lift = |rs: &[Load]| {
                let a = rs
                    .iter()
                    .map(|r| r.sum(&p).div_ceil(&(2u8 * &p[r.i])))
                    .max()
                    .unwrap();
                p.iter().map(|x| x * &a).collect::<Vec<_>>()
            };
            (lift(&l), lift(&u), json!({"primitive":words(&p)}))
        } else {
            let (a, b, e) = local(m, &l, budget);
            if l.iter().zip(&u).all(|(r, t)| r.fixed == t.fixed) {
                (a, b, json!({"low":e}))
            } else {
                let (_, c, d) = local(m, &u, budget);
                (a, c, json!({"low":e,"high":d}))
            }
        };
        for (i, &j) in s.iter().enumerate() {
            lo[j] = lower[i].clone();
            hi[j] = upper[i].clone();
        }
        cert.push(json!({"ids":s,"proof":ev}));
    }
    let mut f = BTreeMap::new();
    let mut b = BTreeMap::new();
    for r in g.rows() {
        let mut k = Z::ZERO;
        let mut ends = vec![];
        for &j in &r.sources {
            f.insert((r.letter, j), (r.target, k.clone()));
            k += &hi[j] << (w[j] - w[r.target]);
            ends.push((k.clone(), j));
        }
        assert!(k <= 2u8 * &hi[r.target]);
        b.insert((r.letter, r.target), ends);
    }
    let mut starts = vec![Z::ZERO];
    for (&q, c) in w.iter().zip(&hi) {
        starts.push(starts.last().unwrap() + (c << q));
    }
    Ok(Plan {
        widths: w,
        lo,
        hi,
        cert,
        starts,
        charts: BTreeMap::new(),
        f,
        b,
    })
}
