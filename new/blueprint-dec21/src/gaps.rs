//! Persistent weighted stop decoder on a declared set of observable sites.
//! A single draw can drive multiple sectors and later, differently wired uses.
use crate::{Answer, Edge, Reading, Record, Total, MAX_SITES};
use num_bigint::BigUint;
use std::collections::BTreeSet;

#[derive(Debug)]
struct Gap {
    start: usize,
    end: usize,
    masks: Vec<Vec<usize>>,
}

#[derive(Debug)]
pub struct Plan {
    schema: String,
    sites: Vec<usize>,
    length: usize,
    gaps: Vec<Gap>,
    uses: usize,
}

impl Plan {
    /// Each use lists absolute starts of prefixes toggled by the SAME stop j.
    /// Stop values run from 0 through length inclusive. All future sites and
    /// wiring variants that can inspect this j are supplied before drawing.
    pub fn new(width: usize, sites: &[usize], length: usize, uses: &[Vec<usize>]) -> Option<Self> {
        if sites.len() > MAX_SITES
            || sites.iter().any(|&i| i >= width)
            || sites.windows(2).any(|w| w[0] >= w[1])
            || uses.is_empty()
            || length > width
        {
            return None;
        }
        let mut cuts = BTreeSet::from([0, length.checked_add(1)?]);
        for starts in uses {
            for &l in starts {
                if l > width - length {
                    return None;
                }
                for &i in sites {
                    if i >= l && i - l < length {
                        cuts.insert(i - l + 1);
                    }
                }
            }
        }
        if cuts.len() > u32::MAX as usize {
            return None;
        }
        let cuts: Vec<_> = cuts.into_iter().collect();
        let gaps = cuts
            .windows(2)
            .map(|p| {
                let (start, end) = (p[0], p[1]);
                let masks = uses
                    .iter()
                    .map(|origins| {
                        sites
                            .iter()
                            .enumerate()
                            .filter_map(|(k, &i)| {
                                let odd = origins
                                    .iter()
                                    .fold(false, |b, &l| b ^ (i >= l && i - l < start));
                                odd.then_some(k)
                            })
                            .collect()
                    })
                    .collect();
                Gap { start, end, masks }
            })
            .collect();
        let schema = serde_json::json!(["joint-stops-1", width, sites, length, uses]).to_string();
        Some(Self {
            schema,
            sites: sites.to_vec(),
            length,
            gaps,
            uses: uses.len(),
        })
    }
    pub fn gap_count(&self) -> usize {
        self.gaps.len()
    }
    pub fn origin(&self) -> Track<'_> {
        Track {
            plan: self,
            record: Record::origin(self.sites.len()),
        }
    }
    pub fn load(&self, encoded: &str) -> Option<Track<'_>> {
        let record = Record::load(&self.schema, encoded)?;
        if record.width() != self.sites.len()
            || record.labels().any(|m| m as usize > self.gaps.len())
            || (record.modes() > 1 && record.labels().any(|m| m == 0))
        {
            return None;
        }
        Some(Track { plan: self, record })
    }
    fn project(&self, q: &Reading) -> Option<Vec<(usize, bool)>> {
        q.iter()
            .map(|&(i, b)| Some((self.sites.binary_search(&i).ok()?, b)))
            .collect()
    }
}

#[derive(Clone, Debug)]
pub struct Track<'p> {
    plan: &'p Plan,
    record: Record,
}
impl Track<'_> {
    pub fn save(&self) -> String {
        self.record.save(&self.plan.schema)
    }
    pub fn total(&self) -> Total {
        self.record.total()
    }
    pub fn ask(&self, q: &Reading) -> Option<Answer> {
        Some(self.record.ask(&self.plan.project(q)?))
    }
    pub fn keep(&self, q: &Reading) -> Option<Self> {
        Some(Self {
            plan: self.plan,
            record: self.record.keep(&self.plan.project(q)?),
        })
    }
    /// Draw once and replace any previous stop. Mode 0 denotes no retained draw.
    /// For uniform draws no iteration over microscopic stops is required.
    pub fn draw(&self, op: usize, weights: Option<&[u64]>) -> Option<Self> {
        let plan = self.plan;
        if op >= plan.uses || weights.is_some_and(|w| w.len() != plan.length + 1) {
            return None;
        }
        let mut edges = vec![];
        for (j, g) in plan.gaps.iter().enumerate() {
            let n = g.end - g.start;
            let mass: BigUint = match weights {
                None => n.into(),
                Some(w) => w[g.start..g.end].iter().copied().map(BigUint::from).sum(),
            };
            for m in self.record.labels() {
                edges.push((
                    Edge {
                        from: m,
                        to: (j + 1) as u32,
                        flips: g.masks[op].clone(),
                        weight: mass.clone(),
                    },
                    n,
                ));
            }
        }
        let record = self.record.batches(edges.iter().map(|(e, n)| (e, *n)));
        Some(Self { plan, record })
    }
    /// Replay another use of the same stop. Filtered paths stay filtered.
    pub fn reuse(&self, op: usize) -> Option<Self> {
        if op >= self.plan.uses || self.record.labels().any(|m| m == 0) {
            return None;
        }
        let menu = self
            .record
            .labels()
            .map(|m| Edge::new(m, m, self.plan.gaps[m as usize - 1].masks[op].clone(), 1))
            .collect::<Vec<_>>();
        Some(Self {
            plan: self.plan,
            record: self.record.step(&menu),
        })
    }
}
