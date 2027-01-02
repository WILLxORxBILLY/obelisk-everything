//! Independent enumeration of labelled assignments, including unbalanced and empty fibres.
use std::{
    collections::{HashMap, HashSet},
    env, fs,
};
fn numbers(s: &str) -> Vec<usize> {
    s.split(|c: char| !c.is_ascii_digit())
        .filter(|t| !t.is_empty())
        .map(|t| t.parse().unwrap())
        .collect()
}
fn main() {
    let base = env::args().nth(1).unwrap();
    for (name, m) in [("Near", 15), ("Clique", 17)] {
        let mut z = vec![0usize];
        z.extend((0..9).map(|i| 1 << i));
        for i in 0..4 {
            for j in 0..i {
                if m != 15 || (i, j) != (3, 2) {
                    z.push(1 << i | 1 << j);
                }
            }
        }
        let mut opt = (usize::MAX, 0);
        for mut x in 0..3usize.pow(9) {
            let mut masks = [0usize; 3];
            for i in 0..9 {
                masks[x % 3] |= 1 << i;
                x /= 3;
            }
            let peak = masks
                .iter()
                .map(|&d| z.iter().map(|&s| s & d).collect::<HashSet<_>>().len())
                .max()
                .unwrap();
            if peak < opt.0 {
                opt = (peak, 0)
            }
            if peak == opt.0 {
                opt.1 += 1;
            }
        }
        assert_eq!(opt.0, if m == 15 { 4 } else { 5 });
        let f = fs::read_to_string(format!("{base}/generated/{name}Run.json")).unwrap();
        let plan = fs::read_to_string(format!("{base}/generated/{name}Plan.json")).unwrap();
        let perm = numbers(
            plan.split_once("\"partition\":")
                .unwrap()
                .1
                .split_once("]]")
                .unwrap()
                .0,
        );
        assert_eq!(perm.len(), 9);
        let gates: Vec<_> = f
            .split_once("[[")
            .unwrap()
            .1
            .split_once("]]")
            .unwrap()
            .0
            .split("],[")
            .map(|s| {
                let w = numbers(s);
                (s.contains("change"), w[0], w[1])
            })
            .collect();
        let out = numbers(
            f.split_once("\"outputs\":[")
                .unwrap()
                .1
                .split_once(']')
                .unwrap()
                .0,
        );
        let mut map = HashMap::new();
        let mut cases = 0;
        let mut bits = vec![0usize; 29 + m + gates.len()];
        bits[1] = 1;
        for (j, &x) in perm.iter().enumerate() {
            for &u in &z {
                for &v in &z {
                    let mut clean = 0;
                    for t in 0..=m {
                        let e = (1usize << t) >> 1;
                        let arg = (1 << x) | (u << 9) | (v << 18) | (e << 27);
                        for i in 0..27 + m {
                            bits[i + 2] = arg >> i & 1;
                        }
                        for (i, &(prod, a, b)) in gates.iter().enumerate() {
                            bits[29 + m + i] = if prod {
                                bits[a] & bits[b]
                            } else {
                                bits[a] ^ bits[b]
                            };
                        }
                        let w = out.iter().rev().fold(0, |val, &i| 2 * val + bits[i]);
                        let r = w & ((1 << m) - 1);
                        if e == 0 {
                            clean = r
                        }
                        assert_eq!(r, clean ^ e);
                        let ans = j / 3
                            | ((j % 3) << 2)
                            | ((u >> x & 1) << 4)
                            | ((v >> x & 1) << 5)
                            | (e << 6);
                        assert_eq!(w >> m, ans);
                        if let Some(old) = map.insert(r, ans) {
                            assert_eq!(old, ans)
                        }
                        cases += 1;
                    }
                }
            }
        }
        println!("{name} 19683 assignments, peak and multiplicity {:?}, {cases} executions, {} distinct reports",opt,map.len());
    }
}
