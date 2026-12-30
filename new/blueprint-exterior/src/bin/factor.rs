use exterior07::factor::{Counter, Effect};
fn main() {
    let mut c = Counter::default();
    for n in [2, 4, 6, 8, 10, 12] {
        for t in 1..=10 {
            let types = c.types(t, n);
            let max = types.iter().map(|x| x.3).max().unwrap();
            println!(
                "layer,{n},{t},{},{max},{},{},{}",
                types.len(),
                128 - (max - 1).leading_zeros(),
                c.cells(),
                c.visits
            );
            if t >= n && [4, 6].contains(&n) && t == n + 4 {
                let (y, e) = (1..(1 << n))
                    .map(|y| (y, Effect::singleton(n, 1, y)))
                    .find(|(_, e)| c.count(t, e) == max)
                    .unwrap();
                for code in [0, max / 2, max - 1] {
                    let (mut p, mut k) = (e.clone(), code);
                    let mut w = vec![];
                    for i in (1..=t).rev() {
                        let (q, j, a) = c.pop(i, &p, k).unwrap();
                        w.push(a);
                        p = q;
                        k = j;
                    }
                    assert_eq!((p.clone(), k), (Effect::root(), 0));
                    w.reverse();
                    for (i, &a) in w.iter().enumerate() {
                        (p, k) = c.append(i, &p, k, a).unwrap();
                    }
                    assert_eq!((p, k), (e.clone(), code));
                    println!(
                        "replay,{n},{t},1,{y},{code},{}",
                        w.iter().map(u64::to_string).collect::<Vec<_>>().join(" ")
                    );
                }
            }
        }
    }
}
