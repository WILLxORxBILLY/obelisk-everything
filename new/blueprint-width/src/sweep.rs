use super::*;

#[derive(Clone, Debug, Default)]
pub struct Stats {
    pub populations: usize,
    pub cuts: usize,
    pub peak_states: usize,
    pub pending_peak: usize,
    pub envelope: BigUint,
}
#[derive(Clone, Default, PartialEq, Eq, PartialOrd, Ord)]
struct State {
    alive: Vec<usize>,
    // Store only true partial XORs. The pending row set is common to the layer.
    odd: BTreeSet<usize>,
}
type Layer = BTreeMap<State, Total>;

fn one() -> Total {
    Total {
        count: 1u8.into(),
        mass: 1u8.into(),
    }
}
fn scale(x: &Total, y: &Total) -> Total {
    Total {
        count: &x.count * &y.count,
        mass: &x.mass * &y.mass,
    }
}
fn merge(table: &mut Layer, key: State, v: Total) {
    let z = table.entry(key).or_default();
    z.count += v.count;
    z.mass += v.mass;
}
fn coefficients(w: &Profile, lo: usize, hi: usize, n: usize) -> Vec<Total> {
    let gap = w.sum(lo, hi);
    let mut p = Vec::with_capacity(n + 1);
    p.push(one());
    for i in 1..=n {
        p.push(scale(&p[i - 1], &gap));
    }
    p
}
struct Group<'a> {
    n: usize,
    first: usize,
    last: usize,
    previous: usize,
    profile: &'a Profile,
}
#[derive(Default)]
struct Cut {
    groups: BTreeSet<usize>,
    rows: BTreeMap<usize, Vec<usize>>,
}

fn advance(input: Layer, group: &mut Group<'_>, g: usize, t: usize) -> Layer {
    let powers = coefficients(group.profile, group.previous, t, group.n);
    let mut out = Layer::new();
    for (key, v) in input {
        let r = if group.first == t {
            group.n
        } else {
            key.alive[g]
        };
        // Choose exactly s of the r labelled stops to survive this gap.
        // Their own weights are deferred until they actually terminate.
        let mut choose = BigUint::from(1u8);
        for s in 0..=r {
            let mut next = key.clone();
            next.alive[g] = s;
            let mut a = scale(&v, &powers[r - s]);
            a.count *= &choose;
            a.mass *= &choose;
            merge(&mut out, next, a);
            if s < r {
                choose *= r - s;
                choose /= s + 1;
            }
        }
    }
    group.previous = t;
    out
}

// A row links the populations that it compares. Finish a connected
// component before starting the next one. Within each population the
// thresholds are still nondecreasing, as required by sweep_exact.
fn separate(cuts: BTreeMap<usize, Cut>, n: usize, rows: usize) -> BTreeMap<(usize, usize), Cut> {
    let mut edges = vec![vec![]; n];
    let mut owner: Vec<Option<usize>> = vec![None; rows];
    for c in cuts.values() {
        for (&row, ids) in &c.rows {
            let h = *owner[row].get_or_insert(ids[0]);
            for &g in ids {
                if h != g {
                    edges[h].push(g);
                    edges[g].push(h);
                }
            }
        }
    }
    let mut part = vec![usize::MAX; n];
    for g in 0..n {
        if part[g] != usize::MAX {
            continue;
        }
        part[g] = g;
        let mut stack = vec![g];
        while let Some(i) = stack.pop() {
            for &j in &edges[i] {
                if part[j] == usize::MAX {
                    part[j] = g;
                    stack.push(j);
                }
            }
        }
    }
    let mut schedule = BTreeMap::<(usize, usize), Cut>::new();
    for (t, c) in cuts {
        for (row, ids) in c.rows {
            let cut = schedule.entry((part[ids[0]], t)).or_default();
            cut.groups.extend(ids.iter().copied());
            cut.rows.insert(row, ids);
        }
    }
    schedule
}

impl Wide {
    pub fn evaluate(&self) -> (Total, Stats) {
        // A query can merge more columns than a reusable record. Never
        // persist this quotient: a later reuse can distinguish the last stop.
        let mut populations = BTreeMap::new();
        for c in &self.columns {
            *populations
                .entry((&c.profile, &c.incidence))
                .or_insert(0usize) += c.n;
        }
        let mut groups = vec![];
        let mut cuts = BTreeMap::<usize, Cut>::new();
        let mut spans = vec![(usize::MAX, 0); self.required.len()];
        let mut scalar = one();
        let end = self.length + 1;
        for ((profile, incidence), n) in populations {
            if incidence.is_empty() {
                scalar = scale(&scalar, &coefficients(profile, 0, end, n)[n]);
                continue;
            }
            let g = groups.len();
            let (mut first, mut last) = (usize::MAX, 0);
            for &(row, t) in incidence {
                let cut = cuts.entry(t).or_default();
                cut.rows.entry(row).or_default().push(g);
                first = first.min(t);
                last = last.max(t);
                spans[row].0 = spans[row].0.min(t);
                spans[row].1 = spans[row].1.max(t);
            }
            groups.push(Group {
                n,
                first,
                last,
                previous: 0,
                profile,
            });
        }
        let cuts = separate(cuts, groups.len(), self.required.len());
        let mut stats = Stats {
            populations: groups.len(),
            cuts: cuts.len(),
            peak_states: 1,
            pending_peak: 0,
            envelope: 1u8.into(),
        };
        if spans
            .iter()
            .zip(&self.required)
            .any(|(&(_, t), &b)| t == 0 && b)
        {
            return (Total::default(), stats);
        }
        let start = State {
            alive: vec![0; groups.len()],
            odd: BTreeSet::new(),
        };
        let mut layer = Layer::from([(start, scalar)]);
        let mut pending = 0usize;
        let mut bound = BigUint::from(1u8);
        for ((_, t), cut) in cuts {
            for &g in &cut.groups {
                if groups[g].first == t {
                    bound *= groups[g].n + 1;
                }
                if !layer.is_empty() {
                    layer = advance(layer, &mut groups[g], g, t);
                }
                stats.peak_states = stats.peak_states.max(layer.len());
            }
            stats.envelope = stats.envelope.max(&bound << pending);
            for &row in cut.rows.keys() {
                let (a, b) = spans[row];
                if a == t {
                    pending += 1
                }
                if b == t {
                    pending -= 1
                }
            }
            stats.pending_peak = stats.pending_peak.max(pending);
            stats.envelope = stats.envelope.max(&bound << pending);
            let mut tails = vec![];
            for &g in &cut.groups {
                let h = &groups[g];
                if h.last == t {
                    bound /= h.n + 1;
                    if !layer.is_empty() {
                        tails.push((g, coefficients(h.profile, t, end, h.n)));
                    }
                }
            }
            let mut out = Layer::new();
            'state: for (mut key, mut v) in layer {
                for (&row, ids) in &cut.rows {
                    let b = ids
                        .iter()
                        .fold(key.odd.remove(&row), |b, &g| b ^ (key.alive[g] % 2 != 0));
                    if spans[row].1 == t {
                        if self.required[row] != b {
                            continue 'state;
                        }
                    } else if b {
                        key.odd.insert(row);
                    }
                }
                for (g, powers) in &tails {
                    v = scale(&v, &powers[key.alive[*g]]);
                    key.alive[*g] = 0;
                }
                merge(&mut out, key, v);
            }
            layer = out;
        }
        debug_assert!(layer.len() <= 1 && pending == 0 && bound == 1u8.into());
        (layer.into_values().next().unwrap_or_default(), stats)
    }
}
