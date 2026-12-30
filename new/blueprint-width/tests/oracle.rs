//! A separate, finite oracle. Each tuple of draw labels gets its own full
//! word and weight, even if the resulting words coincide or a weight is zero.
use blueprint::{Answer, Force, Plan, Reading, Total};
use blueprint_width::Wide;
use num_bigint::BigUint;

#[derive(Clone, Copy, Debug)]
enum Event<'a> {
    Draw(usize, &'a [u64]),
    Reuse(usize),
    Keep(&'a Reading),
}
use Event::*;

fn matches(word: &[bool], q: &Reading) -> bool {
    q.iter().all(|&(x, b)| word[x] == b)
}

fn histories(
    width: usize,
    length: usize,
    uses: &[Vec<usize>],
    events: &[Event],
) -> Vec<(Vec<bool>, BigUint)> {
    let draws = events.iter().filter(|e| matches!(e, Draw(..))).count();
    let mut paths = Vec::new();
    'path: for mut labels in 0..(length + 1).pow(draws as u32) {
        let mut word = vec![false; width];
        let mut mass = BigUint::from(1u8);
        let mut j = None;
        for &event in events {
            let op = match event {
                Draw(op, weights) => {
                    let k = labels % (length + 1);
                    labels /= length + 1;
                    j = Some(k);
                    mass *= weights[k];
                    op
                }
                Reuse(op) => op,
                Keep(q) => {
                    if !matches(&word, q) {
                        continue 'path;
                    }
                    continue;
                }
            };
            for &start in &uses[op] {
                for bit in &mut word[start..start + j.unwrap()] {
                    *bit ^= true;
                }
            }
        }
        paths.push((word, mass));
    }
    paths
}

fn answer(paths: &[(Vec<bool>, BigUint)], q: &Reading) -> Answer {
    let (mut yes, mut no) = (Total::default(), Total::default());
    for (word, mass) in paths {
        let side = if matches(word, q) { &mut yes } else { &mut no };
        side.count += 1u8;
        side.mass += mass;
    }
    Answer { yes, no }
}

// Plan receives all future sites and uses at construction. Wide receives
// them only as the events occur. Test the empty history and every prefix.
fn check(
    width: usize,
    length: usize,
    sites: &[usize],
    uses: &[Vec<usize>],
    events: &[Event],
) -> Total {
    let plan = Plan::new(width, sites, length, uses).unwrap();
    let mut track = plan.origin();
    let mut wide = Wide::new(width, length);
    for i in 0..=events.len() {
        let prefix = &events[..i];
        if let Some(&event) = prefix.last() {
            track = match event {
                Draw(op, weights) => {
                    wide.draw(&uses[op], weights);
                    track.draw(op, Some(weights))
                }
                Reuse(op) => {
                    wide.reuse(&uses[op]);
                    track.reuse(op)
                }
                Keep(q) => {
                    wide.keep(q);
                    track.keep(q)
                }
            }
            .unwrap();
        }
        let paths = histories(width, length, uses, prefix);
        let compare = |q: &Reading| {
            let expected = answer(&paths, q);
            assert_eq!(wide.ask(q), expected, "Wide {uses:?} {prefix:?} {q:?}");
            assert_eq!(
                track.ask(q).unwrap(),
                expected,
                "Plan {uses:?} {prefix:?} {q:?}"
            );
        };
        for mut code in 0..3usize.pow(sites.len() as u32) {
            let mut q = Vec::new();
            for &x in sites {
                if code % 3 != 2 {
                    q.push((x, code % 3 == 1));
                }
                code /= 3;
            }
            compare(&q);
        }
        if let Some(&x) = sites.first() {
            compare(&[(x, true), (x, true)]);
            compare(&[(x, true), (x, false)]);
        }
        wide = Wide::load(&wide.save()).unwrap();
    }
    wide.total()
}

