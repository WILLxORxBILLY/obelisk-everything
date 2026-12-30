use crate::{normalize, Force, Reading};
use std::cmp::Reverse;
use std::collections::{BTreeMap, BinaryHeap};

/// Even length means odd many stops. Store support count and parity separately.
#[derive(Clone, Debug)]
pub struct Independent {
    shift: Vec<bool>,
    bank: BTreeMap<(usize, usize), (usize, bool)>,
}
impl Independent {
    pub fn new(width: usize) -> Self {
        Self {
            shift: vec![false; width],
            bank: BTreeMap::new(),
        }
    }
    pub fn flip(&mut self, i: usize) {
        self.shift[i] ^= true;
    }
    pub fn prefix(&mut self, lo: usize, hi: usize) {
        assert!(lo < hi && hi <= self.shift.len() && (hi - lo).is_multiple_of(2));
        let (n, odd) = self.bank.entry((lo, hi)).or_default();
        *n = (*n + 1).min(hi - lo);
        *odd ^= true;
    }
    pub fn width(&self) -> usize {
        self.shift.len()
    }
    pub fn entries(&self) -> usize {
        self.bank.len()
    }
    pub fn event(&self, query: &Reading) -> (bool, bool) {
        let Some(q) = normalize(self.shift.len(), query) else {
            return (false, false);
        };
        (self.possible(&q), self.odd(&q))
    }
    pub fn force(&self, condition: &Reading, query: &Reading) -> Force {
        let test = |v: &Reading| normalize(self.shift.len(), v).is_some_and(|q| self.possible(&q));
        let mut v = condition.to_vec();
        v.extend(query);
        let yes = test(&v);
        v.truncate(condition.len());
        let no = query.iter().any(|&(i, b)| {
            v.push((i, !b));
            let ok = test(&v);
            v.pop();
            ok
        });
        Force::sides(yes, no)
    }
    // A local prefix [l,t) XORs global prefixes ending at l and t.
    // Gap zero accounts for the empty prefix.
    fn boundary(&self, q: &Reading) -> Vec<bool> {
        let mut d = vec![false; q.len() + 1];
        for (j, &(i, b)) in q.iter().enumerate() {
            let bit = b ^ self.shift[i];
            d[j] ^= bit;
            d[j + 1] ^= bit;
        }
        d
    }
    fn possible(&self, q: &Reading) -> bool {
        let mut d = self.boundary(q);
        let mut spans = Vec::new();
        for (&(lo, hi), &(copies, _)) in &self.bank {
            let a = q.partition_point(|&(i, _)| i < lo);
            let b = q.partition_point(|&(i, _)| i < hi);
            d[a] ^= copies % 2 == 1;
            spans.extend(std::iter::repeat_n((a, b), copies));
        }
        for (j, b) in d.into_iter().enumerate() {
            if b {
                spans.push((j, j));
            }
        }
        pairs(spans)
    }
    fn odd(&self, q: &Reading) -> bool {
        let mut d = self.boundary(q);
        let k = q.len() + 1;
        let mut mat = vec![vec![false; k]; k];
        for (&(lo, hi), &(_, odd)) in &self.bank {
            if !odd {
                continue;
            }
            let a = q.partition_point(|&(i, _)| i < lo);
            d[a] ^= true;
            let mut row = Vec::new();
            let mut start = lo;
            for (j, &(i, _)) in q.iter().enumerate().skip(a) {
                if i >= hi {
                    break;
                }
                if (i - start) % 2 == 0 {
                    row.push(j);
                }
                start = i + 1;
            }
            if (hi - start) % 2 == 0 {
                row.push(q.partition_point(|&(i, _)| i < hi));
            }
            for &i in &row {
                for &j in &row {
                    mat[i][j] ^= true;
                }
            }
        }
        for (i, b) in d.into_iter().enumerate() {
            mat[i][i] ^= !b;
        }
        nonsingular(mat)
    }
}

// Sweep by left endpoint. Every eligible partner of the earliest finisher
// contains its right endpoint. Among these choose the earliest to finish.
fn pairs(mut spans: Vec<(usize, usize)>) -> bool {
    spans.sort_unstable();
    let mut it = spans.into_iter().peekable();
    let mut ends = BinaryHeap::new();
    loop {
        if ends.is_empty() {
            let Some((_, r)) = it.next() else { return true };
            ends.push(Reverse(r));
        }
        while let Some(&(l, r)) = it.peek() {
            if l > ends.peek().unwrap().0 {
                break;
            }
            ends.push(Reverse(r));
            it.next();
        }
        ends.pop();
        if ends.pop().is_none() {
            return false;
        }
    }
}
fn nonsingular(mut a: Vec<Vec<bool>>) -> bool {
    for j in 0..a.len() {
        let Some(p) = (j..a.len()).find(|&i| a[i][j]) else {
            return false;
        };
        a.swap(p, j);
        let (done, left) = a.split_at_mut(j + 1);
        for row in left {
            if row[j] {
                for (x, y) in row[j..].iter_mut().zip(&done[j][j..]) {
                    *x ^= *y;
                }
            }
        }
    }
    true
}
