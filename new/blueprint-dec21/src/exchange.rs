use crate::{Edge, Independent, Record};

/// A cost-two transposition between distinct visible ternary words.
/// Coordinates are normalized half-sites, site 0 first.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Exchange {
    width: usize,
    fixed: Vec<usize>,
    intervals: Vec<(usize, usize)>,
}
impl Exchange {
    pub fn between(x: &[usize], y: &[usize]) -> Option<Self> {
        if x.len() != y.len() || x.iter().chain(y).any(|&v| v >= 3) {
            return None;
        }
        let a = (0..x.len()).find(|&i| x[i] != y[i])?;
        let b = (0..x.len()).rfind(|&i| x[i] != y[i])? + 1;
        let u = 3 - x[a] - y[a];
        for i in a..b {
            if y[i] != if x[i] == u { u } else { 3 - u - x[i] } {
                return None;
            }
        }
        let (mut l, mut r) = (a, b);
        while l > 0 && x[l - 1] == u {
            l -= 1
        }
        while r < x.len() && x[r] == u {
            r += 1
        }
        let mut fixed = Vec::new();
        let mut difference = false;
        for j in 0..x.len() {
            if j != 0 {
                difference ^= (x[j - 1] == x[j]) ^ (y[j - 1] == y[j]);
            }
            // Convert the left extension from suffix to prefix.
            if difference ^ ((l..b).contains(&j)) {
                fixed.extend([2 * j, 2 * j + 1]);
            }
        }
        let intervals = [(2 * l, 2 * a), (2 * b, 2 * r)]
            .into_iter()
            .filter(|&(i, j)| i < j)
            .collect();
        Some(Self {
            width: 2 * x.len(),
            fixed,
            intervals,
        })
    }
    pub fn choices(&self) -> usize {
        self.intervals.iter().map(|&(i, j)| j - i + 1).product()
    }
    /// Mixed radix enumeration of *one* sector's microscopic alternatives.
    pub fn mask(&self, mut index: usize) -> Option<Vec<usize>> {
        if index >= self.choices() {
            return None;
        }
        let mut mask = vec![false; self.width];
        for &i in &self.fixed {
            mask[i] = true;
        }
        for &(l, h) in &self.intervals {
            let radix = h - l + 1;
            for b in &mut mask[l..l + index % radix] {
                *b ^= true;
            }
            index /= radix;
        }
        Some((0..self.width).filter(|&i| mask[i]).collect())
    }
    /// The rank tuple, dependence, next mode and weight are supplied inputs.
    pub fn joint(&self, from: u32, to: u32, indices: &[usize], weight: u64) -> Option<Edge> {
        let mut flips = vec![];
        for (sector, &index) in indices.iter().enumerate() {
            flips.extend(
                self.mask(index)?
                    .into_iter()
                    .map(|i| sector * self.width + i),
            );
        }
        Some(Edge::new(from, to, flips, weight))
    }
    /// Append the factorization without expanding a sector product.
    pub fn append(&self, bank: &mut Independent, offset: usize) {
        assert!(offset <= bank.width() && self.width <= bank.width() - offset);
        for &i in &self.fixed {
            bank.flip(offset + i);
        }
        for &(l, h) in &self.intervals {
            bank.prefix(offset + l, offset + h);
        }
    }
    pub fn uniform(&self, r: &Record, offset: usize) -> Record {
        assert!(offset <= r.width() && self.width <= r.width() - offset);
        let mut s = r.translate(&self.fixed.iter().map(|&i| i + offset).collect::<Vec<_>>());
        for &(l, h) in &self.intervals {
            s = s.prefix(offset + l, &vec![1; h - l + 1]);
        }
        s
    }
}
