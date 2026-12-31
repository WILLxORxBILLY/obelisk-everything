//! Test-only independent model. Use concrete current targets and enumerate all
//! 64 coefficient patterns in increasing order. Neither is in the emitter.
use joint09::{
    joint::lower,
    tree::{sizes, H},
    Net,
};
use serde_json::Value;
use std::array::from_fn;
type Request = (u64, u8, bool);
const TOTAL: u64 = 70_964_974_101_017_809;
fn hit(x: u8, a: u8) -> bool {
    (0..3).fold(false, |p, i| {
        p ^ (((x >> (2 * i)) & (a >> (2 * i + 1)) ^ (a >> (2 * i)) & (x >> (2 * i + 1))) & 1 != 0)
    })
}
fn act(x: u8, word: &[u8]) -> Option<u8> {
    word.iter().try_fold(x, |y, &a| hit(y, a).then_some(y ^ a))
}
#[derive(Debug, Default, Copy, Clone, PartialEq)]
struct Read {
    code: u64,
    actor: u8,
    depth: usize,
    rank: usize,
    shift: u8,
    mu: u8,
    basis: [u8; 6],
    side: [u8; 10],
    digit: [u8; 10],
    letter: [u8; 10],
    rest: [u64; 10],
}
impl Read {
    fn member(&self, y: u8) -> bool {
        (0..self.rank).all(|i| hit(y, self.basis[i]) == (self.mu >> i & 1 != 0))
    }
    fn targets(&self) -> u64 {
        (1..64).filter(|&y| self.member(y)).map(|y| 1u64 << y).sum()
    }
    fn effect(&self, w: &[u8]) {
        assert_eq!(self.depth, w.len());
        assert_eq!(&self.letter[..self.depth], w);
        assert_eq!(self.shift, w.iter().fold(0, |z, x| z ^ x));
        for x in 0..64 {
            let y = x ^ self.shift;
            let actual = (x != 0 && y != 0 && self.member(y)).then_some(y);
            assert_eq!(actual, if x == 0 { None } else { act(x, w) });
        }
    }
}

// Use direct bit planes. One evaluation can check 64 independent API calls.
fn run(g: &Net, requests: &[Request]) -> Vec<Option<Read>> {
    requests
        .chunks(64)
        .flat_map(|batch| {
            let input: [u64; 63] = from_fn(|k| {
                batch.iter().enumerate().fold(0, |s, (i, &(z, a, u))| {
                    let pack = z | ((a as u64) << 56) | ((u as u64) << 62);
                    s | ((pack >> k & 1) << i)
                })
            });
            let out = g.eval(&input);
            assert_eq!(out.len(), 808);
            (0..batch.len()).map(move |i| {
                let mut iter = out.iter();
                let mut get =
                    |n| (0..n).fold(0u64, |s, k| s | ((iter.next().unwrap() >> i & 1) << k));
                if get(1) == 0 {
                    return None;
                }
                Some(Read {
                    code: get(56),
                    actor: get(6) as u8,
                    depth: get(4) as usize,
                    rank: get(3) as usize,
                    shift: get(6) as u8,
                    mu: get(6) as u8,
                    basis: from_fn(|_| get(6) as u8),
                    side: from_fn(|_| get(1) as u8),
                    digit: from_fn(|_| get(6) as u8),
                    letter: from_fn(|_| get(6) as u8),
                    rest: from_fn(|_| get(56)),
                })
            })
        })
        .collect()
}

fn combine(e: [u8; 6], c: u8) -> u8 {
    e.iter()
        .enumerate()
        .fold(0, |a, (i, x)| if c >> i & 1 != 0 { a ^ x } else { a })
}
fn reference(word: &[u8]) -> Read {
    let tab = sizes();
    let mut t = Read {
        basis: from_fn(|i| 1 << i),
        depth: word.len(),
        ..Read::default()
    };
    let mut ys: Vec<u8> = (1..64).collect();
    let mut z = 0;
    for (i, &a) in word.iter().enumerate() {
        let mut d = [0, 0];
        let mut offset = 1;
        let r = t.rank;
        let w = tab[9 - i];
        let c = (0..64u8)
            .find(|&c| {
                let b = combine(t.basis, c);
                let grow = usize::from(c >= 1 << r);
                if b == a {
                    t.side[i] = grow as u8;
                    t.digit[i] = d[grow];
                    return true;
                }
                if ys.iter().any(|&y| hit(y, b)) {
                    offset += w[r + grow];
                    d[grow] += 1;
                }
                false
            })
            .unwrap();
        t.rest[i] = z;
        z += offset;
        t.letter[i] = a;
        ys.retain(|&y| hit(y, a));
        assert!(!ys.is_empty());
        for y in &mut ys {
            *y ^= a;
        }
        t.shift ^= a;
        if t.side[i] == 1 {
            let j = (r..6).find(|&k| c >> k & 1 != 0).unwrap();
            t.basis[j] = a;
            t.basis.swap(j, r);
            t.rank += 1;
        }
    }
    for x in &mut t.rest[..word.len()] {
        *x = z - *x;
    }
    t.mu = (0..t.rank)
        .map(|i| u8::from(hit(ys[0], t.basis[i])) << i)
        .sum();
    assert_eq!(t.targets(), ys.iter().map(|&y| 1u64 << y).sum::<u64>());
    t.code = z;
    t
}

