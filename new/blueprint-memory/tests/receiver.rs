use blueprint::{Force, Total};
use blueprint_memory::{Contract, Memory, Step::*};
use blueprint_width::Wide;
#[test]
fn retained_equations() {
    let uses = vec![vec![0, 2], vec![1], vec![0, 1, 1], vec![0, 0]];
    let spec = Contract::new(5, 3, vec![0, 2, 4], uses.clone()).unwrap();
    let mut raw = Wide::new(5, 3);
    raw.draw(&[0, 1], &[2, 0, 3, 1]);
    raw.keep(&[(0, true)]);
    raw.reuse(&[1]);
    raw.draw(&[2], &[1, 2, 0, 3]);
    raw.flip(3);
    raw.keep(&[(1, false)]);
    raw.draw(&[0, 2], &[2, 0, 4, 1]);
    let (mut n, mut live) = (0, 0);
    for w in 0..32 {
        let word: Vec<_> = (0..5).map(|i| (w >> i) & 1 == 1).collect();
        let old = raw.save();
        let pinned = raw.checkpoint(&word);
        assert_eq!(old, raw.save());
        let mut exact = raw.clone();
        exact.keep(&word.iter().copied().enumerate().collect::<Vec<_>>());
        let mut m = Memory::from_pinned(&pinned, spec.clone()).unwrap();
        live += usize::from(exact.total().possible());
        for op in [
            Keep(vec![]),
            Reuse(0),
            Keep(vec![(2, true)]),
            Reuse(0),
            Reuse(1),
            Flip(4),
            Draw(2, vec![2, 1, 0, 5]),
            Reuse(3),
            Reuse(1),
            Keep(vec![(0, false)]),
            Draw(1, vec![1, 0, 1, 2]),
            Reuse(2),
        ] {
            match &op {
                Reuse(i) => exact.reuse(&uses[*i]),
                Keep(q) => exact.keep(q),
                Flip(x) => exact.flip(*x),
                Draw(i, w) => exact.draw(&uses[*i], w),
            }
            m.step(&op).unwrap();
            m = Memory::load(&m.save(), &spec).unwrap();
            for mut i in 0..27 {
                let mut q = vec![];
                for x in [0, 2, 4] {
                    if i % 3 != 2 {
                        q.push((x, i % 3 == 1));
                    }
                    i /= 3;
                }
                let (a, b) = (exact.ask(&q), m.ask(&q).unwrap());
                assert_eq!(
                    (a.force(), a.yes.odd(), a.no.odd(), a.ratio()),
                    (b.force(), b.yes.odd(), b.no.odd(), b.ratio())
                );
                assert_eq!(a, b);
                n += 1;
            }
        }
    }
    println!("{n} continuation checks, 32 words, {live} reachable at checkpoint");
    assert_eq!(n, 10368);
    assert!(live > 1);
}

fn square(odd: bool, weights: &[u64]) -> Memory {
    let mut w = Wide::new(5, 3);
    w.draw(&[0, 1, 2], weights);
    w.keep(&[(2, odd)]);
    w.reuse(&[0, 1, 2]);
    let c = Contract::new(5, 3, vec![2], vec![vec![0, 2], vec![1]]).unwrap();
    assert!(Memory::from_pinned(&w, c.clone()).is_none());
    Memory::from_pinned(&w.checkpoint(&[false; 5]), c).unwrap()
}

#[test]
fn conditional_zero_weight() {
    for odd in [false, true] {
        let mut m = square(odd, &[1, 0, 0, 1]);
        assert_eq!(m.bins(), 2);
        for s in [Reuse(0), Keep(vec![(2, true)]), Reuse(0), Reuse(1)] {
            m.step(&s).unwrap();
        }
        let a = m.ask(&[(2, true)]).unwrap();
        assert_eq!(a.force(), if odd { Force::Isnt } else { Force::Is });
        assert_eq!(a.ratio(), None);
        let t = if odd { a.no } else { a.yes };
        assert_eq!(
            t,
            Total {
                count: 1u8.into(),
                mass: 0u8.into()
            }
        );
    }
}
#[test]
fn scope_and_rejection() {
    let mut m = square(false, &[1, 1, 1, 1]);
    let original = m.save();
    assert!(m.ask(&[(0, false)]).is_none());
    for bad in [
        Reuse(2),
        Keep(vec![(0, true)]),
        Flip(4),
        Draw(0, vec![1, 2]),
    ] {
        assert!(m.step(&bad).is_none());
        assert_eq!(m.save(), original);
    }
    assert!(Memory::load(
        &original,
        &Contract::new(5, 3, vec![1], vec![vec![0, 2], vec![1]]).unwrap()
    )
    .is_none());
    m.step(&Keep(vec![(2, true), (2, false)])).unwrap();
    m.step(&Draw(0, vec![1, 1, 1, 1])).unwrap();
    assert_eq!(m.ask(&[]).unwrap().force(), Force::Neither);
}

