//! Exact finite lift certificates. Letters include the actual slot.
use num_bigint::{BigInt as Z, Sign};
use serde_json::{json, Value};
use std::collections::{BTreeMap, BTreeSet};
#[derive(Clone, Debug)]
pub struct Row {
    pub letter: usize,
    pub target: usize,
    pub sources: Vec<usize>,
}
#[derive(Clone, Debug)]
pub struct Graph {
    n: usize,
    rows: Vec<Row>,
}
#[derive(Clone, Debug)]
pub enum Proof {
    Finite { cap: Vec<Z>, den: Z, price: Vec<Z> },
    Impossible { ray: Vec<Z> },
}
impl Proof {
    pub fn finite(&self) -> bool {
        matches!(self, Self::Finite { .. })
    }
    pub fn json(&self) -> Value {
        let strings = |v: &Vec<Z>| v.iter().map(ToString::to_string).collect::<Vec<_>>();
        match self {
            Self::Finite { cap, den, price } => {
                json!({"numerators":strings(cap),"den":den.to_string(),"prices":strings(price)})
            }
            Self::Impossible { ray } => json!({"ray":strings(ray)}),
        }
    }
}
fn neg(x: &Z) -> bool {
    x.sign() == Sign::Minus
}
fn pos(x: &Z) -> bool {
    x.sign() == Sign::Plus
}
impl Graph {
    pub fn new(n: usize, mut rows: Vec<Row>) -> Result<Self, &'static str> {
        if n == 0 {
            return Err("empty live graph");
        }
        let mut keys = BTreeSet::new();
        let mut inputs = BTreeSet::new();
        for row in &mut rows {
            if row.target >= n || row.sources.is_empty() || !keys.insert((row.letter, row.target)) {
                return Err("bad or split row");
            }
            row.sources.sort_unstable();
            for &s in &row.sources {
                if s >= n || !inputs.insert((row.letter, s)) {
                    return Err("illegal target or ambiguous input");
                }
            }
        }
        Ok(Self { n, rows })
    }
    pub fn edges(n: usize, edges: &[(usize, usize, usize)]) -> Result<Self, &'static str> {
        let mut groups: BTreeMap<_, Vec<usize>> = BTreeMap::new();
        for &(letter, source, target) in edges {
            groups.entry((letter, target)).or_default().push(source);
        }
        Self::new(
            n,
            groups
                .into_iter()
                .map(|((letter, target), sources)| Row {
                    letter,
                    target,
                    sources,
                })
                .collect(),
        )
    }
    pub fn n(&self) -> usize {
        self.n
    }
    pub fn rows(&self) -> &[Row] {
        &self.rows
    }
    pub fn json(&self) -> Value {
        json!({"states":self.n,"rows":self.rows.iter().map(|a|json!([a.letter,a.target,a.sources])).collect::<Vec<_>>()})
    }
    pub fn feasible(&self, r: usize, c: &[Z]) -> bool {
        r > 0
            && c.len() == self.n
            && c.iter().all(pos)
            && self
                .rows
                .iter()
                .all(|a| a.sources.iter().map(|&s| &c[s]).sum::<Z>() <= &c[a.target] * r)
    }
    fn transpose(&self, r: usize, y: &[Z]) -> Vec<Z> {
        let mut v = vec![Z::ZERO; self.n];
        for (a, w) in self.rows.iter().zip(y) {
            v[a.target] += w * r;
            for &s in &a.sources {
                v[s] -= w
            }
        }
        v
    }
    pub fn verify(&self, r: usize, p: &Proof) -> bool {
        if r == 0 {
            return false;
        }
        let ok = |v: &[Z]| v.len() == self.rows.len() && !v.iter().any(neg);
        match p {
            Proof::Impossible { ray } => {
                if !ok(ray) {
                    return false;
                }
                let h = self.transpose(r, ray);
                h.iter().any(neg) && !h.iter().any(pos)
            }
            Proof::Finite { cap, den, price } => {
                if !ok(price) || !pos(den) || !self.feasible(r, cap) || cap.iter().any(|v| v < den)
                {
                    return false;
                }
                let h = self.transpose(r, price);
                h.iter().all(|v| v <= den)
                    && cap.iter().sum::<Z>() - den * self.n == -h.iter().sum::<Z>()
            }
        }
    }
    /// Packing dual solved by fraction-free Bland pivots. No polynomial pivot guarantee.
    pub fn certify(&self, r: usize) -> Proof {
        assert!(r > 0);
        let (n, m) = (self.n, self.rows.len());
        let rhs = m + n;
        let mut tab = vec![vec![Z::ZERO; rhs + 1]; n + 1];
        for (j, a) in self.rows.iter().enumerate() {
            tab[a.target][j] += r;
            for &s in &a.sources {
                tab[s][j] -= 1;
            }
            tab[n][j] = Z::from(r) - a.sources.len();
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
        assert!(self.verify(r, &proof));
        proof
    }
    pub fn radix(&self) -> (usize, Proof, Option<Proof>) {
        let mut l = 1;
        let mut h = self.rows.iter().map(|a| a.sources.len()).max().unwrap_or(1);
        while l < h {
            let mid = l + (h - l) / 2;
            if self.certify(mid).finite() {
                h = mid
            } else {
                l = mid + 1
            }
        }
        let yes = self.certify(l);
        let no = (l > 1).then(|| self.certify(l - 1));
        assert!(yes.finite() && no.as_ref().is_none_or(|p| !p.finite()));
        (l, yes, no)
    }
    pub fn next(&self, r: usize, c: &[Z]) -> Vec<Z> {
        assert!(r > 0 && self.n == c.len() && c.iter().all(pos));
        let mut next = c.to_vec();
        for a in &self.rows {
            let v = (a.sources.iter().map(|&s| &c[s]).sum::<Z>() + (r - 1)) / r;
            if v > next[a.target] {
                next[a.target] = v;
            }
        }
        next
    }
    /// Round the real lower bound. If necessary use report 02's scan.
    pub fn least(&self, r: usize, limit: usize) -> (Proof, Option<Vec<Z>>, usize) {
        let p = self.certify(r);
        let Proof::Finite { cap, den, .. } = &p else {
            return (p, None, 0);
        };
        let mut c = cap
            .iter()
            .map(|v| (v + den - 1u8) / den)
            .collect::<Vec<Z>>();
        for k in 0..=limit {
            if self.feasible(r, &c) {
                return (p, Some(c), k);
            }
            if k < limit {
                c = self.next(r, &c)
            }
        }
        (p, None, limit)
    }
}
pub mod fixtures;

