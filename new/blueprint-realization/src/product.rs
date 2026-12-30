//! Products of independent eight-row factors. Nothing here decomposes an
//! arbitrary correlated table. Each factor is allowed to correlate U,V,K.
use blueprint::{Answer, Total};
use num_bigint::BigUint;
use serde::Serialize;

#[derive(Debug, Default, Clone, Serialize, PartialEq, Eq)]
pub struct Bin(pub BigUint, pub BigUint);
impl Bin {
    pub fn of(n: u64, w: u64) -> Self {
        Self(n.into(), w.into())
    }
    pub fn bits(&self) -> u64 {
        self.0.bits() + self.1.bits()
    }
    pub fn add(&mut self, b: &Self) {
        self.0 += &b.0;
        self.1 += &b.1;
    }
    pub fn times(&self, b: &Self) -> Self {
        Self(&self.0 * &b.0, &self.1 * &b.1)
    }
    pub fn total(self) -> Total {
        Total {
            count: self.0,
            mass: self.1,
        }
    }
}

pub type Factor = [Bin; 8];
pub fn prior() -> Factor {
    std::array::from_fn(|i: usize| {
        Bin::of(
            1,
            if i.count_ones().is_multiple_of(2) {
                3
            } else {
                1
            },
        )
    })
}
pub fn k() -> [bool; 8] {
    std::array::from_fn(|i| i % 2 == 1)
}
#[derive(Clone, Serialize)]
pub struct Product(Vec<Factor>);

impl Product {
    pub fn new(blocks: Vec<Factor>) -> Option<Self> {
        if blocks
            .iter()
            .flatten()
            .any(|r| r.0.bits() == 0 && r.1.bits() != 0)
        {
            return None;
        }
        Some(Self(blocks))
    }
    pub fn factors(&self) -> &[Factor] {
        &self.0
    }
    pub fn bits(&self) -> u64 {
        self.0.iter().flatten().map(Bin::bits).sum()
    }
    pub fn hold_or_pulse(&mut self, i: usize, pulse: bool) -> Option<()> {
        let f = self.0.get_mut(i)?;
        if pulse {
            f.swap(4, 5);
            f.swap(6, 7)
        }
        Some(())
    }
    pub fn keep(&mut self, i: usize, mask: [bool; 8]) -> Option<()> {
        let f = self.0.get_mut(i)?;
        for (v, b) in f.iter_mut().zip(mask) {
            if !b {
                *v = Bin::default()
            }
        }
        Some(())
    }
    /// A local supplied kernel including outcome conditioning.
    pub fn local(&mut self, i: usize, rows: &[Vec<(usize, Bin)>]) -> Option<()> {
        if rows.len() != 8
            || rows
                .iter()
                .flatten()
                .any(|(x, b)| *x >= 8 || b.0.bits() == 0 && b.1.bits() != 0)
        {
            return None;
        }
        let f = self.0.get_mut(i)?;
        let mut next = Factor::default();
        for (b, edges) in f.iter().zip(rows) {
            for (j, coeff) in edges {
                next[*j].add(&b.times(coeff));
            }
        }
        *f = next;
        Some(())
    }
    pub fn ask(&self, i: usize, mask: [bool; 8]) -> Option<Answer> {
        let f = self.0.get(i)?;
        let mut rest = Bin::of(1, 1);
        for (j, block) in self.0.iter().enumerate() {
            if j == i {
                continue;
            }
            let mut sub = Bin::default();
            for v in block {
                sub.add(v)
            }
            rest = rest.times(&sub);
        }
        let mut pair = [Bin::default(), Bin::default()];
        for (v, b) in f.iter().zip(mask) {
            pair[b as usize].add(v)
        }
        Some(Answer {
            yes: pair[1].times(&rest).total(),
            no: pair[0].times(&rest).total(),
        })
    }
    /// A snapshot oracle with a caller-supplied bound on allocated rows.
    pub fn expand(&self, budget: usize) -> Option<Vec<Bin>> {
        let mut v = vec![Bin::of(1, 1)];
        if budget == 0 {
            return None;
        }
        for f in &self.0 {
            let n = v.len().checked_mul(8)?;
            if n > budget {
                return None;
            }
            let mut next = Vec::with_capacity(n);
            for a in f {
                for b in &v {
                    next.push(a.times(b));
                }
            }
            v = next;
        }
        Some(v)
    }
}
