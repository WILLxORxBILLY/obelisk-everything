use num_bigint::{BigInt as Z, Sign};

#[derive(Clone)]
pub(crate) struct Chart {
    f: Vec<Z>,
    b: Vec<Z>,
    offset: Z,
}

fn apply(m: &[Z], x: &Z) -> Z {
    let mut out = Z::ZERO;
    for (i, r) in m.iter().enumerate() {
        if (r & x).magnitude().count_ones() & 1 != 0 {
            out.set_bit(i as u64, true)
        }
    }
    out
}

impl Chart {
    // Complete the actual target rows to a basis. Companion rows track
    // which transformed coordinates reconstruct each source coordinate.
    pub(crate) fn new(n: usize, rows: Vec<Z>, offset: Z) -> Result<Self, String> {
        if offset.sign() == Sign::Minus || offset.bits() > rows.len() as u64 {
            return Err("bad translation".into());
        }
        let k = rows.len();
        let mut f = vec![];
        let mut pivots = vec![None; n];
        for (j, r) in rows
            .into_iter()
            .chain((0..n).map(|i| Z::from(1) << i))
            .enumerate()
        {
            if r.sign() == Sign::Minus || r.bits() > n as u64 {
                return Err("bad row".into());
            }
            let mut a = r.clone();
            let mut b: Z = Z::from(1) << f.len();
            while a != Z::ZERO {
                let i = (a.bits() - 1) as usize;
                if let Some((s, u)) = &pivots[i] {
                    a ^= s;
                    b ^= u;
                } else {
                    pivots[i] = Some((a.clone(), b.clone()));
                    f.push(r);
                    break;
                }
            }
            if a == Z::ZERO && j < k {
                return Err("target not covered".into());
            }
        }
        let mut back = vec![];
        for (a, mut b) in pivots.into_iter().flatten() {
            b ^= apply_transpose(&back, &a);
            back.push(b);
        }
        assert_eq!(back.len(), n);
        Ok(Self { f, b: back, offset })
    }
    pub(crate) fn forward(&self, x: &Z) -> Z {
        apply(&self.f, x) ^ &self.offset
    }
    pub(crate) fn inverse(&self, y: &Z) -> Z {
        apply(&self.b, &(y ^ &self.offset))
    }
}

fn apply_transpose(m: &[Z], a: &Z) -> Z {
    let mut b = Z::ZERO;
    for (i, r) in m.iter().enumerate() {
        if a.bit(i as u64) {
            b ^= r;
        }
    }
    b
}
