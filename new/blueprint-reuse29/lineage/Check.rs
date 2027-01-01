// Independent reconstruction. No dependency on the archived Rust counting code.
use std::collections::{BTreeMap, HashMap, VecDeque};
use std::fs::File;
use std::io::{BufWriter, Write};
type Set = [u64; 4];
type Group = Vec<(usize, usize)>;
type Path = Vec<usize>;
fn digits(i: usize) -> [usize; 4] {
    [i / 27, i / 9 % 3, i / 3 % 3, i % 3]
}
fn frame(w: [usize; 4]) -> usize {
    let mut f = 0;
    for i in 1..4 {
        if w[i] == w[i - 1] {
            f ^= 256 - (1 << (i * 2))
        }
    }
    f
}
fn mask(l: usize, h: usize) -> usize {
    (1 << h) - (1 << l)
}
fn graph() -> (Vec<Group>, Vec<Path>) {
    let mut adj = vec![vec![]; 81];
    let mut types = vec![];
    for x in 0..81 {
        let w = digits(x);
        let mut outcomes = BTreeMap::<usize, Vec<usize>>::new();
        for stationary in 0..3 {
            for l in 0..8 {
                for h in l + 1..=8 {
                    let mut u = [0; 8];
                    for j in 0..8 {
                        let t = w[j / 2];
                        u[j] = if (l..h).contains(&j) && t != stationary {
                            3 - t - stationary
                        } else {
                            t
                        };
                    }
                    if (0..4).any(|i| u[2 * i] != u[2 * i + 1]) {
                        continue;
                    }
                    let y = (0..4).fold(0, |a, i| 3 * a + u[2 * i]);
                    if x != y {
                        outcomes
                            .entry(y)
                            .or_default()
                            .push(mask(l, h) ^ frame(w) ^ frame(digits(y)));
                    }
                }
            }
        }
        for (y, mut v) in outcomes {
            v.sort_unstable();
            let i = types.iter().position(|t| *t == v).unwrap_or_else(|| {
                types.push(v);
                types.len() - 1
            });
            adj[x].push((y, i));
        }
    }
    assert_eq!(types.len(), 21);
    assert_eq!(adj.iter().map(Vec::len).sum::<usize>(), 1296);
    (adj, types)
}
fn image(s: &Set, op: &Path) -> Set {
    let mut v = [0; 4];
    for i in 0..256 {
        if s[i / 64] >> (i % 64) & 1 == 1 {
            for &a in op {
                let j = i ^ a;
                v[j / 64] |= 1 << (j % 64);
            }
        }
    }
    v
}
fn walks(g: &[Group], acts: &[Path]) -> (Vec<Set>, Vec<Path>) {
    let mut sets = vec![[1, 0, 0, 0]];
    let mut ids = HashMap::from([(sets[0], 0)]);
    let mut t = vec![];
    while t.len() < sets.len() {
        let mut row = vec![];
        for op in acts {
            let v = image(&sets[t.len()], op);
            row.push(*ids.entry(v).or_insert_with(|| {
                sets.push(v);
                sets.len() - 1
            }));
        }
        t.push(row);
    }
    assert_eq!(sets.len(), 1597);
    let mut from = vec![vec![None; sets.len()]; 81];
    from[0][0] = Some((0, 0));
    let mut work = VecDeque::from([(0, 0)]);
    while let Some((x, i)) = work.pop_front() {
        for &(y, j) in &g[x] {
            let k = t[i][j];
            if from[y][k].is_none() {
                from[y][k] = Some((x, i));
                work.push_back((y, k))
            }
        }
    }
    let mut paths = vec![];
    for j in 0..sets.len() {
        let mut p = vec![0];
        let mut a = (0, j);
        while a != (0, 0) {
            a = from[a.0][a.1].unwrap();
            p.push(a.0)
        }
        p.reverse();
        assert!(p.len() <= 12);
        paths.push(p);
    }
    assert!(from.iter().flatten().all(Option::is_some));
    (sets, paths)
}
fn transform(a: &mut [i64; 256]) {
    for j in 0..8 {
        let h = 1 << j;
        for i in 0..256 {
            if i & h == 0 {
                (a[i], a[i + h]) = (a[i] + a[i + h], a[i] - a[i + h])
            }
        }
    }
}
// Full multiplicities by integer Fourier inversion, never via support closure.
fn integer(path: &Path, g: &[Group], spectra: &[[i64; 256]]) -> [i64; 256] {
    let mut a = [1; 256];
    for e in path.windows(2) {
        let id = g[e[0]].iter().find(|x| x.0 == e[1]).unwrap().1;
        for j in 0..256 {
            a[j] *= spectra[id][j]
        }
    }
    let total = a[0];
    transform(&mut a);
    for x in &mut a {
        assert!(*x >= 0 && *x % 256 == 0);
        *x /= 256;
    }
    assert_eq!(a.iter().sum::<i64>(), total);
    a
}
fn prefixes(path: &Path) -> (usize, Group) {
    let mut offset = 0;
    let mut runs = vec![];
    for pair in path.windows(2) {
        let w = digits(pair[0]);
        let u = digits(pair[1]);
        let i = (0..4).find(|&k| w[k] != u[k]).unwrap();
        let j = 1 + (0..4).rfind(|&k| w[k] != u[k]).unwrap();
        let fixed = 3 - w[i] - u[i];
        let (mut l, mut h) = (i, j);
        while l > 0 && w[l - 1] == fixed {
            l -= 1
        }
        while h < 4 && w[h] == fixed {
            h += 1
        }
        // The common initial and terminal frame cancels.
        offset ^= mask(2 * l, 2 * j);
        if l < i {
            runs.push((2 * l, 2 * i))
        }
        if j < h {
            runs.push((2 * j, 2 * h))
        }
    }
    (offset, runs)
}
fn event(offset: usize, runs: &Group, m: usize, value: usize) -> (bool, bool) {
    let gap = |k| (m & mask(0, k)).count_ones() as usize;
    let mut d = 0u32;
    for i in 0..8 {
        if ((offset ^ value) & m) >> i & 1 != 0 {
            d ^= 3 << gap(i)
        }
    }
    // Keep every original occurrence. No capping or period-two reduction.
    let mut rows = vec![];
    let mut spans = vec![];
    for &(l, h) in runs {
        d ^= 1 << gap(l);
        spans.push((gap(h), gap(l)));
        rows.push((l..=h).fold(0u32, |x, k| x ^ (1 << gap(k))));
    }
    while d != 0 {
        let i = d.trailing_zeros() as usize;
        d &= d - 1;
        rows.push(1 << i);
        spans.push((i, i));
    }
    spans.sort_unstable();
    let mut possible = true;
    while !spans.is_empty() {
        let t = spans.remove(0).0;
        if let Some(j) = spans.iter().position(|a| a.1 <= t) {
            spans.remove(j);
        } else {
            possible = false;
            break;
        }
    }
    // Rank of the token matrix I + WW^T, including demand singletons.
    let mut pivots = [0u32; 32];
    assert!(rows.len() <= 31);
    for (i, &r) in rows.iter().enumerate() {
        let mut a = 1u32 << i;
        for (j, &s) in rows.iter().enumerate() {
            a ^= ((r & s).count_ones() & 1) << j
        }
        loop {
            if a == 0 {
                return (possible, false);
            }
            let k = a.trailing_zeros() as usize;
            if pivots[k] == 0 {
                pivots[k] = a;
                break;
            }
            a ^= pivots[k];
        }
    }
    (possible, true)
}
fn main() {
    let arg = std::env::args().nth(1).unwrap();
    let mut index = BufWriter::new(File::create(format!("{arg}/routes.tsv")).unwrap());
    let mut raw = BufWriter::new(File::create(format!("{arg}/counts.u64le")).unwrap());
    let mut events = BufWriter::new(File::create(format!("{arg}/events.bin")).unwrap());
    writeln!(
        index,
        "id\tclosed_words\tsupport_size\tchoices\tpositive_even\todd"
    )
    .unwrap();
    let (g, ops) = graph();
    let (s, walks) = walks(&g, &ops);
    let spectra: Vec<_> = ops
        .iter()
        .map(|v| {
            let mut a = [0; 256];
            for &i in v {
                a[i] += 1
            }
            transform(&mut a);
            a
        })
        .collect();
    let entire = std::env::args().nth(2).as_deref() == Some("--all");
    let mut all_bins = [0usize; 3];
    let mut bins = [0usize; 3];
    let mut checks = [0usize; 4];
    let mut widths = [0usize; 9];
    let mut full = 0usize;
    let mut extra = 0usize;
    let mut j = 0usize;
    let mut special = vec![];
    let mut proper = vec![];
    for m in 0..255 {
        for t in 0..=m {
            if t & !m == 0 {
                proper.push((m, t));
            }
        }
    }
    assert_eq!(proper.len(), 6305);
    for (i, p) in walks.iter().enumerate() {
        let c = integer(p, &g, &spectra);
        let mut pos = 0;
        let mut odd = 0;
        for (k, &n) in c.iter().enumerate() {
            assert_eq!(n > 0, s[i][k / 64] >> (k % 64) & 1 == 1);
            raw.write_all(&(n as u64).to_le_bytes()).unwrap();
            pos += usize::from(n > 0);
            odd += usize::from(n % 2 == 1);
        }
        if pos >= 255 {
            special.push(c.iter().position(|x| *x == 0))
        }
        let path = p
            .iter()
            .map(|&w| digits(w).map(|a| a.to_string()).join(""))
            .collect::<Vec<_>>()
            .join(" ");
        writeln!(
            index,
            "{i}\t{path}\t{pos}\t{}\t{}\t{odd}",
            c.iter().sum::<i64>(),
            pos - odd
        )
        .unwrap();
        let (offset, runs) = prefixes(p);
        // Match the six explicitly reconstructed (condition,query) probes.
        for (l, a, h, b) in [
            (0, 0, 255, 85),
            (0, 0, 255, 170),
            (85, 85, 170, 0),
            (170, 170, 85, 0),
            (15, 0, 31, 0),
            (15, 0, 31, 1),
        ] {
            let yes = ((a ^ b) & l & h) == 0 && event(offset, &runs, l | h, a | b).0;
            let no = (0..8).map(|i| 1 << i).any(|x| {
                h & x != 0 && ((a ^ !b) & l & x) == 0 && event(offset, &runs, l | x, a | (!b & x)).0
            });
            let any = |positive: bool| {
                c.iter()
                    .enumerate()
                    .any(|(k, n)| *n > 0 && (k & l) == a && ((k & h) == b) == positive)
            };
            assert_eq!((yes, no), (any(true), any(false)));
            checks[match (yes, no) {
                (true, false) => 0,
                (false, true) => 1,
                (true, true) => 2,
                (false, false) => 3,
            }] += 1;
        }
        if entire {
            for &(m, v) in &proper {
                let mut rest = 255 ^ m;
                let mut n = 0;
                loop {
                    n += c[v | rest];
                    if rest == 0 {
                        break;
                    }
                    rest = (rest - 1) & (255 ^ m)
                }
                let (a, b) = event(offset, &runs, m, v);
                assert_eq!((a, b), (n > 0, n % 2 == 1));
                all_bins[a as usize + b as usize] += 1;
            }
        }
        let mut obs: Vec<(usize, usize)> = (0..256).map(|z| (255, z)).collect();
        full += 256;
        // Systematic sample of 44,122 proper projections from the full product.
        while j < 44122 {
            let rank = j * 6305 * 1597 / 44122;
            if rank / 6305 != i {
                break;
            }
            obs.push(proper[rank % 6305]);
            j += 1;
            extra += 1;
        }
        for (m, v) in obs {
            let mut rest = 255 ^ m;
            let mut n = 0;
            loop {
                n += c[v | rest];
                if rest == 0 {
                    break;
                }
                rest = (rest - 1) & (255 ^ m)
            }
            let (a, b) = event(offset, &runs, m, v);
            assert_eq!((a, b), (n > 0, n % 2 == 1));
            bins[(a as usize) + (b as usize)] += 1;
            widths[m.count_ones() as usize] += 1;
            if m == 255 {
                all_bins[a as usize + b as usize] += 1;
            }
            events.write_all(&(i as u16).to_le_bytes()).unwrap();
            events
                .write_all(&[m as u8, v as u8, a as u8, b as u8])
                .unwrap();
            events.write_all(&(n as u64).to_le_bytes()).unwrap();
        }
    }
    assert_eq!(checks, [61, 7118, 1537, 866]);
    println!("9582 reconstructed Force comparisons [Is, Isnt, Both, Neither] {checks:?}");
    if entire {
        assert_eq!(all_bins, [3761548, 5258301, 1458068]);
        println!("All 10477917 events [impossible, positive even, odd] {all_bins:?}");
    }
    special.sort_unstable();
    assert_eq!(special, [None, Some(85), Some(170)]);
    assert_eq!((full, extra), (408832, 44122));
    println!(
        "81 words, 648 undirected links, 21 actions, {} closed support representatives",
        s.len()
    );
    println!(
        "{} full assignments plus {} proper projections = {} comparisons",
        full,
        extra,
        full + extra
    );
    println!("Impossible, positive even, odd {bins:?}");
    println!("By probe width {widths:?}");
    println!("Missing assignment on the three largest supports {special:?}");
}
