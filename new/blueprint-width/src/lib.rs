//! Exact weighted evaluation on the existing prefix language.
//! API inputs use zero-based absolute sites. No physical word is materialized.
use blueprint::{Answer, Reading, Total};
use num_bigint::BigUint;
use serde::{Deserialize, Serialize};
use std::collections::{BTreeMap, BTreeSet};
mod checkpoint;
mod sweep;
pub use sweep::Stats;

#[derive(Clone, Debug, PartialEq, Eq, Ord, PartialOrd, Serialize, Deserialize)]
enum Profile {
    Unit,
    Weights(Vec<u64>),
    Residual(Vec<(BigUint, BigUint)>),
}

impl Profile {
    fn sum(&self, a: usize, b: usize) -> Total {
        let count = BigUint::from(b - a);
        match self {
            Self::Unit => Total {
                mass: count.clone(),
                count,
            },
            Self::Weights(w) => Total {
                count,
                mass: w[a..b].iter().copied().map(BigUint::from).sum(),
            },
            Self::Residual(v) => Total {
                count: v[a..b].iter().map(|x| &x.0).sum(),
                mass: v[a..b].iter().map(|x| &x.1).sum(),
            },
        }
    }
}

/// One class of independent stops. Only the most recent stop can be reused.
/// An incidence (row,t) contributes [j >= t] to a retained equality.
#[derive(Clone, Debug, PartialEq, Eq, Serialize, Deserialize)]
struct Column {
    n: usize,
    profile: Profile,
    origins: BTreeSet<usize>,
    incidence: Vec<(usize, usize)>,
}

#[derive(Clone, Debug, PartialEq, Eq, Serialize, Deserialize)]
pub struct Wide {
    width: usize,
    length: usize,
    columns: Vec<Column>,
    required: Vec<bool>,
    // Fixed translation is removed when making a test. It does not alter the stops.
    translation: BTreeSet<usize>,
}
fn toggle(s: &mut BTreeSet<usize>, x: usize) {
    if !s.insert(x) {
        s.remove(&x);
    }
}
impl Wide {
    pub fn new(width: usize, length: usize) -> Self {
        assert!(length <= width && length < usize::MAX);
        Self {
            width,
            length,
            columns: vec![],
            required: vec![],
            translation: BTreeSet::new(),
        }
    }
    pub fn draw(&mut self, origins: &[usize], weights: &[u64]) {
        assert_eq!(weights.len(), self.length + 1);
        if weights.iter().all(|&w| w == 1) {
            self.uniform(origins);
        } else {
            self.append(origins, Profile::Weights(weights.to_vec()));
        }
    }
    pub fn uniform(&mut self, origins: &[usize]) {
        self.append(origins, Profile::Unit);
    }
    fn append(&mut self, origins: &[usize], profile: Profile) {
        assert!(origins.iter().all(|&i| i <= self.width - self.length));
        // Once a new draw arrives, the former last stop has no separate
        // future input port. Collapse it only if its filters also agree.
        if let Some(old) = self.columns.pop() {
            if let Some(c) = self.columns.iter_mut().find(|c| {
                c.origins == old.origins && c.profile == old.profile && c.incidence == old.incidence
            }) {
                c.n += 1;
            } else {
                self.columns.push(old);
            }
        }
        self.columns.push(Column {
            n: 1,
            profile,
            origins: BTreeSet::new(),
            incidence: vec![],
        });
        self.reuse(origins);
    }
    pub fn reuse(&mut self, origins: &[usize]) {
        assert!(origins.iter().all(|&i| i <= self.width - self.length));
        let c = self.columns.last_mut().expect("no previously drawn stop");
        for &i in origins {
            toggle(&mut c.origins, i);
        }
    }
    pub fn flip(&mut self, site: usize) {
        assert!(site < self.width);
        toggle(&mut self.translation, site);
    }
    pub fn keep(&mut self, q: &Reading) {
        assert!(q.iter().all(|&(x, _)| x < self.width));
        if self.align(q) {
            return;
        }
        for &(x, value) in q {
            let row = self.required.len();
            self.required.push(value ^ self.translation.contains(&x));
            for c in &mut self.columns {
                // Thresholds within a row in increasing order.
                for &l in c.origins.range(..=x).rev() {
                    if x - l >= self.length {
                        break;
                    }
                    c.incidence.push((row, x - l + 1));
                }
            }
        }
    }
    pub fn total(&self) -> Total {
        self.evaluate().0
    }
    pub fn ask(&self, q: &Reading) -> Answer {
        self.inspect(q).0
    }
    /// Statistics refer to the positive joint event. The query never
    /// changes the saved state. The negative side stays inside the filter.
    pub fn inspect(&self, q: &Reading) -> (Answer, Stats) {
        let all = self.total();
        let mut with = self.clone();
        with.keep(q);
        let (yes, stats) = with.evaluate();
        let no = Total {
            count: all.count - &yes.count,
            mass: all.mass - &yes.mass,
        };
        (Answer { yes, no }, stats)
    }
    pub fn save(&self) -> String {
        serde_json::to_string(&("obl-prefix-v1", self)).unwrap()
    }
    pub fn load(data: &str) -> Option<Self> {
        let (tag, s): (String, Self) = serde_json::from_str(data).ok()?;
        if tag != "obl-prefix-v1"
            || s.length > s.width
            || s.length == usize::MAX
            || s.columns.last().is_some_and(|c| c.n != 1)
            || s.translation.iter().any(|&i| i >= s.width)
        {
            return None;
        }
        for c in &s.columns {
            if c.n == 0
                || c.n == usize::MAX
                || c.origins.iter().any(|&l| l > s.width - s.length)
                || matches!(&c.profile,Profile::Weights(w) if w.len()!=s.length+1)
                || matches!(&c.profile,Profile::Residual(v) if v.len()!=s.length+1 || c.n!=1 || v.iter().any(|(n,w)|n.bits()==0 && w.bits()>0))
                || c.incidence
                    .iter()
                    .any(|&(r, t)| r >= s.required.len() || t == 0 || t > s.length)
                || c.incidence.windows(2).any(|w| w[0] >= w[1])
            {
                return None;
            }
        }
        (s.save() == data).then_some(s)
    }
}
