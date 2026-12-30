//! Observation-restricted receiver. Coordinates in queries are absolute.
//! The adapter accepts a full Wide checkpoint carrying a retained last length.
use blueprint::{Answer, Total};
use blueprint_width::Wide;
use num_bigint::BigUint;
use serde::{Deserialize, Serialize};
use std::collections::BTreeMap;

#[derive(Debug, Clone, Serialize, Deserialize, PartialEq, Eq)]
pub struct Contract {
    width: usize,
    length: usize,
    sites: Vec<usize>,
    uses: Vec<Vec<usize>>,
}
#[derive(Debug, Clone, Serialize, Deserialize, PartialEq, Eq, PartialOrd, Ord)]
struct Key {
    current: Vec<bool>,
    effects: Vec<Vec<bool>>,
}
#[derive(Debug, Clone, Serialize, Deserialize, PartialEq, Eq)]
struct Row {
    key: Key,
    count: BigUint,
    mass: BigUint,
}
#[derive(Debug, Clone, Serialize, Deserialize, PartialEq, Eq)]
pub struct Memory {
    spec: Contract,
    rows: Vec<Row>,
}
type Read = Vec<(usize, bool)>;
#[derive(Clone, Debug, PartialEq, Eq, PartialOrd, Ord)]
pub enum Step {
    Reuse(usize),
    Keep(Read),
    Flip(usize),
    Draw(usize, Vec<u64>),
}

impl Contract {
    pub fn new(
        width: usize,
        length: usize,
        sites: Vec<usize>,
        uses: Vec<Vec<usize>>,
    ) -> Option<Self> {
        let s = Self {
            width,
            length,
            sites,
            uses,
        };
        s.valid().then_some(s)
    }
    fn valid(&self) -> bool {
        self.length <= self.width
            && self.length < usize::MAX
            && self.sites.windows(2).all(|w| w[0] < w[1])
            && self.sites.iter().all(|x| *x < self.width)
            && self
                .uses
                .iter()
                .flatten()
                .all(|l| *l <= self.width - self.length)
    }
    fn effects(&self, j: usize) -> Vec<Vec<bool>> {
        self.uses
            .iter()
            .map(|u| {
                self.sites
                    .iter()
                    .map(|&x| u.iter().fold(false, |a, &l| a ^ (l <= x && x - l < j)))
                    .collect()
            })
            .collect()
    }
    fn translate(&self, q: &[(usize, bool)]) -> Option<Read> {
        q.iter()
            .map(|&(x, b)| Some((self.sites.binary_search(&x).ok()?, b)))
            .collect()
    }
}
// Read-only view of the existing public versioned save format. The input
// is a typed Wide, never unchecked JSON supplied by a caller.
#[derive(Deserialize)]
struct Saved {
    width: usize,
    length: usize,
    required: Vec<bool>,
    translation: Vec<usize>,
    columns: Vec<Column>,
}
#[derive(Deserialize)]
struct Column {
    n: usize,
    origins: Vec<usize>,
    incidence: Vec<(usize, usize)>,
    profile: Residual,
}
#[derive(Deserialize)]
enum Residual {
    Residual(Vec<(BigUint, BigUint)>),
}

fn add(map: &mut BTreeMap<Key, Total>, key: Key, count: BigUint, mass: BigUint) {
    if count.bits() == 0 {
        return;
    }
    let t = map.entry(key).or_default();
    t.count += count;
    t.mass += mass;
}
fn matches(k: &Key, q: &[(usize, bool)]) -> bool {
    q.iter().all(|&(i, b)| k.current[i] == b)
}
fn xor(k: &mut Key, i: usize) {
    for (x, &b) in k.current.iter_mut().zip(&k.effects[i]) {
        *x ^= b;
    }
}
fn rows(map: BTreeMap<Key, Total>) -> Vec<Row> {
    map.into_iter()
        .map(|(key, t)| Row {
            key,
            count: t.count,
            mass: t.mass,
        })
        .collect()
}

