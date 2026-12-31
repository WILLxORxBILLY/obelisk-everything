//! Independent concrete-port oracle. No chart, arithmetic or rank helper
//! is imported from the implementation. All checks drive compiled Net pins.
use literal11::codec::{build, Scheme};
use std::array::from_fn;
use std::collections::HashSet;

const TOTAL: u128 = 288_860_735_533_098_613_311;
const STRIDE: u128 = 67 << 50;
const END: u128 = 3906 * STRIDE;

fn row(x: usize) -> usize {
    ((x & 0x15) << 1) | ((x & 0x2a) >> 1)
}
fn hit(x: usize, z: usize) -> usize {
    (row(x) & z).count_ones() as usize % 2
}
fn low(a: usize) -> usize {
    1 << a.trailing_zeros()
}

#[derive(Clone, Copy, Debug)]
struct Node {
    n: usize,
    x: usize,
    z: usize,
    rank: u128, // inside the fixed (n,x,z) population
}
fn leaf(x: usize, z: usize) -> Node {
    assert_eq!(hit(x, z), 1);
    Node {
        n: 1,
        x,
        z,
        rank: 0,
    }
}

struct Model {
    ends: Vec<[Vec<usize>; 2]>,
    mids: Vec<[Vec<usize>; 4]>,
    c: [[u128; 2]; 11],
}
impl Model {
    fn new() -> Self {
        // Sorting with the pivots *masked* preserves the order of compact
        // free-coordinate digits. Filter illegal names by enumeration.
        let mut ends: Vec<[Vec<usize>; 2]> = vec![Default::default(); 64];
        let mut mids: Vec<[Vec<usize>; 4]> = vec![Default::default(); 4096];
        for x in 1..64 {
            let a = row(x);
            let p = low(a);
            for z in (1..64).filter(|&z| z != x) {
                let t = hit(x, z);
                ends[x][t].push(z);
                let b = row(z);
                let q = low(if b & p == 0 { b } else { b ^ a });
                let groups = &mut mids[x * 64 + z];
                for y in (1..64).filter(|&y| y != x && y != z) {
                    groups[2 * hit(x, y) + hit(y, z)].push(y);
                }
                for g in groups {
                    g.sort_by_key(|&y| y & !(p | q));
                }
            }
            for group in &mut ends[x] {
                group.sort_by_key(|&z| z & !p);
            }
        }
        // Derive multiplicities from the actual junctions, checking
        // uniformity over all pairs before using a two-type count table.
        let mut fan = [[0u128; 4]; 2];
        for x in 1..64 {
            for z in (1..64).filter(|&z| z != x) {
                let s = &mut fan[hit(x, z)];
                let sizes = from_fn(|k| mids[x * 64 + z][k].len() as u128);
                if *s == [0; 4] {
                    *s = sizes;
                }
                assert_eq!(*s, sizes);
            }
        }
        let mut c = [[0u128; 2]; 11];
        c[1][1] = 1;
        for n in 2..=10 {
            for i in 1..n {
                for (t, groups) in fan.iter().enumerate() {
                    for (k, &m) in groups.iter().enumerate() {
                        c[n][t] += m * c[i][k / 2] * c[n - i][k % 2];
                    }
                }
            }
        }
        let result = Self { ends, mids, c };
        assert_eq!(result.base(11), TOTAL);
        result
    }

    fn per(&self, n: usize) -> u128 {
        30 * self.c[n][0] + 32 * self.c[n][1]
    }
    fn base(&self, n: usize) -> u128 {
        63 + (1..n).map(|m| 63 * self.per(m)).sum::<u128>()
    }
    fn local(&self, n: usize, t: usize) -> u128 {
        (1..n).map(|m| self.c[m][t]).sum()
    }
    fn encode(&self, mode: Mode, node: Node) -> u128 {
        let Node { n, x, z, rank } = node;
        let t = hit(x, z);
        assert!((1..64).contains(&x) && (1..64).contains(&z));
        if n == 0 {
            assert!(x == z && rank == 0);
        } else {
            assert!(x != z && rank < self.c[n][t]);
        }
        let local = self.local(n, t) + rank;
        match mode {
            Mode::Dense if n == 0 => (x - 1) as u128,
            Mode::Dense => {
                let d = self.ends[x][t].iter().position(|&e| e == z).unwrap() as u128;
                self.base(n)
                    + (x - 1) as u128 * self.per(n)
                    + 30 * t as u128 * self.c[n][0]
                    + d * self.c[n][t]
                    + rank
            }
            Mode::Stride if n == 0 => END + (x - 1) as u128,
            Mode::Stride => {
                let digit = if z == 63 { x } else { z };
                ((x - 1) * 62 + digit - 1) as u128 * STRIDE + local
            }
            Mode::Wide => ((x as u128) << 63) + ((z as u128) << 57) + local,
        }
    }