fn num(x: &Value) -> u64 {
    x.as_u64().unwrap()
}
fn fields<const K: usize>(x: &Value) -> [u8; K] {
    assert_eq!(x.as_array().unwrap().len(), K);
    from_fn(|i| num(&x[i]).try_into().unwrap())
}
#[test]
fn native_and_cold_inverse() {
    let g = lower();
    let src = include_str!("../native/Joint.obl");
    assert_eq!(
        g.source().split_once("read w").unwrap().1,
        src.split_once("read w").unwrap().1
    );
    let stim: Vec<(String, [u8; 10])> =
        serde_json::from_str(include_str!("../native/stimuli.json")).unwrap();
    let cut: Vec<u64> = serde_json::from_str(include_str!("../evidence/cut.json")).unwrap();
    let bytes = include_bytes!("../evidence/cut.bin");
    assert_eq!(bytes.len(), 7 * stim.len());
    let mut checks = 0;
    let mut controls = 0;
    let mut code = vec![0; stim.len()];
    let mut sealed = vec![];
    for (undo, source) in [
        (false, include_str!("../evidence/push.jsonl")),
        (true, include_str!("../evidence/pop.jsonl")),
    ] {
        assert_eq!(source.lines().count(), 10);
        for (i, line) in source.lines().enumerate() {
            let log: Value = serde_json::from_str(line).unwrap();
            let q: Vec<Request> = log["inputs"]
                .as_array()
                .unwrap()
                .iter()
                .map(|x| {
                    (
                        num(&x["code"]),
                        num(&x["actor"]) as u8,
                        num(&x["undo"]) == 1,
                    )
                })
                .collect();
            let depth = if undo { 10 - i } else { i };
            assert_eq!(q.len(), stim.len() + 4);
            let probes = run(&g, &q);
            for (lane, actual) in probes.into_iter().enumerate() {
                let val = &log["outputs"][lane];
                if lane >= stim.len() {
                    assert!(actual.is_none() && val.is_null());
                    controls += 1;
                    continue;
                }
                let w = stim[lane].1;
                let a = w[if undo { depth - 1 } else { depth }];
                assert_eq!(q[lane], (code[lane], if undo { 0 } else { a }, undo));
                let old = &w[..depth];
                let new = &w[..if undo { depth - 1 } else { depth + 1 }];
                let mut expected = reference(old);
                assert_eq!(expected.code, code[lane]);
                expected.code = reference(new).code;
                expected.actor = a;
                expected.effect(old);
                assert_eq!(actual, Some(expected));
                let native = Read {
                    code: num(&val["code"]),
                    actor: num(&val["actor"]) as u8,
                    depth: num(&val["depth"]) as usize,
                    rank: num(&val["rank"]) as usize,
                    shift: num(&val["shift"]) as u8,
                    mu: num(&val["mu"]) as u8,
                    basis: fields(&val["basis"]),
                    side: fields(&val["side"]),
                    digit: fields(&val["digit"]),
                    letter: fields(&val["letter"]),
                    rest: from_fn(|k| num(&val["rest"][k])),
                };
                assert_eq!(native, expected);
                if depth == 10 {
                    sealed.push(expected);
                }
                code[lane] = native.code;
                checks += 1;
            }
        }
        if !undo {
            assert_eq!(code, cut);
            for (i, &z) in code.iter().enumerate() {
                assert_eq!(z.to_le_bytes()[..7], bytes[7 * i..][..7]);
            }
        }
    }
    assert!(code.iter().all(|z| *z == 0));
    for x in &sealed[..3] {
        assert_eq!((x.targets(), x.shift), (1 << 4, 5));
    }
    assert_eq!(sealed[7].targets(), sealed[8].targets());
    assert_eq!(sealed[7].shift, sealed[8].shift);
    assert_eq!(cut[6], TOTAL - 1);
    assert_eq!(reference(&[1, 4]).code, 69_353_063_684_157);
    assert!(!(1..64).any(|x| act(x, &[1, 4, 5]).is_some()));
    println!("{checks} native calls and every diagnostic, {} literal start tests, {controls} refusals, {} seven-byte cuts",checks*64,stim.len());
}

#[test]
fn against_complete_report07_sweep() {
    let t = sizes();
    let mut n = 0;
    for line in include_str!("../../blueprint-exterior/evidence/scaling.csv")
        .lines()
        .filter(|x| x.starts_with("6,"))
    {
        let fields: Vec<u64> = line.split(',').map(|v| v.parse().unwrap()).collect();
        assert_eq!(fields[1], n as u64);
        assert_eq!(fields[3], t[n][0] - if n == 0 { 0 } else { t[n - 1][0] });
        n += 1;
    }
    assert_eq!(n, H + 1);
    assert_eq!(t[H][0], TOTAL);
    assert!(t[H][0] - t[H - 1][0] > 1 << 55 && t[H][0] < 1 << 56);
    println!("All eleven layers match Report 07. Exact packet count {TOTAL}.");
}
