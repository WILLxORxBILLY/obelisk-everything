//! Every scheduled F18 letter on 64 simultaneous lanes in rank-four
//! coordinates. Expected packets come from direct Rust circuit evaluation.
//! No Boolean update is used to perform or invert a rail instruction.
use literal11::codec::{build, Scheme};
use literal11::Net;
use std::{env, fs, process::Command};

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
struct Rail([u64; 4]);
const ZERO: Rail = Rail([!0, 0, 0, 0]); // prepared profile 1
fn bits(x: u64) -> Rail {
    Rail([!x, x, 0, 0])
}
impl Rail {
    fn read(self) -> u64 {
        let x = self.0[1];
        assert_eq!(self, bits(x));
        x
    }
    fn turn(&mut self, actor: Rail) {
        let [a, b, c, d] = actor.0;
        let [x, y, z, w] = self.0;
        let p = (x & b) ^ (y & a) ^ (z & d) ^ (w & c);
        self.0 = [x ^ (p & a), y ^ (p & b), z ^ (p & c), w ^ (p & d)];
    }
    fn support(self) -> usize {
        let mut mask = !0u64;
        let mut size = 0;
        // Peel off one attained nonzero profile at a time.
        assert_eq!(self.0.iter().fold(0, |v, n| v | n), !0);
        while mask != 0 {
            let k = mask.trailing_zeros();
            let mut same = mask;
            for x in self.0 {
                same &= if x >> k & 1 != 0 { x } else { !x };
            }
            mask ^= same;
            size += 1;
        }
        size
    }
}

#[derive(Clone, Copy)]
struct Instr {
    t: usize,
    a: usize,
    b: usize,
    reverse: bool,
    kind: u8,
    word: &'static [u8],
}
const NONE: usize = 65535;
fn decode(row: &[u8], end: usize, line: bool) -> Result<Instr, &'static str> {
    if row.len() != 9 {
        return Err("framing");
    }
    let dest = i32::from_le_bytes(row[..4].try_into().unwrap());
    let reverse = dest < 0;
    let t = if reverse { !dest } else { dest } as usize;
    let a = u16::from_le_bytes(row[4..6].try_into().unwrap()) as usize;
    let b = u16::from_le_bytes(row[6..8].try_into().unwrap()) as usize;
    let kind = row[8];
    let word: &[u8] = match kind {
        b'N' => b"x35x5x",
        b'X' => b"35x85yx5x85yx3",
        b'A' => b"3x5y585x5y385",
        b'O' => b"xyx5x385x5y385",
        b'C' => b"x358x5x5x853x3",
        b'I' => b"3",
        b'K' => b"x35x5x3",
        _ => return Err("opcode"),
    };
    if t >= end || end >= NONE {
        return Err("range");
    }
    for (j, letter) in [(a, b'x'), (b, b'y')] {
        if word.contains(&letter) != (j != NONE) {
            return Err("arity");
        }
        if j != NONE {
            if j >= end {
                return Err("range");
            }
            if t == j || a == b {
                return Err("alias");
            }
            if line && j.abs_diff(t) != 1 {
                return Err("nonlocal");
            }
        }
    }
    Ok(Instr {
        t,
        a,
        b,
        reverse,
        kind,
        word,
    })
}

#[derive(Default)]
struct Costs {
    fixed: usize,
    live: usize,
    peak: usize,
}

fn run(reg: &mut [Rail], code: &[Instr], backwards: bool) -> Costs {
    let mut cost = Costs::default();
    for k in 0..code.len() {
        let i = code[if backwards { code.len() - 1 - k } else { k }];
        let rev = i.reverse ^ backwards;
        let x = reg.get(i.a).copied().unwrap_or(ZERO);
        let y = reg.get(i.b).copied().unwrap_or(ZERO);
        let mut target = reg[i.t];
        let original = target.read();
        let fresh = !matches!(i.kind, b'C' | b'I');
        if fresh && !rev {
            assert_eq!(target, ZERO);
        }
        // Live slots are sampled on this instruction, disjoint from its only
        // write. Replay the literal word or its letter-by-letter reversal.
        for j in 0..i.word.len() {
            let c = i.word[if rev { i.word.len() - 1 - j } else { j }];
            let actor = match c {
                b'x' => x,
                b'y' => y,
                b'3' => Rail([!0, !0, 0, 0]),
                b'5' => Rail([!0, 0, !0, 0]),
                b'8' => Rail([0, 0, 0, !0]),
                _ => unreachable!(),
            };
            if c >= b'x' {
                cost.live += 1;
            } else {
                cost.fixed += 1;
            }
            target.turn(actor);
            cost.peak = cost.peak.max(target.support());
        }
        // Check each initialized use and reverse image, without replacing
        // the result obtained above. Unknown-target toggles have no such
        // initialization precondition.
        let got = target.read();
        if fresh && rev {
            assert_eq!(target, ZERO);
        }
        let delta = match i.kind {
            b'N' => !x.read(),
            b'X' => x.read() ^ y.read(),
            b'A' => x.read() & y.read(),
            b'O' => x.read() | y.read(),
            b'C' | b'K' => x.read(),
            b'I' => !0,
            _ => unreachable!(),
        };
        assert_eq!(got ^ original, delta);
        reg[i.t] = target;
    }
    assert!(cost.peak <= 3);
    cost
}