    fn parent(&self, mode: Mode, l: Node, r: Node) -> Node {
        let (x, y, z) = (l.x, l.z, r.z);
        let n = l.n + r.n;
        assert!(l.n > 0 && r.n > 0 && n <= 10 && y == r.x && x != z);
        let mut rank = 0;
        for i in 1..n {
            for (k, names) in self.mids[64 * x + z].iter().enumerate() {
                let a = self.c[i][k / 2];
                let b = self.c[n - i][k % 2];
                if i == l.n {
                    if let Some(d) = names.iter().position(|&name| name == y) {
                        rank += d as u128 * a * b;
                        rank += if matches!(mode, Mode::Dense) || l.n <= r.n {
                            l.rank * b + r.rank
                        } else {
                            r.rank * a + l.rank
                        };
                        return Node { n, x, z, rank };
                    }
                }
                rank += names.len() as u128 * a * b;
            }
        }
        unreachable!()
    }
}

#[derive(Debug, Copy, Clone)]
enum Mode {
    Dense,
    Stride,
    Wide,
}
impl Mode {
    fn width(self) -> usize {
        if matches!(self, Mode::Wide) {
            69
        } else {
            68
        }
    }
    fn scheme(self) -> Scheme {
        match self {
            Self::Dense => Scheme::Dense,
            Self::Stride => Scheme::Stride,
            Self::Wide => Scheme::Wide,
        }
    }
}

// Separate output words avoid truncation at 128 bits. The first includes
// the valid flag at bit zero. Refused requests must clear every payload bit.
type Job = [u128; 4];
#[derive(Default)]
struct Jobs {
    load: Vec<Job>,
    join: Vec<Job>,
    split: Vec<Job>,
    open: Vec<Job>,
}
impl Jobs {
    fn observe(&mut self, node: Node, packet: u128, children: Option<(u128, u128)>) {
        let Node { x, z, n, .. } = node;
        let actor = if n == 1 { x ^ z } else { 0 };
        let data = x | (z << 6) | (n << 12) | (actor << 16);
        self.open.push([packet, 0, 1 + 2 * data as u128, 0]);
        if let Some((a, b)) = children {
            self.split.push([packet, 0, 2 * a + 1, b]);
            self.join.push([a, b, 2 * packet + 1, 0]);
        } else {
            self.split.push([packet, 0, 0, 0]);
        }
    }
    fn bad(&mut self, code: u128, left: u128, right: u128) {
        self.open.push([code, 0, 0, 0]);
        self.split.push([code, 0, 0, 0]);
        self.join.push([code, right, 0, 0]);
        self.join.push([left, code, 0, 0]);
    }

    fn run(&self, mode: Mode) {
        let w = mode.width();
        for (name, jobs, ins, outs) in [
            ("Load", &self.load, [6, 6], [1 + w, 0]),
            ("Join", &self.join, [w, w], [1 + w, 0]),
            ("Split", &self.split, [w, 0], [1 + w, w]),
            ("Open", &self.open, [w, 0], [23, 0]),
        ] {
            let g = build(mode.scheme(), name);
            assert_eq!(g.pins().len(), ins[0] + ins[1]);
            assert_eq!(g.taps().len(), outs[0] + outs[1]);
            for batch in jobs.chunks(64) {
                let mut input = vec![0; ins[0] + ins[1]];
                for (lane, job) in batch.iter().enumerate() {
                    for field in 0..2 {
                        let mut word = job[field];
                        assert!(word < 1 << ins[field]);
                        while word != 0 {
                            input[field * ins[0] + word.trailing_zeros() as usize] |= 1u64 << lane;
                            word &= word - 1;
                        }
                    }
                }
                let out = g.eval(&input);
                for (lane, job) in batch.iter().enumerate() {
                    let read = |v: &[u64]| {
                        v.iter()
                            .rev()
                            .fold(0u128, |x, &y| 2 * x + ((y >> lane) & 1) as u128)
                    };
                    let (a, b) = out.split_at(outs[0]);
                    assert_eq!(
                        [read(a), read(b)],
                        job[2..],
                        "{mode:?} {name} inputs {:?}",
                        &job[..2]
                    );
                }
            }
            eprintln!("{mode:?} {name}: {} exact checks", jobs.len());
        }
    }
}

