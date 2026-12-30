//! Replay the four-site fixture with each subset of its three disagreement probes.
use blueprint::{Answer, Force};
use blueprint_width::Wide;

type Pair = [u64; 2]; // count, mass
const WEIGHTS: [u64; 4] = [2, 0, 1, 3];

fn sum(pairs: &[Pair]) -> Pair {
    pairs.iter().fold([0, 0], |[n, m], [c, w]| [n + c, m + w])
}

// Independent census indexed by the word before reuse and the last stop.
fn census() -> [[Pair; 4]; 16] {
    let mut bins = [[[0, 0]; 4]; 16];
    let mut weightless = 0;
    for a in 0..4 {
        for b in 0..4 {
            for c in 0..4 {
                let mut word = 0usize;
                for stop in [a, b, c] {
                    for origin in [0, 1] {
                        for site in origin..origin + stop {
                            word ^= 1 << site;
                        }
                    }
                }
                let weight = WEIGHTS[a] * WEIGHTS[b] * WEIGHTS[c];
                weightless += usize::from(weight == 0);
                bins[word][c][0] += 1;
                bins[word][c][1] += weight;
            }
        }
    }
    assert_eq!(weightless, 37);
    assert_eq!(sum(bins.as_flattened()), [64, 216]);
    bins
}

fn check(answer: Answer, yes: Pair, no: Pair) {
    for (side, [count, mass]) in [(&answer.yes, yes), (&answer.no, no)] {
        assert_eq!(side.count, count.into());
        assert_eq!(side.mass, mass.into());
        assert_eq!(side.odd(), count % 2 == 1);
        assert_eq!(side.possible(), count > 0);
    }
    let force = match (yes[0], no[0]) {
        (0, 0) => Force::Neither,
        (0, _) => Force::Isnt,
        (_, 0) => Force::Is,
        _ => Force::Both,
    };
    assert_eq!(answer.force(), force);
}

#[test]
fn each_subset_of_checkpoint_probes() {
    let readings: [[Pair; 4]; 16] =
        serde_json::from_str(include_str!("../evidence/readings.json")).unwrap();
    let mut base = Wide::new(4, 3);
    for _ in 0..3 {
        base.draw(&[0, 1], &WEIGHTS);
    }

    let (mut recovered, mut probes) = (0, 0);
    for (v, bins) in census().iter().enumerate() {
        let word: [bool; 4] = std::array::from_fn(|i| v & (1 << i) != 0);
        let mut record = Wide::load(&base.checkpoint(&word).save()).unwrap();
        record.reuse(&[0]);
        for mask in 0..8 {
            // The supplied total and the empty tail bracket only the selected cuts.
            let mut cuts = vec![0];
            cuts.extend((1..4).filter(|&k| mask & (1 << (k - 1)) != 0));
            cuts.push(4);
            let tail = |k| if k == 4 { [0, 0] } else { readings[v][k] };
            let mut blocks = Vec::new();
            for bounds in cuts.windows(2) {
                let (lo, hi) = (bounds[0], bounds[1]);
                let [n, m] = tail(lo);
                let [c, w] = tail(hi);
                let block = [n.checked_sub(c).unwrap(), m.checked_sub(w).unwrap()];
                assert_eq!(block, sum(&bins[lo..hi]), "word {v}, stops {lo}..{hi}");
                blocks.push(block);
                recovered += 1;
            }

            // Reconstruct both answers using only the block totals and known word.
            check(record.ask(&[]), sum(&blocks), [0, 0]);
            for split in 1..blocks.len() {
                let i = cuts[split] - 1;
                let same = sum(&blocks[..split]);
                let changed = sum(&blocks[split..]);
                check(record.ask(&[(i, !word[i])]), changed, same);
                check(record.ask(&[(i, word[i])]), same, changed);
                probes += 1;
            }
        }
    }
    assert_eq!((recovered, probes), (320, 192));
    println!("16 words × 8 subsets, {recovered} blocks and {probes} probes in both directions");
}
