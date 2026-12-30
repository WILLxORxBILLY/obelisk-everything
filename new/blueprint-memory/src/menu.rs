//! Explicit protocols can be strictly smaller than the joint contract.
//! A Book stores only terminal answers and the remaining permitted suffixes.
use super::{Contract, Memory, Read, Step};
use blueprint::{Answer, Force};
use num_bigint::BigUint;
use std::collections::BTreeMap;

#[derive(Debug, Clone, Copy, Eq, PartialEq, Ord, PartialOrd)]
pub enum View {
    Count,
    Mass,
    Parity,
    Support,
    Force,
    YesSupport,
}
#[derive(Debug, Clone, Eq, PartialEq, Ord, PartialOrd)]
pub enum Value {
    Count(BigUint, BigUint),
    Mass(BigUint, BigUint),
    Parity(bool, bool),
    Support(bool, bool),
    Verdict(Force),
    YesSupport(bool),
}
impl View {
    /// Pair order is always (yes, no).
    pub fn read(self, a: Answer) -> Value {
        match self {
            Self::Count => Value::Count(a.yes.count, a.no.count),
            Self::Mass => Value::Mass(a.yes.mass, a.no.mass),
            Self::Parity => Value::Parity(a.yes.odd(), a.no.odd()),
            Self::Support => Value::Support(a.yes.possible(), a.no.possible()),
            Self::Force => Value::Verdict(a.force()),
            Self::YesSupport => Value::YesSupport(a.yes.possible()),
        }
    }
}
#[derive(Debug, Clone, Eq, PartialEq, Ord, PartialOrd)]
pub struct Inquiry(pub Vec<Step>, pub Read, pub View);
#[derive(Debug, Clone, Eq, PartialEq)]
pub struct Book {
    spec: Contract,
    replies: BTreeMap<Inquiry, Value>,
}

impl Book {
    pub fn compile(source: &Memory, menu: &[Inquiry]) -> Option<Self> {
        let mut replies = BTreeMap::new();
        for item in menu {
            let Inquiry(plan, q, view) = item;
            let mut temp = source.clone();
            for s in plan {
                temp.step(s)?;
            }
            replies.insert(item.clone(), view.read(temp.ask(q)?));
        }
        Some(Self {
            spec: source.spec.clone(),
            replies,
        })
    }
    pub fn ask(&self, q: &[(usize, bool)], view: View) -> Option<&Value> {
        self.replies.get(&Inquiry(vec![], q.to_vec(), view))
    }
    /// A successful operation consumes one declared prefix. A new menu
    /// cannot be introduced through the residual interface.
    pub fn resume(&self, step: &Step) -> Option<Self> {
        let replies: BTreeMap<_, _> = self
            .replies
            .iter()
            .filter_map(|(Inquiry(plan, q, v), value)| {
                let (s, rest) = plan.split_first()?;
                (s == step).then(|| (Inquiry(rest.to_vec(), q.clone(), *v), value.clone()))
            })
            .collect();
        (!replies.is_empty()).then(|| Self {
            spec: self.spec.clone(),
            replies,
        })
    }
}

impl Memory {
    /// Project an existing receiver to a narrower, jointly accessible menu.
    /// Reuse indices in the result refer to the new menu.
    pub fn narrow(&self, child: Contract) -> Option<Self> {
        if self.spec.width != child.width || self.spec.length != child.length || !child.valid() {
            return None;
        }
        let positions: Vec<usize> = child
            .sites
            .iter()
            .map(|x| self.spec.sites.binary_search(x).ok())
            .collect::<Option<_>>()?;
        let uses: Vec<usize> = child
            .uses
            .iter()
            .map(|u| self.spec.uses.iter().position(|r| r == u))
            .collect::<Option<_>>()?;
        let project = |w: &[bool]| positions.iter().map(|&i| w[i]).collect();
        let mut map = BTreeMap::new();
        for r in &self.rows {
            let k = super::Key {
                current: project(&r.key.current),
                effects: uses.iter().map(|&i| project(&r.key.effects[i])).collect(),
            };
            super::add(&mut map, k, r.count.clone(), r.mass.clone());
        }
        Some(Self {
            spec: child,
            rows: super::rows(map),
        })
    }
}
