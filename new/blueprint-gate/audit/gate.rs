// Standalone verifier. Input carries only tag, seed and ordered installation addresses.
// No gate target, actor order, signs, hit bits, expected grades or rank tables enter.
use std::io::{self, BufRead};
type Bank = [u8; 9];
const H: [u8; 5] = [36, 67, 96, 99, 100];
const PAIRS: [(u8, u8); 4] = [(6, 33), (9, 18), (105, 106), (151, 255)];
const EDGES: [(u8, u8); 12] = [
    (0, 1),
    (0, 2),
    (0, 4),
    (1, 3),
    (1, 5),
    (2, 3),
    (2, 6),
    (3, 7),
    (4, 5),
    (4, 6),
    (5, 7),
    (6, 7),
];
fn q(x: u8) -> u8 {
    let mut a = x.count_ones() as u8;
    for (i, j) in EDGES {
        a ^= (x >> i) & (x >> j);
    }
    a & 1
}
fn b(x: u8, y: u8) -> u8 {
    q(x) ^ q(y) ^ q(x ^ y)
}
fn rank(mut v: [u16; 9]) -> usize {
    let mut r = 0;
    for k in 0..9 {
        if let Some(p) = (r..9).find(|&i| v[i] & (1 << k) != 0) {
            v.swap(r, p);
            for i in r + 1..9 {
                if v[i] & (1 << k) != 0 {
                    v[i] ^= v[r];
                }
            }
            r += 1;
        }
    }
    r
}
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
struct Word {
    x: u8,
    z: u8,
    s: u8,
}
const I: Word = Word { x: 0, z: 0, s: 0 };
fn dot(x: u8, y: u8) -> u8 {
    ((x & y).count_ones() & 1) as u8
}
impl Word {
    fn at(v: u8) -> Self {
        let mut w = I;
        for (k, (p, r)) in PAIRS.iter().enumerate() {
            w.x |= b(v, *r) << k;
            w.z |= b(v, *p) << k;
        }
        w
    }
    fn mul(self, r: Self) -> Self {
        Word {
            x: self.x ^ r.x,
            z: self.z ^ r.z,
            s: self.s ^ r.s ^ dot(self.z, r.x),
        }
    }
    fn inv(self) -> Self {
        Word {
            s: self.s ^ dot(self.z, self.x),
            ..self
        }
    }
    fn neg(self, s: u8) -> Self {
        Word {
            s: self.s ^ s,
            ..self
        }
    }
    fn scalar(self) -> u8 {
        assert_eq!((self.x, self.z), (0, 0));
        self.s
    }
    fn grade(self) -> u8 {
        PAIRS.iter().enumerate().fold(0, |v, (k, (p, r))| {
            v ^ p * ((self.x >> k) & 1) ^ r * ((self.z >> k) & 1)
        })
    }
}
fn algebra() {
    let mut singular = Vec::new();
    for v in 0..=255 {
        if v != 0 && q(v) == 0 {
            singular.push(v);
        }
        let a = Word::at(v);
        assert_eq!(a.grade(), v);
        assert_eq!(a.mul(a).scalar(), q(v));
        assert_eq!(a.mul(a.inv()), I);
        for u in 0..=255 {
            let c = Word::at(u);
            assert_eq!(a.mul(c), c.mul(a).neg(b(u, v)));
            assert_eq!(a.mul(c).grade(), u ^ v);
        }
    }
    assert_eq!(singular.len(), 135);
    assert_eq!(H.into_iter().fold(0, |r, g| r ^ g), 0);
    for a in H {
        assert_eq!(q(a), 0);
        for c in H {
            assert_eq!(b(a, c), u8::from(a != c));
        }
    }
    eprintln!("Four-cell real word encoding checked on 256 grades, 65536 ordered pairs");
}
fn gram(v: Bank) -> [u16; 9] {
    v.map(|x| {
        v.iter()
            .enumerate()
            .fold(0, |s, (j, y)| s | ((b(x, *y) as u16) << j))
    })
}
fn bit(g: &[u16; 9], i: usize, j: usize) -> u8 {
    ((g[i] >> j) & 1) as u8
}
fn graph(v: &mut [u16; 9], i: usize, j: usize) -> u8 {
    assert_ne!(i, j);
    let h = bit(v, i, j);
    if h == 1 {
        // Conjugate by the elementary matrix. Row then column, including diagonal.
        v[j] ^= v[i];
        for row in v {
            *row ^= ((*row >> i) & 1) << j;
        }
    }
    h
}
fn mask(v: &Bank, t: usize) -> u8 {
    H.iter()
        .enumerate()
        .fold(0, |s, (k, g)| s | (b(*g, v[t]) << k))
}
fn weight(v: &Bank, t: usize) -> u32 {
    mask(v, t).count_ones()
}
fn slot(v: &Bank, g: u8) -> usize {
    v.iter().position(|&x| x == g).unwrap()
}
fn propagate(path: &[(usize, usize)], t: usize) -> u16 {
    let mut z = 1u16 << t;
    for &(i, j) in path.iter().rev() {
        z ^= ((z >> i) & 1) << j;
    }
    z
}

