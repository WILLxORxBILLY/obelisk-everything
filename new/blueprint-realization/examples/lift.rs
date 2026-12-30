use blueprint_realization::machine::*;
use num_bigint::BigUint;
use std::time::Instant;

fn reset(m: usize, depth: usize, cyclic: bool) -> Machine {
    let rows = (0..m * (depth + 1))
        .map(|s| {
            let t = s / m;
            let actions = (0..m)
                .map(|a| {
                    (cyclic || t < depth).then(|| {
                        vec![Edge {
                            slot: 0,
                            target: if cyclic { a } else { (t + 1) * m + a },
                            command: a,
                            out: s,
                            weight: 1,
                        }]
                    })
                })
                .collect();
            Row {
                visible: s,
                actions,
            }
        })
        .collect();
    Machine::compile(rows, Mode::Live).unwrap()
}
fn main() {
    for m in 2..=5 {
        let cyc = reset(m, 0, true);
        for r in 1..=m + 1 {
            let result = cyc.lift(r as u64, 2000);
            if r < m {
                assert_eq!(result.err(), Some(Failure::Impossible));
            } else {
                assert!(result.unwrap().copies().iter().all(|k| k == &1u8.into()));
            }
        }
    }
    println!("letters,radix,depth,live_blocks,final_per_block,total_copies,copy_bits,receipt_bits,offset_bits,rounds,build_ns,dispatch_ns,undo_ns");
    for (m, r) in [(2, 1u64), (2, 2), (3, 2), (4, 2)] {
        for depth in [1, 2, 4, 8, 16, 32, 64, 128, 256] {
            let machine = reset(m, depth, false);
            let start = Instant::now();
            let lift = machine.lift(r, depth + 2).unwrap();
            let build = start.elapsed().as_nanos();
            let mut value = BigUint::from(1u8);
            for (i, col) in lift.copies().chunks(m).enumerate() {
                if i != 0 {
                    value = (&value * m + (r - 1)) / r
                }
                assert!(col.iter().all(|k| k == &value));
            }
            let mut path = vec![lift.start(m - 1).unwrap()];
            let mut saved = vec![];
            let clock = Instant::now();
            for _ in 0..depth {
                let w = lift.dispatch(path.last().unwrap(), m - 1, 0).unwrap();
                assert_eq!(w.command, m - 1);
                saved.push(w.receipt);
                path.push(w.next);
            }
            let dispatch = clock.elapsed().as_nanos();
            if r == 1 {
                assert_eq!(path.last().unwrap().copy, &value - 1u8)
            }
            let clock = Instant::now();
            for t in (0..depth).rev() {
                let p = lift.undo(&path[t + 1], m - 1, 0, saved[t]).unwrap();
                assert_eq!(p, path[t]);
            }
            let undo = clock.elapsed().as_nanos();
            let total = lift.copies().iter().sum::<BigUint>();
            let receipt = depth * (64 - (r - 1).leading_zeros()) as usize;
            println!(
                "{m},{r},{depth},{},{value},{total},{},{receipt},{},{},{build},{dispatch},{undo}",
                machine.size(),
                (&value - 1u8).bits(),
                lift.offset_bits(),
                lift.rounds
            );
        }
    }
}
