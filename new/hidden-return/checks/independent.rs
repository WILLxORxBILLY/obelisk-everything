// Standalone verification by enumerating physical bit trajectories and signed edge flows.
fn turn(x: u8, a: u8) -> u8 {
    let b = ((x >> 1) & a) ^ ((a >> 1) & x);
    x ^ ((b & 1) * a)
}
fn main() {
    for x in 0..4 {
        for a in 0..4 {
            assert_eq!(x, turn(turn(x, a), a));
        }
    }
    for bits in 0..16u8 {
        let a = bits & 1;
        let k = (bits >> 1) & 1;
        let g = bits >> 2;
        let actor = k & (g >> a);
        let mut x = 2;
        for (i, t) in [a, a, k, k, actor, actor].iter().enumerate() {
            x = turn(x, *t);
            assert_eq!(x, if i % 2 == 0 { 2 + *t } else { 2 });
        }
    }
    for w in [[5, 1, 3, 3], [4, 2, 4, 2], [3, 3, 5, 1]] {
        let mut full = vec![];
        for i in 0..4 {
            for _ in 0..w[i] {
                full.push((i / 2, i % 2));
            }
        }
        let mut both = 0;
        for &(a, k) in &full {
            both += a * k;
        }
        let mut twice = 0;
        for &(a, k) in &full {
            for &(b, l) in &full {
                twice += (a == b && k == 1 && l == 1) as usize;
            }
        }
        // Given K=1 choose one of four histories then choose one of six with same A.
        let numerator = twice * 3 - 24; // 48 times the nonconstant eigenvalue
        assert_eq!(numerator, if both == 2 { 0 } else { 6 });
        assert_eq!(both, w[3]);
        println!(
            "joint={} / 12, posterior={} / 4, cycle={} / 48",
            both, both, numerator
        );
    }
    // Ordered simple edges with repetition. A new parallel edge is its own stop.
    let alphabet = [(0, 1), (0, 2), (0, 3), (1, 2), (1, 3), (2, 3)];
    let mut tests = 0;
    let mut failing = 0;
    let mut maximum = (0, 1);
    // Nondecreasing multisets, 1..5 edges over four vertices. Stop 0 included.
    for n in 1..=5u32 {
        for idx in 0..6usize.pow(n) {
            let ids: Vec<_> = (0..n).map(|i| idx / 6usize.pow(i) % 6).collect();
            if ids.windows(2).any(|w| w[0] > w[1]) {
                continue;
            }
            let es: Vec<_> = ids.iter().map(|&i| alphabet[i]).collect();
            let mut cycles = vec![];
            for val in 1..3usize.pow(n) {
                let mut row = [0i32; 4];
                let mut flow = vec![];
                for (j, &(u, v)) in es.iter().enumerate() {
                    let z = [0, 1, -1][val / 3usize.pow(j as u32) % 3];
                    flow.push(z);
                    row[u] -= z;
                    row[v] += z;
                }
                if row == [0; 4] {
                    cycles.push(flow);
                }
            }
            for code in 0..256 {
                let c = |i: usize| (code >> (2 * i)) & 3;
                let mut color = [0, 1, 2, 3];
                let mut forest = true;
                for &(i, j) in &es {
                    if c(i) != c(j) {
                        continue;
                    }
                    let (a, b) = (color[i], color[j]);
                    if a == b {
                        forest = false;
                    }
                    for v in &mut color {
                        if *v == a {
                            *v = b;
                        }
                    }
                }
                let mut injective = true;
                for f in &cycles {
                    let mut den = 0;
                    let mut count = 0;
                    let mut obs = 0;
                    for (j, &(u, v)) in es.iter().enumerate() {
                        count += f[j].abs();
                        if c(u) != c(v) {
                            den += f[j].abs();
                        }
                    }
                    // Simulate actual prefix probes. The selected totals are identical.
                    for bit in [1, 2] {
                        let mut prior = 0;
                        for i in 1..=es.len() {
                            let mut tail = 0;
                            for j in i..es.len() {
                                let (u, v) = es[j];
                                tail += f[j]
                                    * (((c(v) & bit) != 0) as i32 - ((c(u) & bit) != 0) as i32);
                            }
                            if prior != tail {
                                obs += 1;
                            }
                            prior = tail;
                        }
                    }
                    assert_eq!(den == 0, obs == 0);
                    if den == 0 {
                        injective = false;
                    }
                    if den > 0 && count * maximum.1 > maximum.0 * den {
                        maximum = (count, den);
                    }
                }
                assert_eq!(forest, injective);
                tests += 1;
                if !forest {
                    failing += 1;
                }
            }
        }
    }
    assert_eq!(tests, 461 * 256);
    println!(
        "{} graph/code tests, {} ambiguous, largest finite unit-flow ratio {}/{}",
        tests, failing, maximum.0, maximum.1
    );
}