// Rows of the grade lift L1 are independent. Express every initial row in that basis.
// Column t of the expression matrix is the predicted final sign debt from a unit at t.
fn lift(v: u8) -> u16 {
    u16::from(v) | (u16::from(q(v) ^ 1) << 8)
}
fn endpoint_columns(initial: Bank, installed: Bank) -> [u16; 9] {
    let mut cols = [0u16; 9];
    let mut inv_table = [None; 512];
    for sub in 0u16..512 {
        let row = installed
            .iter()
            .enumerate()
            .fold(0u16, |x, (j, v)| x ^ (((sub >> j) & 1) * lift(*v)));
        assert_eq!(inv_table[row as usize].replace(sub), None);
    }
    for (i, v) in initial.into_iter().enumerate() {
        let combo = inv_table[lift(v) as usize].unwrap();
        for (j, col) in cols.iter_mut().enumerate() {
            *col |= ((combo >> j) & 1) << i;
        }
    }
    cols
}
fn check_option(v: &Bank, j: usize, prep: bool, mode: u8) {
    let mut x = v[j];
    let a = if prep {
        let g = H.into_iter().find(|&g| b(g, x) == 1).unwrap();
        x ^= g;
        g
    } else {
        0
    };
    let direct = x;
    let hits: Vec<_> = H.into_iter().filter(|&g| b(g, x) == 1).collect();
    let miss: Vec<_> = H.into_iter().filter(|&g| b(g, x) == 0).collect();
    assert_eq!(hits.len(), 2);
    let order = [hits[0], miss[0], hits[1], miss[1], miss[2]];
    let mut tail = [0, 1, 2];
    if mode == 1 {
        tail.reverse();
    }
    let mut w = I;
    for (n, k) in [0, 1, 2, 3, 4, 3].into_iter().chain(tail).enumerate() {
        let g = order[k];
        assert_eq!(b(g, x), u8::from(n != 4));
        if n != 4 {
            x ^= g;
            w = w.mul(Word::at(g));
        }
    }
    assert_eq!(x, direct);
    assert_eq!(w.scalar(), mode ^ 1);
    if prep {
        assert_eq!(b(a, x), 1);
        x ^= a;
    }
    assert_eq!(x, v[j]);
}
#[derive(Clone)]
struct State {
    v: Bank,
    graph: [u16; 9],
    input: [u16; 9],
    w: [Word; 9],
    late: [Word; 9],
    trace: Vec<[usize; 6]>,
    stale: Vec<usize>,
    versions: [u8; 9],
    discrepancy: u16,
    signs: Vec<u8>,
}
impl State {
    fn new(v: Bank) -> Self {
        let u = v.map(Word::at);
        let s = Self {
            v,
            graph: gram(v),
            input: gram(v),
            w: u,
            late: u,
            trace: vec![],
            stale: vec![],
            versions: [0; 9],
            discrepancy: 0,
            signs: vec![],
        };
        s.valid();
        s
    }
    fn valid(&self) {
        assert_eq!(self.graph, gram(self.v));
        assert_eq!(rank(self.graph), 8);
        assert_eq!(rank(self.v.map(u16::from)), 8);
        assert_eq!(
            rank(self.v.map(|x| u16::from(x) | (u16::from(q(x) ^ 1) << 8))),
            9
        );
        for j in 0..9 {
            assert_eq!(self.w[j].grade(), self.v[j]);
            assert_eq!(
                self.w[j].neg(((self.discrepancy >> j) & 1) as u8),
                self.late[j]
            );
        }
    }
    fn turn(&mut self, i: usize, j: usize, inv: bool) -> u8 {
        let old = self.v[j];
        let hit = graph(&mut self.graph, i, j);
        if hit != bit(&self.input, i, j) {
            self.stale.push(self.trace.len());
        }
        assert_eq!(b(self.v[i], old), hit);
        if hit == 1 {
            self.v[j] ^= self.v[i];
            self.versions[j] += 1;
            self.discrepancy ^= ((self.discrepancy >> i) & 1) << j;
            for w in [&mut self.w, &mut self.late] {
                w[j] = w[j].mul(if inv { w[i].inv() } else { w[i] });
            }
        }
        self.valid();
        self.trace.push([
            i,
            j,
            hit as usize,
            old as usize,
            self.v[j] as usize,
            rank(self.graph),
        ]);
        self.signs.push(self.w[j].s);
        hit
    }
}
#[derive(Default)]
struct Stats {
    n: usize,
    events: usize,
    stale_events: usize,
    stale_runs: usize,
    stale_test: usize,
    static_ref: usize,
    prep: usize,
    late: [usize; 10],
    best: [usize; 10],
    better: usize,
    frontier: [[usize; 10]; 10],
    worst: Vec<String>,
    stale_first: [usize; 4],
}
fn run(kind: &str, tag: &str, seed: u8, path: &[(usize, usize)], mode: u8, a: &mut Stats) {
    let initial = match tag {
        "E" => [1, 2, 4, 8, 16, 32, 64, 128, seed],
        "U" => [14, 13, 11, 7, 16, 32, 64, 128, seed],
        _ => panic!(),
    };
    assert_eq!(q(seed), 0);
    assert_ne!(seed, 0);
    let mut state = State::new(initial);
    for &(i, j) in path {
        assert_eq!(state.turn(i, j, false), 1);
    }
    for g in H {
        assert_eq!(state.v.iter().filter(|&&x| g == x).count(), 1);
    }
    let installed = state.clone();
    let cols = endpoint_columns(initial, installed.v);
    for (j, m) in cols.into_iter().enumerate() {
        assert_eq!(m, propagate(path, j));
    }
    let mut options: Vec<_> = (0..9)
        .filter(|&j| !H.contains(&state.v[j]) && weight(&state.v, j) == 2)
        .collect();
    let mut prep = None;
    if options.is_empty() {
        assert_eq!(tag, "E");
        assert!(matches!(seed, 191 | 248 | 255));
        options = (0..9)
            .filter(|&j| !H.contains(&state.v[j]) && weight(&state.v, j) == 4)
            .collect();
        assert_eq!(options.len(), 4);
        prep = Some(
            H.into_iter()
                .find(|&g| b(g, state.v[options[0]]) == 1)
                .unwrap(),
        );
    }
    for &j in &options {
        check_option(&installed.v, j, prep.is_some(), mode);
    }
    let t = if prep.is_none() && options.contains(&7) {
        7
    } else {
        options[0]
    };
    if let Some(g) = prep {
        assert_eq!((g, t, state.v[t]), (36, 0, 1));
        assert_eq!(state.turn(slot(&state.v, g), t, false), 1);
        assert_eq!(state.v[t], 37);
        a.prep += 1;
    }
    let hits: Vec<_> = H.into_iter().filter(|&g| b(g, state.v[t]) == 1).collect();
    let miss: Vec<_> = H.into_iter().filter(|&g| b(g, state.v[t]) == 0).collect();
    let order = [hits[0], miss[0], hits[1], miss[1], miss[2]];
    let slots = order.map(|g| slot(&state.v, g));
    if kind == "ten" {
        assert_eq!(order, [36, 96, 67, 99, 100]);
        assert_eq!((t, state.v[t]), (7, 128));
    }
    let begin = state.clone();
    let mut counts = [0; 5];
    let mut live = I;
    let mut seq = [0, 1, 2, 3, 4, 3, 0, 1, 2];
    if mode == 1 {
        seq[6..].reverse();
    }
    let mut raw = vec![];
    let mut stale_at_start = vec![];
    let mut factors = vec![];
    for (k, c) in seq.into_iter().enumerate() {
        let i = slots[c];
        let actor = state.w[i];
        assert_eq!(actor, begin.w[i]);
        assert_eq!(actor.mul(actor), I);
        raw.push(bit(&state.input, i, t));
        stale_at_start.push(bit(&begin.graph, i, t));
        let h = state.turn(i, t, false);
        assert_eq!(h, u8::from(k != 4));
        if h == 1 {
            counts[c] += 1;
            live = live.mul(actor);
            factors.push(actor);
        }
        assert_eq!(begin.w[t].mul(live), state.w[t]);
    }
    assert_eq!(stale_at_start, [1, 0, 1, 0, 0, 0, 1, 0, 1]);
    assert_eq!(state.v, begin.v);
    assert_eq!(state.graph, begin.graph);
    assert_eq!(counts, [2, 2, 2, 2, 0]);
    let grouped = slots[..4]
        .iter()
        .fold(I, |g, &i| g.mul(state.w[i]).mul(state.w[i]));
    let sign = grouped.inv().mul(live).scalar();
    assert_eq!(sign, 1 ^ mode);
    assert_eq!(state.w[t].s ^ begin.w[t].s, sign);
    let delta = begin.w[t].inv().mul(state.w[t]);
    assert_eq!(delta, live);
    for k in 0..8 {
        let w = factors
            .iter()
            .enumerate()
            .fold(I, |g, (i, &y)| g.mul(y.neg(u8::from(i == k))));
        assert_eq!(w.scalar(), sign ^ 1);
    }
    // Repair now, and independently keep the late branch unrepaired.
    state.w[t] = state.w[t].mul(delta.inv());
    state.discrepancy = (sign as u16) << t;
    state.valid();
    assert_eq!(state.w, begin.w);
    if let Some(g) = prep {
        assert_eq!(state.turn(slot(&state.v, g), t, true), 1);
    }
    assert_eq!(state.v, installed.v);
    assert_eq!(state.w, installed.w);
    for &(i, j) in path.iter().rev() {
        assert_eq!(state.turn(i, j, true), 1);
    }
    assert_eq!(state.v, initial);
    assert_eq!(state.w, initial.map(Word::at));
    assert_eq!(state.discrepancy, propagate(path, t) * u16::from(sign));
    assert_eq!(state.graph, state.input);
    let late = state.discrepancy.count_ones() as usize;
    let best_slot = *options
        .iter()
        .min_by_key(|&&j| propagate(path, j).count_ones())
        .unwrap();
    let best = (propagate(path, best_slot).count_ones() as usize) * (sign as usize);
    assert!(best <= late);

    // Every non-H slot has two or four hits on these banks. Preparation by any
    // hitting H turns a weight-four target into weight two. It cannot change
    // the sign mask on undo, as the only changed sign then belongs to target.
    let mut extra = 9;
    for j in 0..9 {
        if H.contains(&installed.v[j]) {
            continue;
        }
        let w = weight(&installed.v, j);
        assert!(w == 2 || w == 4);
        check_option(&installed.v, j, w == 4, mode);
        extra = extra.min(cols[j].count_ones() as usize);
    }
    assert!(mode == 1 || extra <= best);
    if mode == 0 {
        a.frontier[best][extra] += 1;
    }
    if mode == 0 {
        a.late[late] += 1;
        a.best[best] += 1;
        if best < late {
            a.better += 1;
        }
        if late > 3 {
            a.worst.push(format!("{tag}{seed}:{}", state.discrepancy));
        }
    }
    a.n += 1;
    a.events += state.trace.len();
    a.static_ref += raw[4] as usize;
    a.stale_test += usize::from(raw != [1, 1, 1, 1, 0, 1, 1, 1, 1]);
    a.stale_events += state.stale.len();
    if let Some(&p) = state.stale.first() {
        a.stale_runs += 1;
        let n = begin.trace.len();
        a.stale_first[if p < n {
            0
        } else if p < n + 4 {
            1
        } else if p == n + 4 {
            2
        } else {
            3
        }] += 1;
    }
    let pre = prep.map_or_else(|| "null".into(), |g| g.to_string());
    println!(concat!(
        "{{\"kind\":\"{}\",\"tag\":\"{}\",\"seed\":{},\"mode\":{},\"target\":{},\"prep\":{},",
        "\"order\":{:?},\"slots\":{:?},\"initial\":{:?},\"events\":{:?},\"sign\":{},\"counts\":{:?},\"final\":{:?},",
        "\"write_counts\":{:?},\"stale_events\":{:?},\"static_test\":{:?},\"target_signs\":{:?},",
        "\"late_mask\":{},\"best_target\":{},\"best_weight\":{}}}"),
        kind,tag,seed,mode,t,pre,order,slots,initial,state.trace,sign,counts,state.v,
        state.versions,state.stale,raw,state.signs,state.discrepancy,best_slot,best);
}
fn log(kind: &str, a: &Stats) {
    eprintln!(
        "{kind}: routes {}, attempts {}, preparations {}, grade writes {}, refusals {}",
        a.n,
        a.events,
        a.prep,
        a.events - a.n,
        a.n
    );
    eprintln!(
        "  Original-port errors: {} routes, {} attempts, {} tests, {} false hit at E",
        a.stale_runs, a.stale_events, a.stale_test, a.static_ref
    );
    eprintln!(
        "  First errors [install/prep, first four, fifth, later] {:?}",
        a.stale_first
    );
    eprintln!("  Frozen pretest matrix fails at B in every route");
    eprintln!(
        "  Late local sign costs (negative only, indexed by weight) {:?}",
        a.late
    );
    eprintln!("  Maximums above three [bank seed : mask] {:?}", a.worst);
    eprintln!(
        "  Same write budget, reassigning target only, improves {}. Histogram {:?}",
        a.better, a.best
    );

    for (j, hist) in a.frontier.iter().enumerate() {
        for (k, n) in hist.iter().enumerate() {
            if *n != 0 {
                eprintln!("  Optimal late weight {j} at minimum writes, {k} allowing a prepared target: {n} layouts");
            }
        }
    }
    eprintln!(
        "  {} single-use sign substitutions flipped relative sign without changing grade input",
        a.n * 8
    );
}
fn main() {
    algebra();
    eprintln!("Endpoint-lift propagation checked on nine defect columns per route. Every same-cost direct/one-H-prepared target replayed within each frozen bank.");
    let mut all = Stats::default();
    let mut ten = Stats::default();
    let mut seen = std::collections::BTreeSet::new();
    for ln in io::stdin().lock().lines() {
        let line = ln.unwrap();
        let mut data = line.split_whitespace();
        let kind = data.next().unwrap();
        let tag = data.next().unwrap();
        let seed = data.next().unwrap().parse().unwrap();
        assert!(seen.insert((kind.to_string(), tag.to_string(), seed)));
        let mut path = vec![];
        while let Some(i) = data.next() {
            path.push((i.parse().unwrap(), data.next().unwrap().parse().unwrap()));
        }
        let sink = match kind {
            "all" => &mut all,
            "ten" => &mut ten,
            _ => panic!(),
        };
        for mode in [0, 1] {
            run(kind, tag, seed, &path, mode, sink);
        }
    }
    assert_eq!((all.n, ten.n, all.prep, ten.prep), (540, 20, 6, 0));
    log("all", &all);
    log("ten", &ten);
}
