//! Asking two questions separately vs testing both on one retained stop.
use blueprint::{Answer, Force, Total};
use blueprint_width::Wide;

fn pair(n: u64, w: u64) -> Total {
    Total {
        count: n.into(),
        mass: w.into(),
    }
}

const A: &[usize] = &[0, 2];
const B: &[usize] = &[1];
const PARITY: &[usize] = &[0, 1, 2];
const POS: &[(usize, bool)] = &[(2, true)];

#[test]
fn equal_marginals_opposite_force() {
    for odd in [false, true] {
        let mut r = Wide::new(5, 3);
        r.uniform(PARITY);
        r.keep(&[(2, odd)]);
        r.reuse(PARITY);
        let p = Wide::load(&r.checkpoint(&[false; 5]).save()).unwrap();
        assert_eq!(p.total(), r.total());
        assert_eq!(p.total(), pair(2, 2));
        for wiring in [A, B] {
            let mut s = p.clone();
            s.reuse(wiring);
            let answer = s.ask(POS);
            assert_eq!(
                answer,
                Answer {
                    yes: pair(1, 1),
                    no: pair(1, 1)
                }
            );
            assert_eq!(answer.force(), Force::Both);
        }
        for first in [false, true] {
            let mut s = p.clone();
            s.reuse(A);
            s.keep(&[(2, first)]);
            s.reuse(A);
            s.reuse(B);
            let answer = s.ask(POS);
            assert_eq!(s.total(), pair(1, 1));
            assert_eq!(
                answer.force(),
                if first ^ odd { Force::Is } else { Force::Isnt }
            );
            println!(
                "odd={odd}, A={first}, B: {:?}, {:?}",
                answer.force(),
                answer
            );
        }
    }
}

#[test]
fn one_missing_cut() {
    for missing in 0..3 {
        let at = |j| {
            let mut r = Wide::new(3, 3);
            r.uniform(&[0]);
            let word: Vec<_> = (0..3).map(|x| (x, x < j)).collect();
            r.keep(&word);
            r.reuse(&[0]);
            let mut p = r.checkpoint(&[false; 3]);
            assert_eq!(p.total(), pair(1, 1));
            p.reuse(&[0]);
            p
        };
        let (left, right) = (at(missing), at(missing + 1));
        for x in 0..3 {
            let q = [(x, true)];
            assert_eq!(left.ask(&q) == right.ask(&q), x != missing);
        }
    }
}

#[test]
fn support_can_hide_a_mass_difference() {
    let check = |weights: &[u64]| {
        let mut r = Wide::new(3, 3);
        r.draw(&[0], weights);
        r.reuse(&[0]);
        let mut p = r.checkpoint(&[false; 3]);
        p.reuse(&[0]);
        p
    };
    let (l, r) = (check(&[1, 0, 4, 2]), check(&[1, 4, 0, 2]));
    for x in 0..3 {
        let (a, b) = (l.ask(&[(x, true)]), r.ask(&[(x, true)]));
        assert_eq!(a.yes.count, b.yes.count);
        assert_eq!(a.force(), Force::Both);
        assert_eq!(b.force(), Force::Both);
        assert_eq!(a == b, x != 1);
    }
    let event = l.ask(&[(0, true), (1, false)]);
    assert_eq!(event.yes, pair(1, 0));
    assert!(event.yes.odd() && event.yes.possible());
    assert_eq!(event.force(), Force::Both);
}
