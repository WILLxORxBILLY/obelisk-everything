//! Finite summary of the geometry. No graph over ambient effects or words.
use std::collections::HashMap;
fn dot(a: u64, b: u64) -> bool {
    (a & b).count_ones() % 2 == 1
}
fn swap(x: u64) -> u64 {
    ((x & 0x5555555555555555) << 1) | ((x & 0xaaaaaaaaaaaaaaaa) >> 1)
}
fn b(x: u64, y: u64) -> bool {
    dot(swap(x), y)
}
fn mask(n: usize) -> u64 {
    (1u64 << n) - 1
}
fn piv(x: u64) -> usize {
    x.trailing_zeros() as usize
}
fn lin(v: &[u64], mut x: u64) -> u64 {
    let mut y = 0;
    while x != 0 {
        y ^= v[piv(x)];
        x &= x - 1
    }
    y
}
fn reduce(items: &[(u64, bool)]) -> Option<Vec<(u64, bool)>> {
    let mut z = Vec::<(u64, bool)>::new();
    for &(mut x, mut a) in items {
        for &(y, l) in &z {
            if (x >> piv(y)) & 1 != 0 {
                x ^= y;
                a ^= l
            }
        }
        if x == 0 {
            if a {
                return None;
            }
            continue;
        }
        for (y, l) in &mut z {
            if (*y >> piv(x)) & 1 != 0 {
                *y ^= x;
                *l ^= a
            }
        }
        z.push((x, a));
        z.sort_by_key(|v| piv(v.0));
    }
    Some(z)
}
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Effect {
    rows: Vec<(u64, bool)>,
    basis: Vec<u64>,
    m: usize,
    l: u64,
    d: u64,
}
impl Effect {
    pub fn root() -> Self {
        Self::build(vec![], 0).unwrap()
    }
    fn coords(&self, x: u64) -> Option<u64> {
        let mut v: Vec<_> = self
            .basis
            .iter()
            .enumerate()
            .map(|(i, &x)| (x, 1u64 << i))
            .collect();
        for i in 0..v.len() {
            let p = piv(v[i].0);
            let (a, c) = v[i];
            for (k, (y, w)) in v.iter_mut().enumerate() {
                if k != i && (*y >> p) & 1 != 0 {
                    *y ^= a;
                    *w ^= c
                }
            }
        }
        let mut z = x;
        let mut c = 0;
        for (a, q) in v {
            if (z >> piv(a)) & 1 != 0 {
                z ^= a;
                c ^= q
            }
        }
        (z == 0).then_some(c)
    }
    fn build(items: Vec<(u64, bool)>, delta: u64) -> Option<Self> {
        let rows = reduce(&items)?;
        let mut v = rows.clone();
        let mut u = vec![];
        assert!(v.len() < 63);
        while let Some((i, j)) = (0..v.len()).find_map(|i| {
            (i + 1..v.len())
                .find(|&j| b(v[i].0, v[j].0))
                .map(|j| (i, j))
        }) {
            let y = v.remove(j);
            let x = v.remove(i);
            for (t, a) in &mut v {
                let p = b(*t, y.0);
                let q = b(*t, x.0);
                if p {
                    *t ^= x.0;
                    *a ^= x.1
                }
                if q {
                    *t ^= y.0;
                    *a ^= y.1
                }
            }
            u.push(x);
            u.push(y);
        }
        let m = u.len();
        u.extend(v);
        let basis = u.iter().map(|p| p.0).collect();
        let l = u.iter().enumerate().map(|(i, p)| u64::from(p.1) << i).sum();
        let mut e = Self {
            rows,
            basis,
            m,
            l,
            d: 0,
        };
        e.d = e.coords(delta)?;
        Some(e)
    }
    pub fn action(&self, a: u64) -> Option<Self> {
        let delta = lin(&self.basis, self.d);
        let mut rows = self.rows.clone();
        rows.push((a, !b(delta, a)));
        Self::build(rows, delta ^ a)
    }
    pub fn describe(&self, n: u32) -> (u64, u64) {
        assert!(n <= 6);
        let d = (1..1u64 << n)
            .filter(|&x| self.rows.iter().all(|&(a, l)| b(x, a) == l))
            .map(|x| 1u64 << x)
            .sum();
        (d, lin(&self.basis, self.d))
    }
    fn pred(&self, a: u64, nu: u64) -> (Self, u64) {
        let v = lin(&self.basis, a);
        let mut w = vec![];
        for i in 0..self.basis.len() {
            if i == piv(nu) {
                continue;
            }
            let h = (1 << i) ^ if (nu >> i) & 1 == 1 { 1 << piv(nu) } else { 0 };
            w.push((lin(&self.basis, h), dot(h, self.l)));
        }
        (Self::build(w, lin(&self.basis, self.d) ^ v).unwrap(), v)
    }
    fn param(&self) -> Param {
        Param {
            r: self.rows.len(),
            m: self.m,
            l: self.l,
            d: self.d,
        }
    }
}
#[derive(Hash, PartialEq, Eq, Clone, Copy, Debug)]
struct Param {
    r: usize,
    m: usize,
    l: u64,
    d: u64,
}
impl Param {
    fn canonical(self) -> Self {
        if self.r == 0 {
            return self;
        }
        let active = self.l >> self.m != 0;
        let odd = dot(self.l, self.d);
        let l = if active { 1 << self.m } else { 1 };
        let d = if self.d == 0 {
            0
        } else if self.d & mask(self.m) == 0 {
            1 << (self.m + usize::from(active && !odd))
        } else if active {
            1 | if odd { l } else { 0 }
        } else if odd {
            1
        } else {
            4
        };
        assert!(d <= mask(self.r) && l <= mask(self.r));
        Self { l, d, ..self }
    }
    fn width(self, i: usize) -> usize {
        if i < self.m {
            2
        } else {
            1
        }
    }
}