fn small(m: &Model, mode: Mode, jobs: &mut Jobs) {
    let code = |a| m.encode(mode, a);
    let mut seen = HashSet::new();
    for x in 0..64 {
        for a in 0..64 {
            let mut expected = 0;
            if x != 0 && (a == 0 || hit(x, a) == 1) {
                let node = Node {
                    x,
                    z: x ^ a,
                    n: usize::from(a != 0),
                    rank: 0,
                };
                let packet = code(node);
                assert!(seen.insert(packet));
                jobs.observe(node, packet, None);
                expected = packet * 2 + 1;
            }
            jobs.load.push([x as u128, a as u128, expected, 0]);
        }
    }
    assert_eq!(seen.len(), 2079);

    // Every composable pair of guarded leaves, including all AA collapses,
    // plus a broken junction for each surviving pair.
    for x in 1..64 {
        let empty = code(Node {
            x,
            z: x,
            n: 0,
            rank: 0,
        });
        for &y in &m.ends[x][1] {
            let l = leaf(x, y);
            let a = code(l);
            jobs.join.push([empty, a, 0, 0]);
            jobs.join.push([
                a,
                code(Node {
                    x: y,
                    z: y,
                    n: 0,
                    rank: 0,
                }),
                0,
                0,
            ]);
            jobs.join.push([a, a, 0, 0]);
            for &z in &m.ends[y][1] {
                let r = leaf(y, z);
                let b = code(r);
                if x == z {
                    jobs.join.push([a, b, 0, 0]);
                    continue;
                }
                let p = m.parent(mode, l, r);
                let c = code(p);
                assert!(seen.insert(c));
                jobs.observe(p, c, Some((a, b)));
                let other = m.mids[64 * x + z][3]
                    .iter()
                    .copied()
                    .find(|&v| v != y)
                    .unwrap();
                jobs.join.push([a, code(leaf(other, z)), 0, 0]);
            }
        }
    }
    assert_eq!(seen.len(), 64575);
    if matches!(mode, Mode::Dense) {
        assert_eq!(seen.iter().max(), Some(&64574));
    }

    let via = |y| code(m.parent(mode, leaf(10, y), leaf(y, 15)));
    assert_ne!(via(11), via(14));
    jobs.join
        .push([code(leaf(10, 11)), code(leaf(14, 15)), 0, 0]);

    // The same three actual lines can have two legal bracketings. Also
    // (AA)A and A(AA) have no first legal internal join, checked above.
    let z = m.ends[15][1]
        .iter()
        .copied()
        .find(|&z| z != 10 && z != 11)
        .unwrap();
    let (a, b, c) = (leaf(10, 11), leaf(11, 15), leaf(15, z));
    let (ab, bc) = (m.parent(mode, a, b), m.parent(mode, b, c));
    let (l, r) = (m.parent(mode, ab, c), m.parent(mode, a, bc));
    assert_ne!(code(l), code(r));
    jobs.observe(l, code(l), Some((code(ab), code(c))));
    jobs.observe(r, code(r), Some((code(a), code(bc))));
}

// Recursively check that every actual child is the packet required for
// the next split, all the way to primitive lines. Each split receives
// only its own parent address.
fn descend(m: &Model, mode: Mode, jobs: &mut Jobs, p: Node) {
    if p.n == 1 {
        return;
    }
    let mut residual = p.rank;
    for i in 1..p.n {
        let j = p.n - i;
        for (k, names) in m.mids[p.x * 64 + p.z].iter().enumerate() {
            let a = m.c[i][k / 2];
            let b = m.c[j][k % 2];
            for &y in names {
                if residual >= a * b {
                    residual -= a * b;
                    continue;
                }
                let (l, r) = if matches!(mode, Mode::Dense) || i <= j {
                    (residual / b, residual % b)
                } else {
                    (residual % a, residual / a)
                };
                let left = Node {
                    n: i,
                    x: p.x,
                    z: y,
                    rank: l,
                };
                let right = Node {
                    n: j,
                    x: y,
                    z: p.z,
                    rank: r,
                };
                let code = |p| m.encode(mode, p);
                assert_eq!(code(p), code(m.parent(mode, left, right)));
                jobs.observe(p, code(p), Some((code(left), code(right))));
                descend(m, mode, jobs, left);
                descend(m, mode, jobs, right);
                return;
            }
        }
    }
    unreachable!()
}

