use blueprint_realization::chain::{Chain, Label};
#[test]
fn hidden_commands() {
    let mut rows = vec![];
    for i in 0..6 {
        rows.push(vec![
            Label {
                visible: i / 2,
                command: Some(3),
            },
            Label {
                visible: 0,
                command: Some(i % 2),
            },
            Label {
                visible: 0,
                command: None,
            },
        ])
    }
    rows.push(rows[0].clone());
    for (r, widths) in [(1, [6, 6, 6]), (2, [6, 4, 2]), (3, [6, 2, 1])] {
        let machine = Chain::compile(&rows, r).unwrap();
        assert_eq!(machine.widths(), widths);
        for (j, row) in rows.iter().enumerate() {
            let mut run = machine.start(j).unwrap();
            let initial = run.state();
            for label in row {
                assert_eq!(*label, run.label());
                assert_eq!(run.dispatch(), label.command);
            }
            run.undo().unwrap();
            run.undo().unwrap();
            assert_eq!(initial, run.state());
            assert_eq!(run.undo(), None)
        }
    }
    assert!(Chain::compile(&rows, 0).is_none());
    rows[0][0].command = None;
    assert!(Chain::compile(&rows, 1).is_none());
}
