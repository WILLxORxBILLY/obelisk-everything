//! Two actual input letters, two available reversal digits. Uses report 03's
//! certified rational LP. Counting rows do not add moves to the controller.
use blueprint_binary::{bits, tight_sets, words, Allocation};
use blueprint_cyclic::{Graph, Proof, Row};
use num_bigint::BigInt as Z;
use num_integer::Integer;
use serde_json::json;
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
    let mut hi = lo.clone();
    let mut steps = vec![];
    let mut guards = vec![false; g.rows().len()];
    if !g.feasible(2, &lo) {
        hi = cap.iter().map(|z| z / den).collect();
        loop {
            let mut add = vec![];
            for (j, a) in g.rows().iter().enumerate() {
                if transient[a.target]
                    && a.sources.iter().map(|&s| &hi[s]).sum::<Z>() > 2 * &hi[a.target]
                {
                    assert!(!guards[j] && !a.sources.contains(&a.target));
                    guards[j] = true;
                    add.push(j);
                }
            }
            if add.is_empty() {
                break;
            }
            // RHS +1 only on rows that actually blocked a flooring step.
            // LP-only unit column and row identifiers are never executable.
            let rows = g
                .rows()
                .iter()
                .enumerate()
                .filter(|(_, a)| transient[a.target])
                .map(|(j, a)| {
                    let mut sources = a.sources.clone();
                    if guards[j] {
                        sources.push(n)
                    }
                    Row {
                        letter: j,
                        target: a.target,
                        sources,
                    }
                })
                .collect();
            let h = Graph::new(n + 1, rows).unwrap();
            let q = h.certify(2);
            let Proof::Finite {
                ref cap, ref den, ..
            } = q
            else {
                unreachable!("transient")
            };
            for i in 0..n {
                if transient[i] {
                    hi[i] = &cap[i] / den
                }
            }
            steps.push(json!({"add":add,"lp":q.json()}));
        }
        extend(g, &mut hi, &sinks);
    }
    let mut marked = vec![false; n];
    for (a, &on) in g.rows().iter().zip(&guards) {
        marked[a.target] |= on;
    }
    let h = marked.iter().filter(|&&v| v).count();
    // Prefix deficits. For a prefix of length k, at most min(k,h)
    // guarded targets can introduce a half-unit each.
    let factor = Z::from(1u8) + (1..=t).map(|k| Z::from(k.min(h))).sum::<Z>();
    assert!(g.feasible(2, &hi));
    assert!(hi
        .iter()
        .zip(&lo)
        .all(|(a, b)| a >= b && a <= &(b * &factor)));
    let tight = sinks
        .iter()
        .map(|(s, p)| json!({"s":s,"primitive":words(p)}))
        .collect::<Vec<_>>();
    Ok(Allocation {
        lower: lo,
        upper: hi,
        transient: t,
        factor,
        evidence: json!({"lp":proof.json(),"sinks":tight,"guarded_targets":h,"steps":steps}),
    })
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

/// Hub 0, unit 1, fanout 2, divider nodes 3-5, loss chain, then delays.
/// Each original node has two layers. No additional legal actuator.
pub fn fixture(b: usize, delays: usize) -> Graph {
    assert!(b >= 2);
    let mut es = vec![];
    let mut wire = |s: usize, j: usize, t: usize| {
        for layer in 0..2 {
            let a = layer ^ j;
            es.push((a, 2 * s + layer, 2 * t + a));
        }
    };
    wire(0, 0, 0);
    wire(1, 0, 0);
    let mut last = 0;
    for d in 6 + b..6 + b + delays {
        wire(last, 1, d);
        wire(d, 0, d);
        last = d;
    }
    wire(last, 1, 2);
    wire(2, 0, 3);
    wire(2, 1, 6);
    wire(3, 0, 4);
    wire(3, 1, 5);
    wire(4, 0, 3);
    wire(4, 1, 0);
    wire(5, 0, 0);
    wire(5, 1, 0);
    for i in 6..6 + b {
        wire(i, 0, 0);
        if i + 1 < 6 + b {
            wire(i, 1, i + 1)
        }
    }
    Graph::edges(2 * (6 + b + delays), &es).unwrap()
}
pub fn optimum(b: usize, delays: usize) -> Vec<Z> {
    let y = Z::from(3) << (b - 1);
    let x = &y * 2u8;
    let leaf = &y / 3u8;
    let mut v = vec![
        x.clone(),
        Z::from(1),
        y.clone(),
        &leaf * 2u8,
        leaf.clone(),
        leaf,
    ];
    v.extend((1..=b).map(|i| y.div_ceil(&(Z::from(1) << i))));
    v.extend(std::iter::repeat_n(x, delays));
    v.into_iter().flat_map(|z| [z.clone(), z]).collect()
}

/// Binary version of the OBL arm control. Prefix 2d anchors, suffix d choices.
pub fn arms(d: usize) -> Graph {
    assert!(d > 0);
    let mut es = vec![(1, 0, 2 * d)];
    for i in 0..2 * d - 1 {
        es.extend([(i % 2, i, i), (i % 2, i + 1, i)]);
    }
    for i in 0..d {
        let b = (d + i) % 2;
        es.push((1 - b, 2 * d + i, d + i));
        if i + 1 < d {
            es.push((b, 2 * d + i, 2 * d + i + 1));
        }
    }
    Graph::edges(3 * d, &es).unwrap()
}