fn deep(m: &Model, mode: Mode, jobs: &mut Jobs) {
    let code = |p| m.encode(mode, p);
    let mut state = 0xd357_2d84_b6a1_a972u64;
    let mut next = || {
        state = state
            .wrapping_mul(6364136223846793005)
            .wrapping_add(1442695040888963407);
        state >> 2
    };
    // Test the first and last rank of every nonempty (n,t,i,u,v) block;
    // also independent interior ranks with changing names and pivots.
    let mut blocks = 0;
    for n in 2..=10 {
        for t in 0..2 {
            for i in 1..n {
                let j = n - i;
                for k in 0..4 {
                    let a = m.c[i][k / 2];
                    let b = m.c[j][k % 2];
                    if a * b == 0 {
                        continue;
                    }
                    blocks += 1;
                    for trial in 0..10 {
                        let x = match trial {
                            0 => 1,
                            1 => 63,
                            _ => 1 + next() as usize % 63,
                        };
                        let ends = &m.ends[x][t];
                        let z = ends[match trial {
                            0 => 0,
                            1 => ends.len() - 1,
                            _ => next() as usize % ends.len(),
                        }];
                        let names = &m.mids[x * 64 + z][k];
                        let (y, l, r) = match trial {
                            0 => (names[0], 0, 0),
                            1 => (*names.last().unwrap(), a - 1, b - 1),
                            _ => (
                                names[next() as usize % names.len()],
                                next() as u128 % a,
                                next() as u128 % b,
                            ),
                        };
                        let left = Node {
                            n: i,
                            x,
                            z: y,
                            rank: l,
                        };
                        let right = Node {
                            n: j,
                            x: y,
                            z,
                            rank: r,
                        };
                        let p = m.parent(mode, left, right);
                        jobs.observe(p, code(p), Some((code(left), code(right))));
                        descend(m, mode, jobs, left);
                        descend(m, mode, jobs, right);
                        if n == 10 {
                            let more = m.ends[z][1].iter().copied().find(|&w| w != x).unwrap();
                            jobs.join.push([code(p), code(leaf(z, more)), 0, 0]);
                        }
                        let reverse = Node {
                            n,
                            x: z,
                            z: x,
                            rank: p.rank,
                        };
                        if n <= 5 {
                            jobs.join.push([code(p), code(reverse), 0, 0]);
                        }
                    }
                }
            }
            // Include the absolute edges of the length/type range at all
            // starts, including x=63 in the final block.
            for x in 1..64 {
                let ends = &m.ends[x][t];
                for (z, rank) in [(ends[0], 0), (*ends.last().unwrap(), m.c[n][t] - 1)] {
                    descend(m, mode, jobs, Node { n, x, z, rank });
                }
            }
        }
    }
    assert_eq!(blocks, 290);
}

fn padded(m: &Model, mode: Mode, jobs: &mut Jobs) {
    let left = m.encode(mode, leaf(10, 11));
    let right = m.encode(mode, leaf(11, 15));
    let mut refuse = |bad| jobs.bad(bad, left, right);
    refuse((1 << mode.width()) - 1);
    match mode {
        Mode::Dense => {
            refuse(TOTAL);
            refuse(TOTAL + 1);
        }
        Mode::Stride => {
            refuse(END + 63);
            refuse(END + 64);
        }
        Mode::Wide => {
            refuse(0);
            for x in 1..64_u128 {
                refuse(x << 63);
                refuse(x << 57);
                refuse((x << 63) + (x << 57) + 1);
            }
        }
    }
    if !matches!(mode, Mode::Dense) {
        for x in 1..64 {
            for z in (1..64).filter(|&z| x != z) {
                let t = hit(x, z);
                let start = m.encode(
                    mode,
                    Node {
                        x,
                        z,
                        n: 2 - t,
                        rank: 0,
                    },
                );
                refuse(start + m.local(11, t));
                refuse(
                    start
                        + if matches!(mode, Mode::Wide) {
                            (1 << 57) - 1
                        } else {
                            STRIDE - 1
                        },
                );
            }
        }
    }
}

#[test]
fn literal_families() {
    let m = Model::new();
    for mode in [Mode::Dense, Mode::Stride, Mode::Wide] {
        let mut jobs = Jobs::default();
        small(&m, mode, &mut jobs);
        deep(&m, mode, &mut jobs);
        padded(&m, mode, &mut jobs);
        jobs.run(mode);
    }
}