// Width-independent finite scan. The first eight bits accumulate mismatches by OR.
// The last five accumulate pairings by XOR.
#[derive(Clone, Copy, Default, Hash, PartialEq, Eq)]
struct Scan {
    nz: bool,
    nr: bool,
    ld: bool,
    lr: bool,
    md: bool,
    v: bool,
    w: bool,
    wd: bool,
    hit: bool,
    na: bool,
    nd: bool,
    lv: bool,
    ls: bool,
}
impl Scan {
    fn step(mut self, p: Param, i: usize, x: u64) -> Self {
        let h = p.width(i);
        let u = mask(h);
        let a = x >> h;
        let n = x & u;
        let l = (p.l >> i) & u;
        let d = (p.d >> i) & u;
        let rad = i >= p.m;
        let v = d ^ a;
        let w = if rad { 0 } else { swap(v) };
        self.nz |= n != 0;
        self.nr |= rad && n != 0;
        self.ld |= l != n;
        self.lr |= rad && l != n;
        self.md |= (l ^ w) != n;
        self.v |= v != 0;
        self.w |= w != 0;
        self.wd |= w != n;
        self.hit ^= dot(a, l ^ w);
        self.na ^= dot(n, a);
        self.nd ^= dot(n, d);
        self.lv ^= dot(l, v);
        self.ls ^= !rad && dot(l, swap(n));
        self
    }
    // Return a representative of the previous effect type.
    fn prior(self, p: Param) -> Option<Param> {
        if !self.hit || !self.ld || !self.md || self.nz && (!self.na || !self.nd) {
            return None;
        }
        let r = p.r - usize::from(self.nz);
        let m = if self.nz && !self.nr { p.m - 2 } else { p.m };
        let live = p.l >> p.m != 0;
        let lrad = if self.nr {
            live && self.lr
        } else {
            live || self.ls
        };
        let nonrad = self.w && self.wd;
        let l = if lrad { 1 << m } else { 1 };
        let d = if !self.v {
            0
        } else if !nonrad {
            1 << (m + usize::from(lrad && !self.lv))
        } else if lrad {
            1 | if self.lv { l } else { 0 }
        } else if self.lv {
            1
        } else {
            4
        };
        assert!(r > 0 && l <= mask(r) && d <= mask(r));
        Some(Param { r, m, l, d })
    }
}
type Cache = HashMap<(usize, Scan), u128>;
#[derive(Default)]
pub struct Counter {
    cells: HashMap<(usize, Param), u128>,
    pub visits: usize,
}
impl Counter {
    pub fn cells(&self) -> usize {
        self.cells.len()
    }
    pub fn count(&mut self, t: usize, e: &Effect) -> u128 {
        self.value(t, e.param().canonical())
    }
    fn value(&mut self, t: usize, p: Param) -> u128 {
        if p.r > t {
            return 0;
        }
        if t == 0 {
            return u128::from(p.r == 0);
        }
        if p.r == 0 {
            return 0;
        }
        if t == 1 {
            return u128::from(p.r == 1 && p.d == 1);
        }
        if let Some(&n) = self.cells.get(&(t, p)) {
            return n;
        }
        let n = self.walk(t, p, 0, Scan::default(), &mut Cache::new());
        self.cells.insert((t, p), n);
        n
    }
    fn walk(&mut self, t: usize, p: Param, i: usize, s: Scan, memo: &mut Cache) -> u128 {
        if let Some(&n) = memo.get(&(i, s)) {
            return n;
        }
        self.visits += 1;
        let n = if i == p.r {
            s.prior(p).map_or(0, |v| self.value(t - 1, v))
        } else {
            let h = p.width(i);
            let mut sum = 0u128;
            for x in 0..1 << (2 * h) {
                sum = sum
                    .checked_add(self.walk(t, p, i + h, s.step(p, i, x), memo))
                    .expect("capacity exceeds u128")
            }
            sum
        };
        memo.insert((i, s), n);
        n
    }
    // Prefix-rank or select a block. Only the count cache is canonicalized.
    fn route(
        &mut self,
        t: usize,
        p: Param,
        choice: Option<(u64, u64)>,
        mut j: u128,
    ) -> (u64, u64, u128) {
        let mut i = 0;
        let mut scan = Scan::default();
        let mut memo = Cache::new();
        let (mut a, mut nu) = (0, 0);
        while i < p.r {
            let h = p.width(i);
            let want = choice.map(|(b, n)| (((b >> i) & mask(h)) << h) | ((n >> i) & mask(h)));
            let mut found = false;
            for x in 0..1 << (2 * h) {
                let s = scan.step(p, i, x);
                let amount = self.walk(t, p, i + h, s, &mut memo);
                if want.map_or(j < amount, |v| v == x) {
                    assert!(amount > 0);
                    a |= (x >> h) << i;
                    nu |= (x & mask(h)) << i;
                    scan = s;
                    found = true;
                    break;
                }
                if want.is_some() {
                    j = j.checked_add(amount).unwrap()
                } else {
                    j -= amount
                }
            }
            assert!(found);
            i += h;
        }
        (a, nu, j)
    }
    pub fn append(&mut self, t: usize, e: &Effect, j: u128, actor: u64) -> Option<(Effect, u128)> {
        if j >= self.count(t, e) {
            return None;
        }
        let target = e.action(actor)?;
        if t == 0 {
            return Some((target, 0));
        }
        let a = target.coords(actor)?;
        let mut nu = 0;
        if target.rows.len() != e.rows.len() {
            for (i, &x) in target.basis.iter().enumerate() {
                if e.coords(x).is_none() {
                    nu |= 1 << i
                }
            }
        }
        let code = self.route(t + 1, target.param(), Some((a, nu)), j).2;
        Some((target, code))
    }
    pub fn pop(&mut self, t: usize, e: &Effect, j: u128) -> Option<(Effect, u128, u64)> {
        if t == 0 || j >= self.count(t, e) {
            return None;
        }
        if t == 1 {
            return Some((Effect::root(), 0, e.basis[0]));
        }
        let (a, nu, k) = self.route(t, e.param(), None, j);
        let (u, v) = e.pred(a, nu);
        Some((u, k, v))
    }
    // Atlas of all possible effect types at a fixed r (not all effects).
    pub fn types(&mut self, t: usize, n: usize) -> Vec<(usize, usize, usize, u128)> {
        let mut out = vec![];
        for r in 1..=n.min(t) {
            for m in (0..=r).step_by(2) {
                if 2 * r - m > n {
                    continue;
                }
                for l in [1, 1 << m] {
                    if l > mask(r)
                        || m == 0 && l == 1 && out.iter().any(|&(k, h, _, _)| k == r && h == m)
                    {
                        continue;
                    }
                    let mut reps = std::collections::BTreeSet::new();
                    for d in [0, 1, 2, 4, 1 << m, 2 << m, (1 << m) | 1] {
                        if d <= mask(r) && l != (swap(d) & mask(m)) {
                            reps.insert(Param { r, m, l, d }.canonical().d);
                        }
                    }
                    for d in reps {
                        let count = self.value(t, Param { r, m, l, d });
                        out.push((r, m, if l == 1 && m > 0 { 0 } else { 1 }, count));
                    }
                }
            }
        }
        out
    }
}
impl Effect {
    /// Singleton start x -> y on a nondegenerate space of even dimension.
    pub fn singleton(n: usize, x: u64, y: u64) -> Self {
        assert!(n < 63 && n.is_multiple_of(2) && x != 0 && y != 0 && (x | y) <= mask(n));
        Self::build((0..n).map(|i| (1 << i, b(x, 1 << i))).collect(), x ^ y).unwrap()
    }
}

// Independent translation of a NONEMPTY expanded map to the intrinsic representation.
impl Effect {
    pub fn from_table(n: u32, domain: u64, shift: u8) -> Self {
        assert!(n <= 6 && domain != 0 && domain & 1 == 0);
        let mut rows = vec![];
        for a in 1..1u64 << n {
            let v = b(domain.trailing_zeros() as u64, a);
            let mut k = domain;
            while k != 0 && b(k.trailing_zeros() as u64, a) == v {
                k &= k - 1
            }
            if k == 0 {
                rows.push((a, v))
            }
        }
        Self::build(rows, shift as u64).unwrap()
    }
}
