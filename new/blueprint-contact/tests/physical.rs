//! Every scheduled F18 letter on 64 simultaneous lanes in rank-four
//! coordinates. Expected packets come from direct Rust circuit evaluation.
//! No Boolean update is used to perform or invert a rail instruction.
use contact12::{context, typed};
use std::collections::HashMap;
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

type Tape = (usize, Vec<Instr>);
fn tapes() -> HashMap<String, Tape> {
    let blob = match env::var_os("TYPED_PROGRAMS") {
        Some(p) => fs::read(p).unwrap(),
        None => {
            let out = Command::new("python3")
                .args(["-B", "emit.py"])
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
    let mut result = HashMap::new();
    while !bytes.is_empty() {
        let n = bytes.iter().position(|&c| c == b'\n').unwrap();
        let line = std::str::from_utf8(&bytes[..n]).unwrap();
        let fields: Vec<_> = line.split_whitespace().collect();
        let [op, m, k] = fields[..] else {
            panic!("framing")
        };
        let slots = m.parse().unwrap();
        let (commands, rest) = bytes[n + 1..].split_at(9 * k.parse::<usize>().unwrap());
        let tape = commands
            .chunks_exact(9)
            .map(|x| decode(x, slots, false).unwrap())
            .collect::<Vec<_>>();
        assert!(commands
            .chunks_exact(9)
            .any(|x| matches!(decode(x, slots, true), Err("nonlocal"))));
        assert!(result.insert(op.to_owned(), (slots, tape)).is_none());
        bytes = rest;
    }
    assert_eq!(result.len(), 8);
    result
}

fn planes(n: usize, f: impl Fn(u64) -> u64) -> Vec<u64> {
    let mut cols = vec![0u64; n];
    for j in 0..64 {
        let v = f(j);
        assert!(v >> n == 0);
        for (i, p) in cols.iter_mut().enumerate() {
            *p |= (v >> i & 1) << j;
        }
    }
    cols
}
fn put(reg: &mut [Rail], start: usize, p: &[u64]) {
    for (r, &v) in reg[start..start + p.len()].iter_mut().zip(p) {
        *r = bits(v);
    }
}
fn ready(op: &str, r: &[Rail]) -> bool {
    r.iter().enumerate().all(|(i, &v)| {
        let source = match op {
            "Zip" => i < 96 || (192..288).contains(&i),
            "Unzip" => i >= 384,
            "Join" => i < 111,
            "Split" => i < 21 || (111..156).contains(&i),
            "Load" => i < 27,
            "Open" => i < 66,
            "Pack" => i < 21,
            "Expand" => i < 19,
            _ => unreachable!(),
        };
        if source {
            v == bits(v.0[1])
        } else {
            v == ZERO
        }
    })
}
fn masked(out: &mut [Rail], ok: u64) {
    for p in out {
        *p = bits(p.read() & !ok);
    }
}

// Supply one valid but distinct calibration on each lane. The integer
// ranges are independently checked exhaustively in tests/context.rs.
const LIMIT: u64 = 499_968;
const K: u64 = 26_050_010_246_996;
fn address(j: u64) -> u64 {
    (j * 20339) % LIMIT
}
fn calibration() -> Vec<u64> {
    let readings = context::build("Expand").eval(&planes(19, address));
    assert_eq!(readings[0], u64::MAX);
    readings[1..].to_vec()
}
fn parent(j: u64) -> u64 {
    let c = [0u64, 20, 4800, 2304000, 1382400000, 928972800000];
    let n = 1 + (j as usize % 5);
    let d = j.wrapping_mul(0x9e3779b97f4a7c15) % c[n];
    36 + ((11 * j) % 28) * 930357508820 + c[..n].iter().sum::<u64>() + d
}
fn marked(ctx: &[u64], op: &str, end: usize) -> (Vec<Rail>, Vec<Rail>, u64) {
    let mut input = ctx.to_vec();
    match op {
        "Load" => input.extend(planes(6, |j| j)),
        "Join" => {
            let p = [ctx, &planes(45, parent)].concat();
            let kids = typed::build("Split").eval(&p);
            assert_eq!(kids[0], u64::MAX);
            input.extend(&kids[1..]);
            for (i, p) in input[21..].iter_mut().enumerate() {
                // Empty left, malformed right and duplicate banks on disjoint lanes.
                if i < 45 {
                    *p &= !0x2222222222222222u64;
                } else {
                    *p |= 0x4444444444444444u64;
                    *p = (*p & !0x8888888888888888u64) | (kids[i - 45 + 1] & 0x8888888888888888u64);
                }
            }
        }
        "Split" | "Open" => input.extend(planes(45, |j| match j % 8 {
            1 => 0,
            2 => 1,
            3 => 35,
            4 => K,
            5 => (1 << 45) - 1,
            _ => parent(j),
        })),
        "Pack" => {
            for p in &mut input[..15] {
                *p &= 0xaaaaaaaaaaaaaaaau64;
            }
        }
        "Expand" => input = planes(19, |j| if j % 3 == 1 { LIMIT + j } else { address(j) }),
        _ => unreachable!(),
    }
    let g = if matches!(op, "Pack" | "Expand") {
        context::build(op)
    } else {
        typed::build(op)
    };
    let y = g.eval(&input);
    let ok = y[0];
    assert!(ok != 0 && ok != u64::MAX);
    let mut start = vec![ZERO; end];
    let dst = if op == "Split" {
        put(&mut start, 0, ctx);
        put(&mut start, 111, &input[21..]);
        21
    } else {
        put(&mut start, 0, &input);
        input.len()
    };
    let mut expected = start.clone();
    put(&mut expected, dst, &y[1..]);
    expected[input.len() + y.len() - 1] = bits(ok);
    match op {
        "Join" => masked(&mut expected[21..111], ok),
        "Split" => masked(&mut expected[111..156], ok),
        _ => (),
    }
    (start, expected, ok)
}

// Independent support fixture. Each lane starts from a valid dense
// parent and its own calibrated geometry. Collect the actual leaves by
// path bits in order from root to leaf. Interleaving never reads ctx.
fn interleaved(ctx: &[u64]) -> (Vec<Rail>, Vec<Rail>, u64) {
    let open = typed::build("Open");
    let split = typed::build("Split");
    let mut p = vec![ZERO; 576];
    let mut ab = p.clone();
    let mut rows = vec![(0, planes(45, parent))];
    for d in 0..=5 {
        let mut next = vec![];
        for (path, x) in rows {
            let inp = [ctx, &x].concat();
            let head = open.eval(&inp);
            let kids = split.eval(&inp);
            let leaf = head[0] & !kids[0];
            assert_eq!(head[7..].iter().fold(0, |a, b| a | *b), kids[0]);
            for (k, &v) in head[1..7].iter().enumerate() {
                let value = v & leaf;
                let a = 384 + 6 * path + k;
                let b = 192 * (path & 1) + 6 * (path / 2) + k;
                assert_eq!(p[a].read() & value, 0);
                p[a] = bits(p[a].read() | value);
                ab[b] = bits(ab[b].read() | value);
            }
            if kids[0] != 0 {
                assert!(d < 5);
                next.push((path, kids[1..46].to_vec()));
                next.push((path + (1 << d), kids[46..].to_vec()));
            }
        }
        rows = next;
    }
    assert!(rows.is_empty());
    (ab, p, u64::MAX)
}
#[test]
fn full_turns() {
    let schedules = tapes();
    let ctx = calibration();
    let (ab, p, _) = interleaved(&ctx);
    for op in [
        "Pack", "Expand", "Load", "Join", "Split", "Open", "Zip", "Unzip",
    ] {
        let (end, commands) = &schedules[op];
        let zip = matches!(op, "Zip" | "Unzip");
        let (mut reg, expected, ok) = match op {
            "Zip" => (ab.clone(), p.clone(), u64::MAX),
            "Unzip" => (p.clone(), ab.clone(), u64::MAX),
            _ => marked(&ctx, op, *end),
        };
        assert_eq!(reg.len(), *end);
        assert!(ready(op, &reg));
        let before = reg.clone();
        let blank = match op {
            "Split" => 21,
            "Zip" => 384,
            "Unzip" => 0,
            _ => *end - 1,
        };
        reg[blank] = bits(1);
        assert!(!ready(op, &reg));
        reg[blank] = ZERO;
        reg[0] = Rail([!0, !0, 0, 0]);
        assert!(!ready(op, &reg));
        reg[0] = before[0];
        if op == "Zip" {
            reg[96] = bits(1);
            assert!(!ready(op, &reg));
            reg[96] = ZERO;
        }
        let cost = run(&mut reg, commands, false);
        assert_eq!(reg, expected);
        assert_eq!(cost.peak, if zip { 2 } else { 3 });
        let mut transferred = reg.clone();
        let reverse = run(&mut reg, commands, true);
        assert_eq!(reg, before);
        assert_eq!(
            (cost.fixed, cost.live, cost.peak),
            (reverse.fixed, reverse.live, reverse.peak)
        );
        let opposite = match op {
            "Join" => "Split",
            "Split" => "Join",
            "Zip" => "Unzip",
            "Unzip" => "Zip",
            _ => "",
        };
        if !opposite.is_empty() {
            // Keep the original status as a toggle destination. On success
            // the opposite instruction consumes that one. Refusals hold.
            let cost2 = run(&mut transferred, &schedules[opposite].1, false);
            assert_eq!(cost2.peak, cost.peak);
            assert_eq!(transferred, before);
        }
        let ledger = if matches!(op, "Join" | "Split")
            && env::var("CONTACT_COMPACT").as_deref() == Ok("1")
        {
            "compact"
        } else if matches!(op, "Pack" | "Expand") {
            "context"
        } else {
            "ledger"
        };
        let data = fs::read_to_string(format!("evidence/{ledger}.csv")).unwrap();
        let row = data
            .lines()
            .find(|r| r.starts_with(&format!("{op},")))
            .unwrap();
        let col = |k| row.split(',').nth(k).unwrap().parse::<usize>().unwrap();
        assert_eq!(
            (*end, cost.fixed + cost.live, cost.fixed, cost.live),
            (col(4), col(6), col(7), col(8))
        );
        eprintln!(
            "{op}: {end} slots, {} turns each way, peak {}, accepts {}/64",
            cost.fixed + cost.live,
            cost.peak,
            ok.count_ones()
        );
    }
}
