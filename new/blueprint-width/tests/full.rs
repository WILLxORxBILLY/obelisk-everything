use blueprint::{Force, Total};
use blueprint_width::Wide;
use num_bigint::BigUint;

#[test]
fn all_native_queries() {
    let w = [2, 0, 1, 3, 2];
    let mut r = Wide::new(4, 4);
    for _ in 0..3 {
        r.draw(&[0], &w);
    }
    let mut results = [0; 4];
    let mut zero_mass = 0;
    for mut code in 0..81 {
        let mut q = vec![];
        for i in 0..4 {
            if code % 3 != 2 {
                q.push((i, code % 3 == 1));
            }
            code /= 3;
        }
        let (a, stats) = r.inspect(&q);
        let (mut n, mut mass) = (0u64, 0u64);
        for j in 0..=4 {
            for k in 0..=4 {
                for l in 0..=4 {
                    if q.iter().all(|&(i, b)| ((j > i) ^ (k > i) ^ (l > i)) == b) {
                        n += 1;
                        mass += w[j] * w[k] * w[l];
                    }
                }
            }
        }
        assert!(stats.peak_states <= 4 && stats.pending_peak == 0);
        assert_eq!(
            a.yes,
            Total {
                count: n.into(),
                mass: mass.into()
            }
        );
        assert_eq!(
            a.no,
            Total {
                count: (125 - n).into(),
                mass: (512 - mass).into()
            }
        );
        results[a.force() as usize] += 1;
        zero_mass += usize::from(a.yes.possible() && a.yes.mass.bits() == 0);
    }
    println!("81 native-fixture events, Force {results:?} in enum order, {zero_mass} positive counts with zero mass");
}

#[test]
fn full_width_retained_stop() {
    // A complete assignment has a change at exactly m distinct stop positions.
    // With m labels every required position must have been used exactly once.
    let l = 4096usize;
    let m = 32usize;
    let weights = (0..=l).map(|j| (j % 3 + 1) as u64).collect::<Vec<_>>();
    let mut r = Wide::new(3 * l, l);
    for _ in 0..m {
        r.draw(&[0, l, 2 * l], &weights);
    }
    let stops: Vec<_> = (1..=m).map(|i| i * (l / m)).collect();
    let y = |i: usize| stops.iter().filter(|&&k| k > i).count() % 2 != 0;
    let target: Vec<_> = (0..3 * l).map(|i| (i, y(i % l))).collect();
    let factorial = (1..=m).map(BigUint::from).product::<BigUint>();
    let product = stops
        .iter()
        .map(|&j| BigUint::from(weights[j]))
        .product::<BigUint>();
    let (before, a) = r.inspect(&target);
    assert_eq!(before.yes.count, factorial);
    assert_eq!(before.yes.mass, &factorial * &product);
    assert_eq!(before.force(), Force::Both);
    assert_eq!(a.populations, 1);
    assert!(a.peak_states <= m + 1);
    assert_eq!(
        before.yes.count.clone() + before.no.count,
        BigUint::from(l + 1).pow(m as u32)
    );
    // Retain information about the original B, then undo *just the last*
    // shared prefix in sector B. The test fixes that last length to l.
    r.keep(&[(l - 1, true), (l, false), (l + 127, false)]);
    let bytes = r.save();
    let mut resumed = Wide::load(&bytes).unwrap();
    resumed.reuse(&[l]);
    let changed: Vec<_> = target
        .iter()
        .map(|&(i, b)| (i, b ^ ((l..2 * l).contains(&i))))
        .collect();
    let (after, b) = resumed.inspect(&changed);
    assert_eq!(after.yes.count, &factorial / m);
    assert_eq!(after.yes.mass, &factorial * &product / m);
    assert_eq!(after.force(), Force::Both);
    assert_eq!(b.populations, 2);
    assert!(b.peak_states <= m * 2);
    let mut committed = resumed.clone();
    committed.keep(&changed);
    assert_eq!(committed.total(), after.yes);
    committed.reuse(&[l]);
    assert_eq!(committed.ask(&target).force(), Force::Is);
    println!(
        "{} sites, {m} draws, 3 shared sectors, {} saved bytes",
        3 * l,
        bytes.len()
    );
    println!(
        "before {:?}, count {}, mass {}",
        a, before.yes.count, before.yes.mass
    );
    println!(
        "after  {:?}, count {}, mass {}",
        b, after.yes.count, after.yes.mass
    );
}

#[test]
fn current_alignment_is_insufficient() {
    let mut a = Wide::new(4, 2);
    a.draw(&[0], &[1, 1, 1]);
    a.keep(&[(0, true)]);
    a.reuse(&[0]); // erase the first word, keep its test
    a.uniform(&[0]);
    a.keep(&[(0, false)]);
    a.reuse(&[0]);
    assert_eq!(a.total().count, 2u32.into());
    // Both draws currently leave the zero word. Only the second can be reused.
    assert_eq!(a.ask(&[(0, true)]).force(), Force::Isnt);
    a.reuse(&[0]);
    assert_eq!(a.ask(&[(0, true)]).force(), Force::Isnt);
    let mut b = Wide::new(4, 2);
    b.uniform(&[0]);
    b.keep(&[(0, false)]);
    b.reuse(&[0]);
    b.uniform(&[0]);
    b.keep(&[(0, true)]);
    b.reuse(&[0]);
    assert_eq!(b.total(), a.total());
    b.reuse(&[0]);
    assert_eq!(b.ask(&[(0, true)]).force(), Force::Is);
}

#[test]
fn arbitrarily_many_independent_pairs() {
    let k = 512;
    let mut r = Wide::new(4 * k, 2);
    let mut expected = BigUint::from(1u8);
    let mut q = vec![];
    for i in 0..k {
        let w = [1, (i + 2) as u64, 3];
        let origins = [2 * i, 2 * k + 2 * i];
        r.draw(&origins, &w);
        let j = i % 3;
        expected *= w[j];
        for x in origins {
            q.extend([(x, j >= 1), (x + 1, j == 2)]);
        }
    }
    let (a, s) = r.inspect(&q);
    assert_eq!(a.yes.count, 1u32.into());
    assert_eq!(a.yes.mass, expected);
    assert_eq!(s.peak_states, 2);
    assert_eq!(&a.yes.count + &a.no.count, BigUint::from(3u8).pow(k as u32));
    let mut bad = q.clone();
    bad[2].1 ^= true;
    assert_eq!(r.ask(&bad).force(), Force::Isnt);
    println!(
        "{k} paired two-site sectors, 3^{k} assignments, {} sites, {s:?}",
        q.len()
    );
}

#[test]
fn connected_cost_witness() {
    // This measures the current implementation, not a lower bound on the problem.
    let mut r = Wide::new(2, 2);
    for n in 1..=12u64 {
        r.draw(&[0], &[1, n, 1]);
    }
    let (a, s) = r.inspect(&[(0, false), (1, false)]);
    assert_eq!(a.force(), Force::Both);
    assert_eq!(s.peak_states, 4096);
    println!("connected stress control: 12 profiles, 2 sites, {s:?}");
}