fn check_ready(reg: &[Rail], start: usize, n: usize) -> bool {
    reg.iter().enumerate().all(|(i, &r)| {
        if (start..start + n).contains(&i) {
            r == bits(r.0[1])
        } else {
            r == ZERO
        }
    })
}

fn columns(rows: &[[u128; 2]], widths: [usize; 2]) -> Vec<u64> {
    let mut out = vec![0; widths.iter().sum()];
    for lane in 0..64 {
        for j in 0..2 {
            let value = rows[lane % rows.len()][j];
            assert!(value < 1 << widths[j]);
            for k in 0..widths[j] {
                out[j * widths[0] + k] |= (((value >> k) & 1) as u64) << lane;
            }
        }
    }
    out
}
fn valid(g: &Net, x: u128, y: u128, w: usize) -> u128 {
    let result = g.eval(&columns(&[[x, y]], [w, w]));
    assert_eq!(result[0], !0);
    result[1..]
        .iter()
        .rev()
        .fold(0, |v, b| (v << 1) + (b & 1) as u128)
}

// Generate both rival junctions, distinct bracketings, unequal depths,
// and a ten-leaf legal tree with a 9+1 cut. Include malformed inputs too.
fn cases(s: Scheme, name: &str, w: usize) -> Vec<u64> {
    if name == "Load" {
        return columns(
            &[
                [10, 1],
                [10, 4],
                [11, 4],
                [14, 1],
                [0, 0],
                [0, 1],
                [10, 10],
                [10, 0],
                [63, 32],
                [63, 0],
                [54, 12],
                [1, 2],
                [32, 16],
                [16, 32],
                [4, 5],
                [63, 63],
            ],
            [6, 6],
        );
    }
    let lg = build(s, "Load");
    let jg = build(s, "Join");
    let load = |x, y| valid(&lg, x, x ^ y, 6);
    let join = |x, y| valid(&jg, x, y, w);
    let empty = load(10, 10);
    let leaf = load(10, 11);
    let back = load(11, 10);
    let end = load(14, 15);
    let pad = (1u128 << w) - 1;
    let mut pairs = vec![
        [empty, leaf],
        [leaf, empty],
        [leaf, leaf],
        [leaf, back],
        [back, leaf],
        [leaf, end],
        [pad, leaf],
        [leaf, pad],
        [pad, pad],
    ];
    let mut codes = vec![[empty, 0], [leaf, 0], [pad, 0], [0, 0]];
    let mut roots = vec![];
    for y in [11, 14] {
        let path = [10, y, 15, 62, 63, 61, 57, 60, 59, 58, 54];
        let pieces: Vec<_> = path.windows(2).map(|p| load(p[0], p[1])).collect();
        let mut tree = pieces[0];
        for &piece in &pieces[1..] {
            pairs.push([tree, piece]);
            tree = join(tree, piece);
            codes.push([tree, 0]);
        }
        roots.push(tree);
        pairs.push([tree, load(54, 58)]);
        let mut tree = pieces[9];
        for &piece in pieces[..9].iter().rev() {
            pairs.push([piece, tree]);
            tree = join(piece, tree);
            codes.push([tree, 0]);
        }
        roots.push(tree);
    }
    roots.sort_unstable();
    roots.dedup();
    assert_eq!(roots.len(), 4);
    if name == "Join" {
        columns(&pairs, [w, w])
    } else {
        columns(&codes, [w, 0])
    }
}