pub struct Intervals {
    r: usize,
    cap: Vec<Z>,
    forward: BTreeMap<(usize, usize), (usize, Z)>,
    back: BTreeMap<(usize, usize), Vec<(Z, usize)>>,
}
impl Intervals {
    pub fn new(g: &Graph, r: usize, cap: Vec<Z>) -> Option<Self> {
        if !g.feasible(r, &cap) {
            return None;
        }
        let mut forward = BTreeMap::new();
        let mut back = BTreeMap::new();
        for a in &g.rows {
            let mut k = Z::ZERO;
            let mut ends = vec![];
            for &s in &a.sources {
                forward.insert((a.letter, s), (a.target, k.clone()));
                k += &cap[s];
                ends.push((k.clone(), s));
            }
            back.insert((a.letter, a.target), ends);
        }
        Some(Self {
            r,
            cap,
            forward,
            back,
        })
    }
    pub fn dispatch(&self, a: usize, s: usize, i: &Z) -> Option<(usize, Z, usize)> {
        if neg(i) || i >= self.cap.get(s)? {
            return None;
        }
        let (t, offset) = self.forward.get(&(a, s))?;
        let k = offset + i;
        Some((*t, &k / self.r, (k % self.r).try_into().ok()?))
    }
    pub fn undo(&self, a: usize, t: usize, i: &Z, d: usize) -> Option<(usize, Z)> {
        if d >= self.r || neg(i) || i >= self.cap.get(t)? {
            return None;
        }
        let k = i * self.r + d;
        let v = self.back.get(&(a, t))?;
        let s = v.get(v.partition_point(|p| p.0 <= k))?.1;
        Some((s, k - &self.forward.get(&(a, s))?.1))
    }
}

/// Dependency components and induced local fibres. Filtering the sources is
/// crucial: an external source on a critical row acts as a positive forcing term.
impl Graph {
    pub fn components(&self) -> Vec<(Vec<usize>, Self)> {
        let mut reach = vec![vec![false; self.n]; self.n];
        for (i, row) in reach.iter_mut().enumerate() {
            row[i] = true
        }
        for a in &self.rows {
            for &s in &a.sources {
                reach[a.target][s] = true
            }
        }
        for k in 0..self.n {
            let next = reach[k].clone();
            for row in &mut reach {
                if row[k] {
                    for (b, t) in row.iter_mut().zip(&next) {
                        *b |= *t
                    }
                }
            }
        }
        let mut out = vec![];
        for i in 0..self.n {
            let set = (0..self.n)
                .filter(|&s| reach[i][s] && reach[s][i])
                .collect::<Vec<_>>();
            if set[0] != i {
                continue;
            }
            let mut edges = vec![];
            for a in &self.rows {
                if let Ok(t) = set.binary_search(&a.target) {
                    for &s in &a.sources {
                        if let Ok(j) = set.binary_search(&s) {
                            edges.push((a.letter, j, t))
                        }
                    }
                }
            }
            let g = Self::edges(set.len(), &edges).unwrap();
            out.push((set, g));
        }
        out
    }
    pub fn growth_certificate(&self, r: usize) -> Value {
        let global = self.certify(r);
        let mut class = if global.finite() {
            "bounded"
        } else {
            "critical"
        };
        let mut local = vec![];
        for (set, g) in self.components() {
            let p = g.certify(r);
            if !p.finite() {
                class = "exponential";
            }
            local.push(json!({"blocks":set,"graph":g.json(),"proof":p.json()}));
        }
        json!({"regime":class,"radix":r,"graph":self.json(),"proof":global.json(),"components":local})
    }
    /// Complete simultaneous product of independent input alphabets. Returns
    /// the mixed-radix letter stride so callers can decode the known pair.
    pub fn product(&self, b: &Self) -> Result<(usize, Self), &'static str> {
        let stride = b
            .rows
            .iter()
            .map(|a| a.letter)
            .max()
            .unwrap_or(0)
            .checked_add(1)
            .ok_or("alphabet")?;
        let n = self.n.checked_mul(b.n).ok_or("state count")?;
        let mut rows = vec![];
        for x in &self.rows {
            for y in &b.rows {
                let letter = x
                    .letter
                    .checked_mul(stride)
                    .and_then(|z| z.checked_add(y.letter))
                    .ok_or("letter")?;
                let sources = x
                    .sources
                    .iter()
                    .flat_map(|s| y.sources.iter().map(move |t| s * b.n + t))
                    .collect();
                rows.push(Row {
                    letter,
                    target: x.target * b.n + y.target,
                    sources,
                })
            }
        }
        Ok((stride, Self::new(n, rows)?))
    }
}
pub mod hub;