impl Memory {
    /// The old checkpoint evaluation consumes every earlier equation. No
    /// inferred constraints or extra observations are inserted here.
    pub fn from_pinned(p: &Wide, spec: Contract) -> Option<Self> {
        let (tag, s): (String, Saved) = serde_json::from_str(&p.save()).ok()?;
        if tag != "obl-prefix-v1"
            || !spec.valid()
            || s.width != spec.width
            || s.length != spec.length
            || !s.required.is_empty()
            || s.columns.len() != 1
        {
            return None;
        }
        let c = s.columns.into_iter().next()?;
        if c.n != 1 || !c.origins.is_empty() || !c.incidence.is_empty() {
            return None;
        }
        let Residual::Residual(bins) = c.profile;
        if bins.len() != spec.length + 1 {
            return None;
        }
        let current: Vec<_> = spec
            .sites
            .iter()
            .map(|x| s.translation.binary_search(x).is_ok())
            .collect();
        let mut map = BTreeMap::new();
        for (j, (n, w)) in bins.into_iter().enumerate() {
            if n.bits() == 0 {
                if w.bits() != 0 {
                    return None;
                }
                continue;
            }
            add(
                &mut map,
                Key {
                    current: current.clone(),
                    effects: spec.effects(j),
                },
                n,
                w,
            );
        }
        Some(Self {
            spec,
            rows: rows(map),
        })
    }
    pub fn bins(&self) -> usize {
        self.rows.len()
    }
    pub fn bits(&self) -> u64 {
        self.rows
            .iter()
            .map(|r| r.count.bits() + r.mass.bits())
            .sum()
    }
    pub fn save(&self) -> String {
        serde_json::to_string(&("obl-memory-v1", self)).unwrap()
    }
    /// Use with the expected contract. Checks canonical structure, not provenance.
    pub fn load(data: &str, expected: &Contract) -> Option<Self> {
        let (tag, s): (String, Self) = serde_json::from_str(data).ok()?;
        if tag != "obl-memory-v1"
            || !s.spec.valid()
            || s.spec != *expected
            || !s.rows.windows(2).all(|r| r[0].key < r[1].key)
        {
            return None;
        }
        for r in &s.rows {
            if r.count.bits() == 0
                || r.key.current.len() != s.spec.sites.len()
                || !(0..=s.spec.length).any(|j| s.spec.effects(j) == r.key.effects)
            {
                return None;
            }
        }
        (s.save() == data).then_some(s)
    }
    pub fn ask(&self, q: &[(usize, bool)]) -> Option<Answer> {
        let q = self.spec.translate(q)?;
        let mut a = Answer {
            yes: Total::default(),
            no: Total::default(),
        };
        for r in &self.rows {
            let t = if matches(&r.key, &q) {
                &mut a.yes
            } else {
                &mut a.no
            };
            t.count += &r.count;
            t.mass += &r.mass;
        }
        Some(a)
    }
    /// An undeclared operation fails before changing any row.
    pub fn step(&mut self, op: &Step) -> Option<()> {
        match op {
            Step::Keep(q) => {
                let q = self.spec.translate(q)?;
                self.rows.retain(|r| matches(&r.key, &q));
            }
            Step::Reuse(i) => {
                self.spec.uses.get(*i)?;
                for r in &mut self.rows {
                    xor(&mut r.key, *i)
                }
                self.rows.sort_unstable_by(|a, b| a.key.cmp(&b.key));
            }
            Step::Flip(x) => {
                let i = self.spec.sites.binary_search(x).ok()?;
                for r in &mut self.rows {
                    r.key.current[i] ^= true
                }
                self.rows.sort_unstable_by(|a, b| a.key.cmp(&b.key));
            }
            Step::Draw(i, w) => {
                self.spec.uses.get(*i)?;
                if w.len() != self.spec.length + 1 {
                    return None;
                }
                let mut map = BTreeMap::new();
                for (j, &weight) in w.iter().enumerate() {
                    let effects = self.spec.effects(j);
                    for r in &self.rows {
                        let mut key = Key {
                            current: r.key.current.clone(),
                            effects: effects.clone(),
                        };
                        xor(&mut key, *i);
                        add(&mut map, key, r.count.clone(), &r.mass * weight);
                    }
                }
                self.rows = rows(map);
            }
        }
        Some(())
    }
}
pub mod menu;
