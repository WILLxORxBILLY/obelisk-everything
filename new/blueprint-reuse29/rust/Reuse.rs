// Reconstruct the exchange menu from actual permutations. No precomputed graph,
// interval counter, solver, or access to an implicit matching name is used.
// The caller must preserve a labelled occurrence and permit its reinstatement.
use std::collections::VecDeque;
use std::io::{BufWriter, Write};
type Perm = [u8; 3];
const UNIT: Perm = [0, 1, 2];
fn owner(w: usize, i: usize) -> u8 {
    (w / [27, 9, 3, 1][i / 2] % 3) as u8
}
fn dist(a: Perm, b: Perm) -> u8 {
    match (0..3).filter(|&i| a[i] == b[i]).count() {
        3 => 0,
        1 => 1,
        0 => 2,
        _ => unreachable!(),
    }
}
fn matching(a: usize, b: usize, j: usize, odd: bool) -> Perm {
    let (x, y) = (owner(a, j), owner(b, j));
    [0, 1, 2].map(|c| (y + (if odd { x + 3 - c } else { c + 3 - x })) % 3)
}
fn menu(a: usize, b: usize) -> Vec<u8> {
    (0..=255u8)
        .filter(|&s| {
            let (mut p, mut c) = (UNIT, 0);
            for j in 0..8 {
                let q = matching(a, b, j, s >> j & 1 == 1);
                c += dist(p, q);
                if c > 2 {
                    return false;
                }
                p = q;
            }
            c + dist(p, UNIT) == 2
        })
        .collect()
}
// Lexicographic shortest return along singleton links, from 0021 to 0001.
fn find() -> (Vec<usize>, [u8; 3], Vec<u8>) {
    let mut g = vec![Vec::new(); 81];
    for a in 0..81 {
        for b in a + 1..81 {
            if let [s] = menu(a, b)[..] {
                g[a].push((b, s));
                g[b].push((a, s))
            }
        }
    }
    assert_eq!(g.iter().map(Vec::len).sum::<usize>(), 804);
    let mut q = VecDeque::from([(vec![1, 7], vec![])]);
    let mut seen = [false; 81];
    while let Some((p, m)) = q.pop_front() {
        let a = *p.last().unwrap();
        if a == 1 {
            return (p, menu(1, 7).try_into().unwrap(), m);
        }
        if std::mem::replace(&mut seen[a], true) {
            continue;
        }
        for &(b, s) in &g[a] {
            let (mut r, mut z) = (p.clone(), m.clone());
            r.push(b);
            z.push(s);
            q.push_back((r, z))
        }
    }
    unreachable!()
}
fn pack(t: [u8; 3]) -> u32 {
    u32::from_le_bytes([t[0], t[1], t[2], 0])
}
// Inspect the two detours in cyclic order. Transport both owners and
// reconstruct the order bit without invoking the XOR update.
fn direct(a: usize, b: usize, mask: u32, w: u32) -> u32 {
    let mut z = 0;
    for i in 0..24 {
        let j = i % 8;
        let p = matching(a, b, j, mask >> i & 1 == 1);
        let (x, y) = (owner(a, j), owner(b, j));
        assert_eq!(p[x as usize], y);
        let read = |r: u8| p[((x + 1 + r) % 3) as usize];
        let c = (w >> i & 1) as u8;
        let (f, h) = (read(c), read(c ^ 1));
        let t = if f == (y + 1) % 3 { 0u8 } else { 1 };
        assert_eq!((f, h), ((y + 1 + t) % 3, (y + 2 - t) % 3));
        z |= u32::from(t) << i;
    }
    z
}
#[derive(Clone, Copy, Debug)]
struct Exc([u32; 4]);
impl Exc {
    fn go(self, mut w: u32) -> u32 {
        for m in self.0 {
            w ^= m
        }
        w
    }
    fn undo(self, mut w: u32) -> u32 {
        for m in self.0.into_iter().rev() {
            w ^= m
        }
        w
    }
}
// The first trit remains free. Freeze each other sector to its middle
// alternative via both current readings. Only then compact the label.
fn install() -> ([Exc; 3], u32) {
    let (p, o, m) = find();
    assert_eq!(
        (p.as_slice(), o, m.as_slice()),
        (
            &[1usize, 7, 8, 0, 1][..],
            [48, 112, 240],
            &[192, 240, 192][..]
        )
    );
    for e in p.windows(2) {
        assert_eq!(menu(e[0], e[1]), menu(e[1], e[0]))
    }
    let k = pack([m[0] ^ m[1] ^ m[2]; 3]);
    let mut kept = vec![];
    let mut removed = [0; 4];
    let mut flipped = [0; 4];
    let mut ends = vec![];
    for &a in &o {
        for &b in &o {
            for &c in &o {
                let e = Exc([
                    pack([a, b, c]),
                    pack([m[0]; 3]),
                    pack([m[1]; 3]),
                    pack([m[2]; 3]),
                ]);
                // Both possible order bits in every local position plus a mixed start.
                for w in [0, 0xffffff, 0xa05302] {
                    let mut z = w;
                    for i in 0..4 {
                        let before = z;
                        z = direct(p[i], p[i + 1], e.0[i], z);
                        assert_eq!(z, before ^ e.0[i]);
                    }
                    assert_eq!(z, e.go(w));
                    for i in (0..4).rev() {
                        let before = z;
                        z = direct(p[i + 1], p[i], e.0[i], z);
                        assert_eq!(z, before ^ e.0[i]);
                    }
                    assert_eq!((z, e.undo(e.go(w))), (w, w))
                }
                let z = e.go(0);
                ends.push(z);
                let v = z ^ k;
                let ok = [14, 15, 22, 23].map(|i| v >> i & 1 == u32::from(i % 2 == 0));
                if ok.iter().all(|&t| t) {
                    kept.push(e)
                }
                for i in 0..4 {
                    if (0..4).all(|j| i == j || ok[j]) {
                        removed[i] += 1;
                        if !ok[i] {
                            flipped[i] += 1
                        }
                    }
                }
            }
        }
    }
    ends.sort_unstable();
    ends.dedup();
    assert_eq!(ends.len(), 27);
    assert_eq!((removed, flipped), ([6; 4], [3; 4]));
    let bank: [Exc; 3] = kept.try_into().unwrap();
    assert_eq!(bank.map(|e| e.go(0) & 255), [192, 128, 0]);
    for (i, e) in bank.iter().enumerate() {
        for (j, f) in bank.iter().enumerate() {
            assert_eq!(e.undo(f.go(0)) == 0, i == j)
        }
    }
    println!(
        "0001 -> 0021 -> 0022 -> 0000 -> 0001  raw {:?}  return {:?}  correction {}",
        o,
        m,
        k & 255
    );
    println!("27 distinct triples, 3 after sector checks, each deleted pin admits 6, each inverted pin admits 3");
    (bank, k)
}
#[derive(Clone, Copy, Debug)]
struct Probe {
    a: usize,
    b: Option<usize>,
    h: usize,
    r: u32,
}
impl Probe {
    // The actual observation is one coordinate of the current resident.
    // Remove the known initial bit and one fixed return mask per action.
    fn obs(self, t: &[usize], bank: &[Exc; 3], k: u32, start: u32) -> u32 {
        let a = bank[t[self.a]];
        let mut w = a.go(start);
        let mut shift = start ^ k;
        if let Some(j) = self.b {
            w = bank[t[j]].go(w);
            shift ^= k
        }
        let bit = (w ^ shift) >> self.h & 1;
        if let Some(j) = self.b {
            w = bank[t[j]].undo(w)
        }
        assert_eq!(a.undo(w), start);
        bit
    }
    fn intervals(self, t: &[usize], origin: usize) -> u32 {
        let mut bits = [false; 8];
        for i in [Some(self.a), self.b].into_iter().flatten() {
            for x in &mut bits[origin..origin + t[i]] {
                *x = !*x
            }
        }
        bits[origin + self.h - 6] as u32
    }
}
fn program(l: usize, r: usize, g: usize) -> Vec<Probe> {
    let mut tests = vec![];
    for i in 0..l + r {
        tests.push(Probe {
            a: i,
            b: None,
            h: if i < l { 7 } else { 6 },
            r: (i >= l) as u32,
        })
    }
    let mut n = l + r;
    for i in 0..l {
        for j in 0..r {
            if g >> (i * r + j) & 1 != 0 {
                tests.push(Probe {
                    a: i,
                    b: Some(n),
                    h: 6,
                    r: 1,
                });
                tests.push(Probe {
                    a: l + j,
                    b: Some(n),
                    h: 7,
                    r: 0,
                });
                n += 1
            }
        }
    }
    tests
}
fn trits(mut v: usize, n: usize) -> [usize; 11] {
    let mut t = [0; 11];
    for x in &mut t[..n] {
        *x = v % 3;
        v /= 3
    }
    t
}
// Check every vertex subset directly against adjacency, without auxiliary trits.
fn valid(l: usize, r: usize, g: usize, s: usize) -> bool {
    (0..l * r).all(|e| g >> e & 1 == 0 || s >> (e / r) & s >> (l + e % r) & 1 == 0)
}
fn main() {
    let (bank, k) = install();
    let mut out = BufWriter::new(
        std::fs::File::create(
            std::env::args()
                .nth(1)
                .expect("supply output graph TSV path"),
        )
        .unwrap(),
    );
    writeln!(
        out,
        "left\tright\tadjacency\tedges\tlabels\tternary_tuples\tsets\todd\treadings\tlink_steps"
    )
    .unwrap();
    let (mut graphs, mut words, mut sets, mut checks) = (0, 0, 0, 0);
    for l in 0..=2 {
        for r in 0..=3 {
            for g in 0..1usize << (l * r) {
                let p = program(l, r, g);
                let n = l + r;
                let e = g.count_ones() as usize;
                let d = n + e;
                let mut hist = vec![0usize; 1 << n];
                let tuples = 3usize.pow(d as u32);
                for v in 0..tuples {
                    let t = trits(v, d);
                    let mut ok = true;
                    for q in &p {
                        let b = q.obs(&t, &bank, k, 0);
                        assert_eq!(b, q.intervals(&t, 6));
                        checks += 1;
                        ok &= b == q.r;
                    }
                    if ok {
                        let s = (0..n).fold(0, |s, i| s | ((t[i] - (i >= l) as usize) << i));
                        hist[s] += 1
                    }
                }
                for (s, &z) in hist.iter().enumerate() {
                    assert_eq!(z, valid(l, r, g, s) as usize)
                }
                let count = hist.iter().sum::<usize>();
                writeln!(
                    out,
                    "{l}\t{r}\t{g}\t{e}\t{d}\t{tuples}\t{count}\t{}\t{}\t{}",
                    count % 2,
                    4 * d + n + 2 * e,
                    8 * d + 32 * e
                )
                .unwrap();
                graphs += 1;
                words += tuples;
                sets += count;
            }
        }
    }
    out.flush().unwrap();
    assert_eq!(
        (graphs, words, checks, sets),
        (104, 1022200, 14191449, 1399)
    );
    println!("{graphs} labelled bipartite graphs, {words} retained-label tuples, {checks} equation checks, {sets} independent sets");
    negative(&bank, k)
}
// Every row of the one-edge fixture, no pruning or guessed witnesses.
fn negative(bank: &[Exc; 3], k: u32) {
    let a = program(1, 1, 1);
    let (mut count, mut miss_offset, mut cut, mut flip) = (0, 0, [0; 4], [0; 4]);
    let mut h = [[0; 4]; 5];
    let mut mismatch_origin = 0;
    let mut shifted = 0;
    for i in 0..27 {
        let t = trits(i, 3);
        let v: [bool; 4] = std::array::from_fn(|j| {
            let q = a[j];
            let x = q.obs(&t, bank, k, 0);
            assert_eq!(x, q.obs(&t, bank, k, 0xe3c963));
            for o in 0..=6 {
                assert_eq!(q.intervals(&t, o), x);
                shifted += 1;
                let actual = |z: usize| u32::from(q.h < o + t[z] && q.h >= o);
                mismatch_origin += usize::from(actual(q.a) ^ q.b.map(actual).unwrap_or(0) != x)
            }
            x == q.r
        });
        let all = v.iter().all(|&t| t);
        count += all as usize;
        miss_offset += usize::from(a.iter().all(|&q| q.obs(&t, bank, 0, 0) == q.r));
        let s = usize::from(t[0] >= 1) + 2 * usize::from(t[1] == 2);
        if all {
            h[0][s] += 1
        }
        for j in 0..4 {
            if (0..4).all(|p| j == p || v[p]) {
                cut[j] += 1;
                if !v[j] {
                    flip[j] += 1;
                    h[1 + j][s] += 1
                }
            }
        }
    }
    assert_eq!(h[0], [1, 1, 1, 0]);
    assert_eq!((count, miss_offset), (3, 1));
    assert_eq!(cut, [4, 5, 6, 6]);
    assert_eq!(flip, [1, 2, 3, 3]);
    assert_eq!(h[3], [1, 1, 0, 1]);
    assert_eq!(h[4], [1, 0, 1, 1]);
    assert_eq!((shifted, mismatch_origin), (756, 297));
    let mut split = a.clone();
    split[3].b = Some(3);
    let mut fresh = split.clone();
    fresh[2].a = 4;
    fresh[3].a = 5;
    let replay = |n: usize, p: &[Probe]| {
        (0..3usize.pow(n as u32))
            .filter(|&i| {
                let t = trits(i, n);
                p.iter().all(|&q| q.obs(&t, bank, k, 0) == q.r)
            })
            .count()
    };
    let mut fixed = a.clone();
    for q in &mut fixed {
        q.a = 0;
        q.b = q.b.map(|_| 0)
    }
    assert_eq!(
        (replay(1, &fixed), replay(4, &split), replay(6, &fresh)),
        (0, 9, 80)
    );
    println!("K11 count {count}, omit fixed-path correction {miss_offset}, omit equation {cut:?}, invert equation {flip:?}");
    println!(
        "K11 joint bins [00,10,01,11] intact {:?}, invert x {:?}, invert y {:?}",
        h[0], h[3], h[4]
    );
    println!("K11 one fixed edge label 0, split auxiliary 9, split both endpoints too 80");
    println!("{shifted} origin checks, {mismatch_origin} disagreements if coordinates do not follow the origin");
}
