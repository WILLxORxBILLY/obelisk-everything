use blueprint_realization::chain::{Chain, Label};
fn main() {
    println!("origins,steps,receipt_alphabet,stage,live_classes");
    for origins in [2usize, 3, 5, 8, 17, 64, 257] {
        for r in [1usize, 2, 3, 4, 8, 257] {
            let steps = 8;
            let rows: Vec<Vec<_>> = (0..origins)
                .map(|x| {
                    (0..=steps)
                        .map(|i| Label {
                            visible: if i == 0 { x } else { 0 },
                            command: (i < steps).then_some(0),
                        })
                        .collect()
                })
                .collect();
            let machine = Chain::compile(&rows, r).unwrap();
            let mut upper = origins;
            for (t, k) in machine.widths().into_iter().enumerate() {
                assert_eq!(upper, k);
                println!("{origins},{steps},{r},{t},{k}");
                upper = upper.div_ceil(r);
            }
            for (x, row) in rows.iter().enumerate() {
                let mut runner = machine.start(x).unwrap();
                let mut states = vec![];
                for item in row {
                    states.push(runner.state());
                    assert_eq!(runner.label(), *item);
                    assert_eq!(runner.dispatch(), item.command);
                }
                for state in states.into_iter().rev() {
                    assert_eq!(runner.state(), state);
                    assert_eq!(runner.undo().is_some(), state.0 > 0);
                }
            }
        }
    }
}
