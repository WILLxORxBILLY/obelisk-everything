//! One retained binary actor. Targets are conditionally independent given it.
//! A keep is applied to the existing ledger. No target is resampled.
use blueprint_realization::product::Bin;
#[derive(Clone)]
pub struct Hub {
    root: [Bin; 2],
    leaves: Vec<[[Bin; 2]; 2]>,
}
impl Hub {
    pub fn new(root: [Bin; 2], leaves: Vec<[[Bin; 2]; 2]>) -> Option<Self> {
        if root
            .iter()
            .chain(leaves.iter().flatten().flatten())
            .any(|b| b.0.bits() == 0 && b.1.bits() > 0)
        {
            return None;
        }
        Some(Self { root, leaves })
    }
    pub fn pulse(&mut self, j: usize) -> Option<()> {
        self.leaves.get_mut(j)?[1].swap(0, 1);
        Some(())
    }
    pub fn keep(&mut self, j: usize, test: impl Fn(usize, usize) -> bool) -> Option<()> {
        for (u, row) in self.leaves.get_mut(j)?.iter_mut().enumerate() {
            for (y, b) in row.iter_mut().enumerate() {
                if !test(u, y) {
                    *b = Bin::default()
                }
            }
        }
        Some(())
    }
    pub fn ask(&self, j: usize, test: impl Fn(usize, usize) -> bool) -> Option<[Bin; 2]> {
        self.leaves.get(j)?;
        let mut pair = [Bin::default(), Bin::default()];
        for u in 0..2 {
            let mut sub = self.root[u].clone();
            for (i, f) in self.leaves.iter().enumerate() {
                if i != j {
                    let mut t = f[u][0].clone();
                    t.add(&f[u][1]);
                    sub = sub.times(&t)
                }
            }
            for y in 0..2 {
                pair[test(u, y) as usize].add(&sub.times(&self.leaves[j][u][y]));
            }
        }
        Some(pair)
    }
}
