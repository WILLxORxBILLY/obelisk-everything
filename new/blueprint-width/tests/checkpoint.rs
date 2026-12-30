use blueprint::{Force, Total};
use blueprint_width::Wide;
use num_bigint::BigUint;
fn total(n: u64, m: u64) -> Total {
    Total {
        count: n.into(),
        mass: m.into(),
    }
}
fn eq(word: &[bool]) -> Vec<(usize, bool)> {
    word.iter().copied().enumerate().collect()
}
#[test]
fn every_pinned_word() {
    let mut base = Wide::new(5, 3);
    base.draw(&[0, 1], &[0, 1, 3, 2]);
    base.keep(&[(0, true)]);
    base.reuse(&[2]);
    base.draw(&[1], &[2, 0, 1, 1]);
    base.draw(&[0, 2], &[0, 2, 1, 0]);
    base.flip(4);
    let mut comparisons = 0;
    let mut sum = total(0, 0);
    for v in 0..32 {
        let word = (0..5).map(|i| v >> i & 1 == 1).collect::<Vec<_>>();
        let mut a = base.clone();
        a.keep(&eq(&word));
        let mut b = Wide::load(&base.checkpoint(&word).save()).unwrap();
        let z = b.total();
        sum.count += &z.count;
        sum.mass += &z.mass;
        assert_eq!(z, a.total());
        for step in 0..4 {
            for record in [&mut a, &mut b] {
                match step {
                    0 => record.reuse(&[0]),
                    1 => {
                        record.keep(&[(1, false)]);
                        record.reuse(&[0, 2]);
                    }
                    2 => record.draw(&[1, 2], &[2, 3, 0, 7]),
                    _ => record.reuse(&[1]),
                }
            }
            for mut q in 0..243 {
                let mut obs = vec![];
                for i in 0..5 {
                    if q % 3 < 2 {
                        obs.push((i, q % 3 == 1));
                    }
                    q /= 3;
                }
                assert_eq!(a.ask(&obs), b.ask(&obs));
                comparisons += 1;
            }
        }
    }
    assert_eq!(sum, base.total());
    println!("{comparisons} continuations agree after conditioning all 32 words");
}
#[test]
fn silent_return_preserves_the_hidden_stop() {
    let mut r = Wide::new(3, 3);
    r.draw(&[0], &[1, 0, 2, 3]);
    r.reuse(&[0]);
    let mut p = r.checkpoint(&[false; 3]);
    assert_eq!(p.total(), total(4, 6));
    p.reuse(&[0]);
    for (j, w) in [1, 0, 2, 3].into_iter().enumerate() {
        let q = (0..3).map(|i| (i, i < j)).collect::<Vec<_>>();
        assert_eq!(p.ask(&q).yes, total(1, w));
    }
    assert_eq!(p.ask(&[(0, true)]).force(), Force::Both);
    let mut empty = Wide::new(1, 1).checkpoint(&[true]);
    empty.uniform(&[0]);
    assert_eq!(empty.ask(&[]).force(), Force::Neither);
}
#[test]
fn repeated_checkpoints() {
    let l = 64;
    let mut r = Wide::new(2 * l, l);
    let mut word = vec![false; l * 2];
    let mut count = BigUint::from(1u8);
    let mut mass = count.clone();
    for i in 1..=40 {
        let w = (0..=l)
            .map(|j| (1 + (j + i) % 5) as u64)
            .collect::<Vec<_>>();
        r.draw(&[0, l], &w);
        r.reuse(&[0, l]); // no visible effect, last length still live
        r = r.checkpoint(&word);
        count *= l + 1;
        mass *= w.iter().sum::<u64>();
        assert_eq!(
            r.total(),
            Total {
                count: count.clone(),
                mass: mass.clone()
            }
        );
        let mut fork = r.clone();
        fork.reuse(&[0, l]);
        assert_eq!(
            fork.ask(&eq(&word)).yes,
            Total {
                count: &count / (l + 1),
                mass: (&mass / w.iter().sum::<u64>()) * w[0]
            }
        );
        r.flip(i % l);
        word[i % l] ^= true;
    }
    println!(
        "40 full checkpoints, count {count}, mass {mass}, {} saved bytes",
        r.save().len()
    );
}
#[test]
fn overlapped_full_word() {
    let l = 1024;
    let origins = (3..=259).collect::<Vec<_>>();
    let width = l + 259;
    let n = 18usize;
    let mut r = Wide::new(width, l);
    let weights = (0..=l).map(|i| (i % 5 + 1) as u64).collect::<Vec<_>>();
    let mut target = vec![false; width];
    let mut expected = BigUint::from(1u8);
    let mut factorial = BigUint::from(1u8);
    r.flip(5);
    target[5] = true;
    for k in 1..=n {
        r.draw(&origins, &weights);
        let j = 55 * k;
        expected *= weights[j];
        factorial *= k;
        for &l in &origins {
            for bit in &mut target[l..l + j] {
                *bit ^= true;
            }
        }
    }
    let q = eq(&target);
    let (a, s) = r.inspect(&q);
    assert_eq!(a.yes.count, factorial);
    assert_eq!(a.yes.mass, expected * &factorial);
    assert_eq!(s.pending_peak, 0);
    assert_eq!(s.peak_states, n + 1);
    assert_eq!(r.ask(&q[3..3 + l]), a); // pivot window alone suffices
    let mut invalid = q.clone();
    invalid[width - 1].1 ^= true;
    assert_eq!(r.ask(&invalid).force(), Force::Isnt);
    let mut duplicate = q.clone();
    duplicate.push((8, !q[8].1));
    assert_eq!(r.ask(&duplicate).force(), Force::Isnt);
    println!(
        "{} sites, {} overlapping origins, {n} labels, {s:?}",
        width,
        origins.len()
    );
}