#[test]
fn noncontiguous_and_full() {
    let mut w = Wide::new(5, 3);
    w.draw(&[0], &[1, 0, 4, 2]);
    w.reuse(&[0]);
    let p = w.checkpoint(&[false; 5]);
    for (sites, uses, size) in [
        (vec![2], vec![], 1),
        (vec![2], vec![vec![0, 2]], 2),
        (vec![0, 2], vec![vec![0]], 3),
        (vec![2], vec![vec![0, 2], vec![1]], 4),
        (vec![0, 1, 2], vec![vec![0]], 4),
    ] {
        let m = Memory::from_pinned(&p, Contract::new(5, 3, sites, uses).unwrap()).unwrap();
        assert_eq!(m.bins(), size);
    }
}

#[test]
fn protocols_are_smaller_than_joint_records() {
    use blueprint_memory::menu::{Book, Inquiry, Value, View};
    let (p, r) = (square(false, &[1; 4]), square(true, &[1; 4]));
    assert_ne!(p, r);
    let q = vec![(2, true)];
    for view in [
        View::Count,
        View::Mass,
        View::Parity,
        View::Support,
        View::Force,
    ] {
        let mut menu = vec![
            Inquiry(vec![Reuse(0)], q.clone(), view),
            Inquiry(vec![Reuse(1)], q.clone(), view),
        ];
        let x = Book::compile(&p, &menu).unwrap();
        assert_eq!(x, Book::compile(&r, &menu).unwrap());
        assert!(x
            .resume(&Reuse(0))
            .unwrap()
            .resume(&Keep(q.clone()))
            .is_none());
        let plan = vec![Reuse(0), Keep(q.clone()), Reuse(0), Reuse(1)];
        menu.push(Inquiry(plan.clone(), q.clone(), view));
        let (mut a, b) = (
            Book::compile(&p, &menu).unwrap(),
            Book::compile(&r, &menu).unwrap(),
        );
        assert_ne!(a, b);
        assert!(a.ask(&q, view).is_none());
        for s in plan {
            a = a.resume(&s).unwrap();
        }
        if view == View::Force {
            assert_eq!(a.ask(&q, view), Some(&Value::Verdict(Force::Is)));
        }
    }
    let single = Contract::new(5, 3, vec![2], vec![vec![0, 2]]).unwrap();
    let a = p.narrow(single.clone()).unwrap();
    assert_eq!(a, r.narrow(single).unwrap());
    assert!(a
        .narrow(Contract::new(5, 3, vec![2], vec![vec![1]]).unwrap())
        .is_none());
}
#[test]
fn parity_and_support_families() {
    use blueprint_memory::menu::{Book, Inquiry, View};
    let mut checkpoints = vec![];
    for j in 0..4 {
        let mut p = Wide::new(3, 3);
        p.draw(&[0], &[0; 4]);
        p.keep(&[(j % 3, false)]);
        if j == 3 {
            p.keep(&[(0, true)]);
        }
        p.reuse(&[0]);
        checkpoints.push(
            Memory::from_pinned(
                &p.checkpoint(&[false; 3]),
                Contract::new(3, 3, vec![], vec![]).unwrap(),
            )
            .unwrap(),
        );
    }
    for (view, classes) in [
        (View::Count, 4),
        (View::Mass, 1),
        (View::Parity, 2),
        (View::Support, 2),
        (View::Force, 2),
    ] {
        let mut distinct = vec![];
        for p in &checkpoints {
            let b = Book::compile(p, &[Inquiry(vec![], vec![], view)]).unwrap();
            if !distinct.contains(&b) {
                distinct.push(b);
            }
        }
        assert_eq!(distinct.len(), classes);
    }
}