#[test]
fn every_pair_of_origin_subsets_through_width_four() {
    let mut pairs = 0;
    let mut queries = 0;
    for width in 1..=4 {
        let sites: Vec<_> = (0..width).collect();
        for length in 1..=width {
            let uses: Vec<Vec<_>> = (0..1 << (width - length + 1))
                .map(|mask| {
                    (0..=width - length)
                        .filter(|x| mask & (1 << x) != 0)
                        .collect()
                })
                .collect();
            for a in 0..uses.len() {
                for b in 0..uses.len() {
                    let first = &[0, 3, 5, 2, 1][..=length];
                    let second = &[2, 7, 0, 1, 4][..=length];
                    let events = [Draw(a, first), Reuse(b), Draw(b, second), Reuse(a)];
                    check(width, length, &sites, &uses, &events);
                    pairs += 1;
                    queries += (events.len() + 1) * 3usize.pow(width as u32);
                }
            }
        }
    }
    assert_eq!(pairs, 448);
    println!("{pairs} ordered wiring pairs, {queries} partial readings at five instants");
}

#[test]
fn overlapping_shifts_with_three_intermediate_filters() {
    let total = check(
        6,
        4,
        &[0, 1, 2, 3, 4, 5],
        &[vec![0, 2], vec![1, 0, 0], vec![2], vec![2, 1, 0, 2]],
        &[
            Draw(0, &[0, 2, 1, 3, 5]),
            Reuse(1),
            Keep(&[(4, false), (1, false), (4, false)]),
            Draw(1, &[3, 0, 7, 1, 2]),
            Reuse(2),
            Reuse(3),
            Keep(&[(0, true)]),
            Draw(0, &[2, 1, 0, 4, 1]),
            Reuse(2),
            Keep(&[(4, false)]),
            Reuse(0),
        ],
    );
    assert_eq!(
        total,
        Total {
            count: 20u8.into(),
            mass: 144u8.into()
        }
    );
}

#[test]
fn repeated_draws_before_and_after_a_filter() {
    // Identical present wiring can conceal different past constraints.
    // The newest label must also remain individually reusable.
    let a = Draw(0, &[0, 3, 2]);
    let b = Draw(0, &[u64::MAX, 2, u64::MAX]);
    let total = check(
        4,
        2,
        &[0, 1, 2, 3],
        &[vec![0, 1], vec![2]],
        &[a, a, a, Keep(&[(1, true)]), a, b, b, b, Reuse(1), Reuse(0)],
    );
    assert!(total.mass.bits() > 128);
}

#[test]
fn contradictory_filter_survives_renewal() {
    let total = check(
        3,
        2,
        &[0, 1, 2],
        &[vec![0], vec![1]],
        &[
            Draw(0, &[1, 1, 1]),
            Keep(&[(0, false), (0, true)]),
            Reuse(1),
            Draw(1, &[8, 0, 9]),
        ],
    );
    assert_eq!(total, Total::default());
}

#[test]
fn empty_word_has_one_label_per_draw() {
    let empty = check(
        0,
        0,
        &[],
        &[vec![0]],
        &[Draw(0, &[0]), Reuse(0), Draw(0, &[8])],
    );
    assert_eq!(
        empty,
        Total {
            count: 1u8.into(),
            mass: 0u8.into()
        }
    );
}

#[test]
fn late_absolute_probes() {
    check(
        521,
        4,
        &[63, 64, 511, 512, 520],
        &[vec![62, 510, 517], vec![63, 511], vec![517, 517]],
        &[
            Draw(2, &[6, 0, 4, 2, 1]),
            Reuse(0),
            Keep(&[(511, true)]),
            Reuse(1),
            Draw(1, &[1; 5]),
        ],
    );
}

#[test]
fn a_zero_mass_counterexample_can_be_revealed_later() {
    let mut wide = Wide::new(3, 2);
    wide.draw(&[0], &[0, 2, 3]);
    wide.flip(1);
    wide.keep(&[(1, true)]); // j = 0 or 1 after the fixed flip
    wide = Wide::load(&wide.save()).unwrap();
    wide.flip(1);
    wide.reuse(&[1]);
    let result = wide.ask(&[(1, true)]);
    assert_eq!(result.force(), Force::Both);
    assert_eq!(result.ratio(), Some((2u8.into(), 2u8.into())));
    wide.keep(&[(1, false)]); // only j = 0
    let result = wide.ask(&[(0, false)]);
    assert_eq!(result.force(), Force::Is);
    assert_eq!(result.ratio(), None);
}
