//! Two actual input letters, two available reversal digits. Uses report 03's
//! certified rational LP. Counting rows do not add moves to the controller.
pub mod cut;
use blueprint_cyclic::{Graph, Proof, Row};
use num_bigint::BigInt as Z;
use num_integer::Integer;
use serde_json::{json, Value};

pub fn words(v: &[Z]) -> Vec<String> {
    v.iter().map(ToString::to_string).collect()
}
pub fn bits(v: &[Z]) -> u64 {
    (v.iter().sum::<Z>() - 1u8).bits()
}
pub struct Allocation {
    pub lower: Vec<Z>,
    pub upper: Vec<Z>,
    pub transient: usize,
    pub factor: Z,
    pub evidence: Value,
}
impl Allocation {
    pub fn json(&self) -> Value {
        json!({"lower":words(&self.lower),"upper":words(&self.upper),"sum":self.upper.iter().sum::<Z>().to_string(),
           "lower_bits":bits(&self.lower),"live_bits":bits(&self.upper),"exact":self.lower==self.upper,
           "factor":self.factor.to_string(),"transient":self.transient,"evidence":self.evidence})
    }
}
/// Identify the terminal conservative components: every source uses both
/// slots internally, and every target receives its internal flow on one letter.
pub fn tight_sets(g: &Graph) -> Vec<(Vec<usize>, Graph)> {
    g.components()
        .into_iter()
        .filter(|(s, h)| {
            h.rows().len() == s.len()
                && h.rows().iter().map(|r| r.sources.len()).sum::<usize>() == 2 * s.len()
        })
        .collect()
}
/// Extend transient coordinates by the least multiples of primitive tight rays.
fn extend(g: &Graph, c: &mut [Z], sinks: &[(Vec<usize>, Vec<Z>)]) {
    for (s, p) in sinks {
        let mut a = Z::from(1);
        for row in g.rows() {
            if let Ok(i) = s.binary_search(&row.target) {
                if s.binary_search(&row.sources[0]).is_ok() {
                    continue;
                }
                let total = row.sources.iter().map(|&j| &c[j]).sum::<Z>();
                a = a.max(total.div_ceil(&(&p[i] * 2u8)));
            }
        }
        for (&i, x) in s.iter().zip(p) {
            c[i] = x * &a
        }
    }
}
pub fn allocate(g: &Graph) -> Result<Allocation, String> {
    if g.rows().iter().any(|row| row.letter > 1) {
        return Err("expected input bits 0 and 1".to_string());
    }
    let n = g.n();
    let proof = g.certify(2);
    let Proof::Finite {
        ref cap, ref den, ..
    } = proof
    else {
        return Err(format!("infeasible {}", proof.json()));
    };
    let mut transient = vec![true; n];
    let mut sinks = vec![];
    for (s, _) in tight_sets(g) {
        let divisor = s.iter().fold(Z::ZERO, |d, &i| d.gcd(&cap[i]));
        let p = s
            .iter()
            .map(|&i| {
                transient[i] = false;
                &cap[i] / &divisor
            })
            .collect::<Vec<_>>();
        sinks.push((s, p));
    }
    let mut lo = cap.iter().map(|x| x.div_ceil(den)).collect::<Vec<_>>();
    extend(g, &mut lo, &sinks);
    let t = transient.iter().filter(|&&k| k).count();
    let factor = Z::from(t.max(1)) * (t + 1);
    let mut hi = lo.clone();
    let mut aux = Value::Null;
    if !g.feasible(2, &lo) {
        // External unit constants for LP right sides only. These are never
        // exposed as vertices, commands or hidden slots of the live controller.
        let mut rows = vec![];
        for a in g.rows().iter().filter(|a| transient[a.target]) {
            assert!(a.sources.iter().all(|&s| transient[s]));
            let mut sources = a.sources.clone();
            sources.extend([n, n + 1]);
            rows.push(Row {
                letter: rows.len(),
                target: a.target,
                sources,
            });
        }
        let h = Graph::new(n + 2, rows).unwrap();
        let q = h.certify(2);
        let Proof::Finite {
            ref cap, ref den, ..
        } = q
        else {
            unreachable!("transient subsystem")
        };
        for i in 0..n {
            if transient[i] {
                hi[i] = &cap[i] / den;
            }
        }
        extend(g, &mut hi, &sinks);
        aux = json!({"graph":h.json(),"certificate":q.json()});
    }
    assert!(g.feasible(2, &hi));
    assert!(hi
        .iter()
        .zip(&lo)
        .all(|(u, l)| u >= l && u <= &(l * &factor)));
    let tight = sinks
        .iter()
        .map(|(s, p)| json!({"s":s,"primitive":words(p)}))
        .collect::<Vec<_>>();
    Ok(Allocation {
        upper: hi,
        lower: lo,
        transient: t,
        factor,
        evidence: json!({"lp":proof.json(),"sinks":tight,"slack":aux}),
    })
}
pub fn reset(n: usize) -> Graph {
    assert!(n >= 2);
    let v = (0..n)
        .flat_map(|s| [(0, s, 0), (1, s, (s + 1).min(n - 1))])
        .collect::<Vec<_>>();
    Graph::edges(n, &v).unwrap()
}
/// Stationary vector with a large denominator but a bounded real maximum.
pub fn gap(n: usize) -> Graph {
    assert!(n >= 4 && n.is_multiple_of(2));
    let v = (0..n)
        .flat_map(|s| {
            let a = (s + 1) % n;
            let b = if s == n - 1 { s } else { (s + 2) % n };
            [(a % 2, s, a), (b % 2, s, b)]
        })
        .collect::<Vec<_>>();
    Graph::edges(n, &v).unwrap()
}

/// Relative tolerance 1/s on packed live bits. Scan from the certified lower
/// vector only while the observed bit gap is too large. See 04B, section 3.
pub fn allocate_bits(g: &Graph, s: u32) -> Result<Allocation, String> {
    if s == 0 {
        return Err("precision must be positive".into());
    }
    let mut a = allocate(g)?;
    let initial = words(&a.lower);
    let mut rounds = Z::ZERO;
    loop {
        if g.feasible(2, &a.lower) {
            a.upper.clone_from(&a.lower);
            break;
        }
        let low = bits(&a.lower);
        if u128::from(bits(&a.upper) - low) * u128::from(s) <= u128::from(low) {
            break;
        }
        a.lower = g.next(2, &a.lower);
        rounds += 1u8;
    }
    assert!(g.feasible(2, &a.upper));
    a.evidence["refinement"] =
        json!({"initial_lower":initial,"rounds":rounds.to_string(),"precision":s});
    Ok(a)
}
