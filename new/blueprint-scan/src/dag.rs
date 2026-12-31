//! Compile 07B into a layered recognizer over geometry and decisions.
use std::collections::HashMap;
pub const STEPS: usize = 10;
pub const DEPTH: usize = 24;
pub type Times = [u64; STEPS];
#[derive(Default, Debug, Clone, Copy, Hash, Eq, PartialEq)]
struct Kind {
    r: usize,
    m: usize,
    live: bool,
    nz: bool,
    nonrad: bool,
    odd: bool,
}
impl Kind {
    fn representative(self) -> (usize, usize) {
        let u = 1usize << self.m;
        let l = if self.live { u } else { 1 };
        let d = if !self.nz {
            0
        } else if !self.nonrad {
            u << usize::from(self.live && !self.odd)
        } else if self.live {
            1 | if self.odd { u } else { 0 }
        } else if self.odd {
            1
        } else {
            4
        };
        assert!((l | d) < 1 << self.r && (l & d).count_ones() % 2 == self.odd as u32);
        (l, d)
    }
}
#[derive(Default, Clone, Copy, Hash, Eq, PartialEq)]
struct Flags {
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
    // Two extra flags since l is symbolic here.
    active: bool,
    live: bool,
}
fn swap(z: usize) -> usize {
    (z >> 1) | ((z & 1) << 1)
}
fn dot(a: usize, b: usize) -> bool {
    (a & b).count_ones() & 1 != 0
}
impl Flags {
    fn step(mut self, paired: bool, l: usize, d: usize, a: usize, n: usize) -> Self {
        let x = d ^ a;
        let w = if paired { swap(x) } else { 0 };
        self.nz |= n != 0;
        self.nr |= !paired && n != 0;
        self.ld |= l != n;
        self.lr |= !paired && l != n;
        self.md |= l ^ w != n;
        self.v |= x != 0;
        self.w |= w != 0;
        self.wd |= w != n;
        self.hit ^= dot(a, l ^ w);
        self.na ^= dot(n, a);
        self.nd ^= dot(n, d);
        self.lv ^= dot(l, x);
        self.ls ^= paired && dot(l, swap(n));
        self.active |= l != 0;
        self.live |= !paired && l != 0;
        self
    }
    fn previous(self, r: usize, m: usize) -> Option<Kind> {
        if r == 1 && self.na && self.nd && self.hit {
            return Some(Kind::default());
        }
        if !self.active || !self.hit || !self.ld || !self.md || self.nz && (!self.na || !self.nd) {
            return None;
        }
        Some(Kind {
            r: r - self.nz as usize,
            m: if self.nz && !self.nr { m - 2 } else { m },
            live: if self.nr {
                self.live && self.lr
            } else {
                self.live || self.ls
            },
            nz: self.v,
            nonrad: self.w && self.wd,
            odd: self.lv,
        })
    }
}
/// Id 0 is the everywhere-zero function, even on a missing branch.
#[derive(Default)]
pub struct Level {
    pub children: Vec<[usize; 2]>,
    ids: HashMap<[usize; 2], usize>,
}
impl Level {
    fn node(&mut self, p: [usize; 2]) -> usize {
        if p == [0, 0] {
            return 0;
        }
        *self.ids.entry(p).or_insert_with(|| {
            self.children.push(p);
            self.children.len()
        })
    }
    pub fn get(&self, x: usize) -> [usize; 2] {
        if x == 0 {
            [0; 2]
        } else {
            self.children[x - 1]
        }
    }
}
#[derive(Default)]
struct Pool<T> {
    ids: HashMap<T, usize>,
    values: Vec<T>,
}
impl<T: Copy + Eq + std::hash::Hash> Pool<T> {
    fn id(&mut self, x: T) -> usize {
        *self.ids.entry(x).or_insert_with(|| {
            self.values.push(x);
            self.values.len()
        })
    }
}
#[derive(Default)]
pub struct Scan {
    pub levels: [Level; DEPTH],
    pub starts: Vec<(usize, usize, usize)>,
    terms: Pool<Kind>,
    memo: HashMap<(usize, usize, usize, Flags), usize>,
}
impl Scan {
    pub fn build() -> Self {
        let mut s = Self::default();
        for r in 1..=6 {
            for m in (0..=r).step_by(2) {
                if 2 * r - m > 6 {
                    continue;
                }
                let id = s.chunk(r, m, 0, Flags::default());
                s.starts.push((r, m, id))
            }
        }
        s
    }
    /// Interleave two coordinates of l,d and four decision bits.
    fn chunk(&mut self, r: usize, m: usize, i: usize, f: Flags) -> usize {
        if i == 6 {
            return f.previous(r, m).map_or(0, |k| self.terms.id(k));
        }
        let key = (r, m, i, f);
        if let Some(&z) = self.memo.get(&key) {
            return z;
        }
        let mut table = [0; 256];
        let h = r.saturating_sub(i).min(2);
        for l in 0..1 << h {
            for d in 0..1 << h {
                for x in 0..1 << (2 * h) {
                    let next = if i < m {
                        f.step(true, l, d, x >> 2, x & 3)
                    } else {
                        (0..h).fold(f, |state, j| {
                            let z = x >> (2 * (h - 1 - j));
                            state.step(false, l >> j & 1, d >> j & 1, z >> 1 & 1, z & 1)
                        })
                    };
                    table[(l << 6) | (d << 4) | (x << (4 - 2 * h))] = self.chunk(r, m, i + 2, next)
                }
            }
        }
        // Repeated successors contribute twice on decisions.
        for lev in (0..8).rev() {
            for k in 0..1 << lev {
                table[k] = self.levels[i * 4 + lev].node([table[2 * k], table[2 * k + 1]]);
            }
        }
        self.memo.insert(key, table[0]);
        table[0]
    }
    /// Apply the same automaton to canonical (l,d) with fixed geometry
    /// and sum both arcs at each decision. The terminal is the previous time.
    fn counts(&self) -> Vec<Times> {
        let mut out = vec![[0; STEPS]; self.terms.values.len() + 1];
        for t in 0..STEPS {
            for (k, &ty) in self.terms.values.iter().enumerate() {
                if t == 0 || ty.r == 0 {
                    out[k + 1][t] = (t == ty.r) as u64;
                    continue;
                }
                let (l, d) = ty.representative();
                let mut v: Vec<u64> = out.iter().map(|row| row[t - 1]).collect();
                for (p, level) in self.levels.iter().enumerate().rev() {
                    let bits = (((l >> (p / 8 * 2)) & 3) << 2) | ((d >> (p / 8 * 2)) & 3);
                    let mut w = vec![0];
                    for &z in &level.children {
                        w.push(if p % 8 < 4 {
                            v[z[bits >> (3 - p % 8) & 1]]
                        } else {
                            v[z[0]].checked_add(v[z[1]]).unwrap()
                        })
                    }
                    v = w;
                }
                out[k + 1][t] = v[self
                    .starts
                    .iter()
                    .find(|s| s.0 == ty.r && s.1 == ty.m)
                    .unwrap()
                    .2];
            }
        }
        out
    }
    pub fn summary(&self) -> (usize, usize) {
        (self.memo.len(), self.terms.values.len())
    }
}
/// Backward messages are multi-terminal decision diagrams in *only* the
/// unread geometry bits. Add on a label bit. Retain a switch on a data bit.
#[derive(Default)]
pub struct Weights {
    pub levels: [Level; 12],
    pub totals: [Vec<usize>; 25],
    nums: Pool<Times>,
    adds: HashMap<(usize, usize, usize), usize>,
}
pub fn remaining(p: usize) -> usize {
    (p / 8) * 4 + (p % 8).min(4)
}
impl Weights {
    pub fn numbers(&self) -> &[Times] {
        &self.nums.values
    }
    pub fn build(s: &Scan) -> Self {
        let mut w = Self::default();
        for z in s.counts() {
            let id = if z == [0; STEPS] { 0 } else { w.nums.id(z) };
            w.totals[24].push(id);
        }
        for p in (0..24).rev() {
            let i = remaining(p);
            w.totals[p].push(0);
            for &[a, b] in &s.levels[p].children {
                let x = w.totals[p + 1][a];
                let y = w.totals[p + 1][b];
                let id = if p % 8 < 4 {
                    w.levels[i].node([x, y])
                } else {
                    w.plus(i, x, y)
                };
                w.totals[p].push(id);
            }
        }
        w
    }
    fn plus(&mut self, i: usize, a: usize, b: usize) -> usize {
        if a == 0 {
            return b;
        }
        if b == 0 {
            return a;
        }
        let key = (i, a.min(b), a.max(b));
        if let Some(&id) = self.adds.get(&key) {
            return id;
        }
        let id = if i == 12 {
            let x = self.nums.values[a - 1];
            let y = self.nums.values[b - 1];
            self.nums
                .id(std::array::from_fn(|t| x[t].checked_add(y[t]).unwrap()))
        } else {
            let x = self.levels[i].get(a);
            let y = self.levels[i].get(b);
            let z = std::array::from_fn(|k| self.plus(i + 1, x[k], y[k]));
            self.levels[i].node(z)
        };
        self.adds.insert(key, id);
        id
    }
}
#[test]
fn profile() {
    let s = Scan::build();
    let w = Weights::build(&s);
    println!(
        "{:?} {:?} totals {} additions {}",
        s.summary(),
        s.levels.each_ref().map(|z| z.children.len()),
        w.nums.values.len(),
        w.adds.len()
    );
    println!("{:?}", w.levels.each_ref().map(|z| z.children.len()));
}

