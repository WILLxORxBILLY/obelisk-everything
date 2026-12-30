//! Independent gap decoder and exact continuation records.
mod independent;
pub use independent::Independent;

#[derive(Clone, Copy, Debug, PartialEq, Eq, Hash, Ord, PartialOrd)]
pub enum Force {
    Is,
    Isnt,
    Both,
    Neither,
}
impl Force {
    pub fn sides(yes: bool, no: bool) -> Self {
        match (yes, no) {
            (true, false) => Self::Is,
            (false, true) => Self::Isnt,
            (true, true) => Self::Both,
            (false, false) => Self::Neither,
        }
    }
}
pub type Reading = [(usize, bool)];
fn normalize(width: usize, query: &Reading) -> Option<Vec<(usize, bool)>> {
    let mut v = query.to_vec();
    assert!(v.iter().all(|&(i, _)| i < width), "position outside record");
    v.sort_unstable();
    v.dedup();
    if v.windows(2).any(|w| w[0].0 == w[1].0) {
        None
    } else {
        Some(v)
    }
}
mod record;
pub use record::{Actual, Answer, Edge, Mode, Record, Total, MAX_SITES};
mod exchange;
pub use exchange::Exchange;
mod gaps;
pub use gaps::{Plan, Track};
