use crate::{Graph, Row};
pub fn slow(k: usize) -> Graph {
    assert!(k > 0);
    let mut rows = vec![Row {
        letter: 0,
        target: 0,
        sources: vec![0, 1, k + 1],
    }];
    for i in 1..=k {
        rows.push(Row {
            letter: i,
            target: i + 1,
            sources: vec![0, i],
        })
    }
    Graph::new(k + 2, rows).unwrap()
}
pub fn critical(leak: bool) -> Graph {
    Graph::edges(
        3,
        &[
            (0, 0, 0),
            (0, 1, 0),
            (if leak { 0 } else { 2 }, 2, 0),
            (1, 0, 1),
            (1, 1, 1),
        ],
    )
    .unwrap()
}
pub fn strict_scans(k: usize) -> usize {
    // Same recurrence in bounded machine words for the benchmark family.
    assert!((1..=24).contains(&k));
    let mut x = 1u64;
    let mut v = vec![1u64; k + 1];
    let mut count = 0;
    loop {
        let nx = (x + v[k] + 1).div_ceil(2);
        let mut changed = x != nx;
        for i in (1..=k).rev() {
            let u = (x + v[i - 1]).div_ceil(2);
            changed |= u != v[i];
            v[i] = u;
        }
        if !changed {
            break;
        }
        x = nx;
        count += 1;
    }
    assert_eq!(x, (1 << k) + 1);
    count
}