#[test]
fn all_cofactors() {
    let s = Scan::build();
    let w = Weights::build(&s);
    let weights = |p: usize, id: usize, tail: usize| -> Times {
        let mut a = w.totals[p][id];
        for i in remaining(p)..12 {
            let bit = tail >> (11 - i) & 1;
            a = w.levels[i].get(a)[bit]
        }
        if a == 0 {
            [0; STEPS]
        } else {
            w.numbers()[a - 1]
        }
    };
    let mut n = 0;
    for p in 0..24 {
        let h = 12 - remaining(p);
        for id in 0..=s.levels[p].children.len() {
            let [l, r] = s.levels[p].get(id);
            for suffix in 0..1 << h {
                let actual = weights(p, id, suffix);
                if p % 8 < 4 {
                    assert_eq!(
                        actual,
                        weights(p + 1, if suffix >> (h - 1) == 0 { l } else { r }, suffix)
                    )
                } else {
                    let x = weights(p + 1, l, suffix);
                    let y = weights(p + 1, r, suffix);
                    assert_eq!(actual, std::array::from_fn(|i| x[i] + y[i]))
                }
                assert!(actual.into_iter().all(|m| m < 1 << 44));
                n += 1
            }
        }
    }
    let terminal = s.counts();
    for (i, k) in terminal.into_iter().enumerate() {
        assert_eq!(weights(24, i, 0), k)
    }
    println!("{n} prefix-state and unread geometry pairs checked for all 10 phases")
}
