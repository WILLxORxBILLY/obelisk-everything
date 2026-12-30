//! Binary affine views, at most 128 history bits. No expansion into assignments.
use blueprint_cyclic::Graph;
use num_bigint::BigInt as Z;
use std::collections::BTreeMap;

#[derive(Clone)]
pub struct Affine {
    variables: u32,
    equations: BTreeMap<u32, (u128, bool)>,
    empty: bool,
}
#[derive(Debug, PartialEq, Eq)]
pub struct Cut {
    /// Basis of common linear forms modulo conditioned equations.
    pub forms: Vec<u128>,
    /// Each supported joint cell has 2^free preimages for uniform occurrences.
    pub free: u32,
}
impl Affine {
    pub fn new(variables: u32) -> Self {
        assert!(variables <= 128);
        Self {
            variables,
            equations: BTreeMap::new(),
            empty: false,
        }
    }
    fn reduce(&self, mut form: u128, mut rhs: bool) -> (u128, bool) {
        assert!(128 - form.leading_zeros() <= self.variables);
        for (&i, &(row, b)) in self.equations.iter().rev() {
            if form >> i & 1 == 1 {
                form ^= row;
                rhs ^= b;
            }
        }
        (form, rhs)
    }
    pub fn keep(&mut self, form: u128, rhs: bool) {
        let (form, rhs) = self.reduce(form, rhs);
        if form == 0 {
            self.empty |= rhs;
        } else {
            self.equations
                .insert(127 - form.leading_zeros(), (form, rhs));
        }
    }
    pub fn dimension(&self) -> Option<u32> {
        (!self.empty).then_some(self.variables - self.equations.len() as u32)
    }
    pub fn cut(&self, left: &[u128], right: &[u128]) -> Option<Cut> {
        self.dimension()?;
        // Reduce to the free-variable coordinates. The offsets translate labels.
        let mut joint = Self::new(self.variables);
        for &a in left {
            joint.keep(self.reduce(a, false).0, false);
        }
        let mut y = Self::new(self.variables);
        let mut forms = vec![];
        for &b in right {
            let form = self.reduce(b, false).0;
            y.keep(form, false);
        }
        let mut basis = joint
            .equations
            .iter()
            .map(|(&i, &(a, _))| (i, (a, 0u128)))
            .collect::<BTreeMap<_, _>>();
        for &(b, _) in y.equations.values() {
            let (mut v, mut w) = (b, b);
            for (&i, &(u, t)) in basis.iter().rev() {
                if v >> i & 1 == 1 {
                    v ^= u;
                    w ^= t;
                }
            }
            if v == 0 {
                assert_ne!(w, 0);
                forms.push(w);
            } else {
                basis.insert(127 - v.leading_zeros(), (v, w));
            }
        }
        Some(Cut {
            forms,
            free: self.dimension()? - basis.len() as u32,
        })
    }
}

/// Given positive v with every raw fibre <= q*v, return the critical core.
/// An empty list certifies strict drop below q. No previous-width rows here.
pub fn core(g: &Graph, v: &[Z], q: usize) -> Result<Vec<usize>, &'static str> {
    if q == 0 || v.len() != g.n() || v.iter().any(|c| c <= &Z::ZERO) {
        return Err("invalid bound");
    }
    let mut tight = vec![];
    for row in g.rows() {
        let sum = row.sources.iter().map(|&s| &v[s]).sum::<Z>();
        let cap = &v[row.target] * q;
        if sum > cap {
            return Err("bound violated");
        }
        if sum == cap {
            tight.push(row);
        }
    }
    let mut live = vec![true; g.n()];
    loop {
        let mut next = vec![false; g.n()];
        for row in &tight {
            if row.sources.iter().all(|&s| live[s]) {
                next[row.target] = true;
            }
        }
        if next == live {
            break;
        }
        live = next;
    }
    Ok((0..g.n()).filter(|&i| live[i]).collect())
}
