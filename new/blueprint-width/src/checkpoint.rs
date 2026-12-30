use super::*;

impl Wide {
    /// If all effective draws use a common wiring and the first L pivot
    /// sites are present, solve for the stream of surviving-label parities.
    /// Return false when the ordinary multi-threshold sweep is needed.
    pub(super) fn align(&mut self, q: &Reading) -> bool {
        if self.length == 0 || q.len() < self.length {
            return false;
        }
        let mut masks = self
            .columns
            .iter()
            .map(|c| &c.origins)
            .filter(|s| !s.is_empty());
        let Some(origins) = masks.next() else {
            return false;
        };
        if masks.any(|s| s != origins) {
            return false;
        }
        let a = *origins.first().unwrap();
        let end = a + self.length;
        let want: BTreeMap<_, _> = q.iter().copied().collect();
        if (a..end).any(|x| !want.contains_key(&x)) {
            return false;
        }
        let mut bits = Vec::with_capacity(self.length);
        for x in a..end {
            let mut p = want[&x] ^ self.translation.contains(&x);
            for &l in origins.range(..=x).skip(1) {
                p ^= bits[x - l];
            }
            bits.push(p);
        }
        // Check every original reading, including conflicting duplicates
        // and sites beyond the pivot window.
        for &(x, value) in q {
            let got = origins
                .range(..=x)
                .rev()
                .take_while(|&&l| x - l < self.length)
                .fold(self.translation.contains(&x), |p, &l| p ^ bits[x - l]);
            if got != value {
                self.required.push(true); // unsatisfiable empty XOR
                return true;
            }
        }
        let row = self.required.len();
        self.required.extend(bits);
        for col in &mut self.columns {
            if !col.origins.is_empty() {
                col.incidence
                    .extend((0..self.length).map(|i| (row + i, i + 1)));
            }
        }
        true
    }

    /// Exactly the effect of keep on a complete reading. Re-express the
    /// survivors by fixed visible word and one (count,mass) bin per last j.
    /// Requires L+1 evaluations; use keep to avoid materializing the bins.
    pub fn checkpoint(&self, word: &[bool]) -> Self {
        assert_eq!(self.width, word.len());
        let q: Vec<_> = word.iter().copied().enumerate().collect();
        let mut filtered = self.clone();
        filtered.keep(&q);
        let mut out = Self::new(self.width, self.length);
        out.translation = q.iter().filter_map(|&(i, b)| b.then_some(i)).collect();
        let Some(last) = filtered.columns.pop() else {
            if !filtered.total().possible() {
                out.required.push(true);
            }
            return out;
        };
        // With j fixed, contributions of the last stop are constants.
        // Adjust the rows incrementally in increasing j.
        let mut events = last.incidence;
        events.sort_unstable_by_key(|&(_, t)| t);
        let mut it = events.into_iter().peekable();
        let mut bins = Vec::with_capacity(self.length + 1);
        for j in 0..=self.length {
            while let Some(&(r, t)) = it.peek() {
                if t > j {
                    break;
                }
                filtered.required[r] ^= true;
                it.next();
            }
            let x = filtered.total();
            let y = last.profile.sum(j, j + 1);
            bins.push((x.count * y.count, x.mass * y.mass));
        }
        out.columns.push(Column {
            n: 1,
            profile: Profile::Residual(bins),
            origins: BTreeSet::new(),
            incidence: vec![],
        });
        out
    }
}
