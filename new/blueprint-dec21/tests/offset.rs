use blueprint::{Force, Independent};

#[test]
fn seven_witnesses_after_saturation() {
    // Three copies of [1,3). The fixed origin to its left exposes a
    // parity offset computed from three real vs two capped start tokens.
    let mut bank = Independent::new(3);
    for _ in 0..3 {
        bank.prefix(1, 3);
    }
    let mut counts = [0; 8];
    for a in [0, 2, 6] {
        for b in [0, 2, 6] {
            for c in [0, 2, 6] {
                counts[a ^ b ^ c] += 1;
            }
        }
    }
    assert_eq!(counts, [7, 0, 7, 0, 6, 0, 7, 0]);
    for (bits, n) in counts.iter().enumerate() {
        let q: Vec<_> = (0..3).map(|i| (i, bits >> i & 1 == 1)).collect();
        assert_eq!(bank.event(&q), (*n > 0, n % 2 == 1));
    }
    assert_eq!(bank.force(&[(0, true)], &[]), Force::Neither);
    assert_eq!(bank.force(&[], &[(2, false), (2, true)]), Force::Isnt);
    assert_eq!(bank.event(&[(0, false), (0, true)]), (false, false));
    println!("saturated offset: {counts:?} in little-endian index order");
}

#[test]
fn generated_intervals() {
    // Deterministic inputs. Oracle convolves actual stops, with no grouping.
    let mut seed = 1001u64;
    let mut draw = |n: usize| {
        seed = seed.wrapping_mul(6364136223846793005).wrapping_add(1);
        (seed >> 32) as usize % n
    };
    let mut total = 0;
    for j in 0..499 {
        let w = 2 + j % 9;
        let mut bank = Independent::new(w);
        let mut oracle = vec![0u64; 1 << w];
        oracle[0] = 1;
        for _ in 0..(1 + draw(14)) {
            let len = 2 * (1 + draw(w / 2));
            let lo = draw(w - len + 1);
            bank.prefix(lo, lo + len);
            let mut next = vec![0; 1 << w];
            let shift = if draw(3) == 0 {
                let i = draw(w);
                bank.flip(i);
                1 << i
            } else {
                0
            };
            for k in 0..=len {
                for (b, &n) in oracle.iter().enumerate() {
                    next[b ^ shift ^ (((1 << k) - 1) << lo)] += n;
                }
            }
            oracle = next;
        }
        for _ in 0..32 {
            let mask = draw(1 << w);
            let target = mask & draw(1 << w);
            let q: Vec<_> = (0..w)
                .filter(|i| mask >> i & 1 == 1)
                .map(|i| (i, target >> i & 1 == 1))
                .collect();
            let n: u64 = oracle
                .iter()
                .enumerate()
                .filter(|(b, _)| b & mask == target)
                .map(|(_, n)| n)
                .sum();
            assert_eq!(bank.event(&q), (n != 0, n % 2 == 1), "{bank:?} {q:?}");
            total += 1;
        }
    }
    assert_eq!(total, 15968);
    println!("{total} generated interval observations vs exact counts");
}