fn check(name: &str, op: &str, style: &str, end: usize, packed: &[u8]) {
    let scheme = match name {
        "Dense" => Scheme::Dense,
        "Stride" => Scheme::Stride,
        "Wide" => Scheme::Wide,
        _ => panic!(),
    };
    let w = if name == "Wide" { 69 } else { 68 };
    let g = build(scheme, op);
    let input = cases(scheme, op, w);
    let expected = g.eval(&input);
    let (n, m) = (input.len(), expected.len() - 1);
    let (src, dst) = if op == "Split" { (m, 0) } else { (0, n) };
    let ok = expected[0];
    assert!(ok != 0 && ok != !0);
    let mut reg = vec![ZERO; end];
    for (j, &x) in input.iter().enumerate() {
        reg[src + j] = bits(x);
    }
    assert!(check_ready(&reg, src, n));
    let original = reg.clone();
    for j in [dst, n + m, end - 1] {
        reg[j] = bits(!0);
        assert!(!check_ready(&reg, src, n));
        reg[j] = ZERO;
    }
    reg[src] = Rail([!0, !0, 0, 0]);
    assert!(!check_ready(&reg, src, n));
    reg[src] = original[src];
    let line = style == "line";
    let program: Vec<_> = packed
        .chunks_exact(9)
        .map(|r| decode(r, end, line).unwrap())
        .collect();
    if !line {
        assert!(packed
            .chunks_exact(9)
            .any(|r| matches!(decode(r, end, true), Err("nonlocal"))));
    }
    let cost = run(&mut reg, &program, false);
    let mut reference = original.clone();
    for (j, &x) in expected[1..].iter().enumerate() {
        assert_eq!(x & !ok, 0);
        reference[dst + j] = bits(x);
    }
    reference[n + m] = bits(ok);
    if matches!(op, "Join" | "Split") {
        for j in 0..n {
            reference[src + j] = bits(input[j] & !ok);
        }
    }
    for (j, (a, b)) in reg.iter().zip(&reference).enumerate() {
        assert_eq!(a, b, "{name} {op} {style} forward slot {j}");
    }
    let undo = run(&mut reg, &program, true);
    for (j, (a, b)) in reg.iter().zip(&original).enumerate() {
        assert_eq!(a, b, "{name} {op} {style} reverse slot {j}");
    }
    assert_eq!(
        (cost.live, cost.fixed, cost.peak),
        (undo.live, undo.fixed, undo.peak)
    );
    let turns = cost.fixed + cost.live;
    if line {
        assert_eq!(turns, 1354 + 42 * 13140);
    } else {
        let file = if style == "direct" {
            "ledger"
        } else {
            "optimal"
        };
        let text = fs::read_to_string(format!("evidence/{file}.csv")).unwrap();
        let row = text
            .lines()
            .find(|r| r.starts_with(&format!("{name},{op},")))
            .unwrap();
        let col = |i| row.split(',').nth(i).unwrap().parse::<usize>().unwrap();
        assert_eq!(
            (end, turns, cost.fixed, cost.live),
            (col(5), col(7), col(8), col(9))
        );
    }
    eprintln!(
        "{name} {op} {style} slots={end}, turns={turns} each way, peak={}, accepts={}/64",
        cost.peak,
        ok.count_ones()
    );
}

#[test]
fn full_turns() {
    let blob = match env::var_os("LITERAL_PROGRAMS") {
        Some(p) => fs::read(p).unwrap(),
        None => {
            let out = Command::new("python3")
                .args(["-B", "emit_cases.py"])
                .output()
                .unwrap();
            assert!(
                out.status.success(),
                "{}",
                String::from_utf8_lossy(&out.stderr)
            );
            out.stdout
        }
    };
    let mut bytes = blob.as_slice();
    let mut tested = std::collections::HashSet::new();
    while !bytes.is_empty() {
        let n = bytes.iter().position(|&c| c == b'\n').unwrap();
        let head = std::str::from_utf8(&bytes[..n]).unwrap();
        let data: Vec<_> = head.split_whitespace().collect();
        let [name, op, style, end, count] = data[..] else {
            panic!("framing")
        };
        assert!(tested.insert((name, op, style)));
        let (packed, rest) = bytes[n + 1..].split_at(count.parse::<usize>().unwrap() * 9);
        check(name, op, style, end.parse().unwrap(), packed);
        bytes = rest;
    }
    assert_eq!(tested.len(), 19);
}

#[test]
fn reject_bad_instructions() {
    let mut r = [0, 0, 0, 0, 1, 0, 2, 0, b'A'];
    assert!(decode(&r, 3, false).is_ok());
    assert!(matches!(decode(&r, 3, true), Err("nonlocal")));
    assert!(matches!(decode(&r, 2, false), Err("range")));
    assert!(matches!(decode(&r[..8], 3, false), Err("framing")));
    r[6] = 1;
    assert!(matches!(decode(&r, 3, false), Err("alias")));
    r[6] = 0;
    assert!(matches!(decode(&r, 3, false), Err("alias")));
    r[8] = b'C';
    assert!(matches!(decode(&r, 3, false), Err("arity")));
    r[8] = b'?';
    assert!(matches!(decode(&r, 3, false), Err("opcode")));
}
