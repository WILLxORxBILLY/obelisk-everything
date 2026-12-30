//! Feed the finite native control. Every row is checked before export.
use blueprint::{Answer, Total};
use blueprint_memory::menu::{Book, Inquiry, View};
use blueprint_memory::{Contract, Memory, Step::*};
use blueprint_width::Wide;

fn pair(t: Total) -> [u32; 2] {
    [t.count.try_into().unwrap(), t.mass.try_into().unwrap()]
}
fn sides(a: Answer) -> [[u32; 2]; 2] {
    [pair(a.yes), pair(a.no)]
}
fn main() {
    let q = [(6, true)];
    let uses = vec![vec![1, 5], vec![3]];
    let spec = Contract::new(13, 7, vec![6], uses.clone()).unwrap();
    let mut rows = vec![];
    let mut records = vec![];
    for w in [[1; 8], [0; 8], [1, 0, 2, 1, 0, 0, 3, 0]] {
        for past in 0..4 {
            let mut r = Wide::new(13, 7);
            r.draw(&[1, 3, 5], &w);
            if past & 1 != 0 {
                r.keep(&[(6, false)]);
            }
            if past & 2 != 0 {
                r.keep(&q);
            }
            r.reuse(&[1, 3, 5]);
            let p = r.checkpoint(&[false; 13]);
            let m = Memory::from_pinned(&p, spec.clone()).unwrap();
            assert_eq!(m.bins(), [4, 2, 2, 0][past]);
            records.push(m.clone());
            for gate in 0..3 {
                for probe in 0..2 {
                    let mut exact = r.clone();
                    let mut small = m.clone();
                    if gate != 0 {
                        exact.reuse(&uses[0]);
                        exact.keep(&[(6, gate == 2)]);
                        exact.reuse(&uses[0]);
                        for op in [Reuse(0), Keep(vec![(6, gate == 2)]), Reuse(0)] {
                            small.step(&op).unwrap();
                        }
                    }
                    exact.reuse(&uses[probe]);
                    small.step(&Reuse(probe)).unwrap();
                    let a = small.ask(&q).unwrap();
                    assert_eq!(a, exact.ask(&q));
                    rows.push((w, past, gate, probe, m.bins(), sides(a)));
                }
            }
        }
    }
    assert_eq!(rows.len(), 72);
    for (views, expected) in [
        (vec![View::Count], [3, 4]),
        (vec![View::Mass], [6, 7]),
        (vec![View::Parity], [1, 1]),
        (vec![View::Support], [2, 4]),
        (vec![View::Force], [2, 4]),
        (vec![View::Count, View::Mass], [8, 10]),
    ] {
        for (joint, num) in expected.into_iter().enumerate() {
            let mut menu = vec![];
            for guard in 0..=2 * joint {
                for probe in 0..2 {
                    let mut plan = if guard == 0 {
                        vec![]
                    } else {
                        vec![Reuse(0), Keep(vec![(6, guard == 2)]), Reuse(0)]
                    };
                    plan.push(Reuse(probe));
                    for view in &views {
                        menu.push(Inquiry(plan.clone(), q.to_vec(), *view));
                    }
                }
            }
            let mut quotient = vec![];
            for r in &records {
                let book = Book::compile(r, &menu).unwrap();
                if !quotient.contains(&book) {
                    quotient.push(book);
                }
            }
            assert_eq!(quotient.len(), num);
        }
    }
    println!("{}", serde_json::to_string(&rows).unwrap());
}
