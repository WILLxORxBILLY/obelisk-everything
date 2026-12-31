//! Independent reader for only the straight-line subset emitted here.
//! Profiles are formal sums of declared names. No chart, basis or mask oracle.
use std::{collections::BTreeMap, fs};
#[derive(Clone, Debug)]
enum V {
    P(usize),
    Sum(u64),
    Bit(u8),
    L(Vec<V>),
    Edge(usize, usize),
}
use V::*;
impl V {
    fn id(&self) -> usize {
        if let P(i) = self {
            *i
        } else {
            panic!("address required")
        }
    }
    fn bit(&self) -> u8 {
        if let Bit(b) = self {
            *b
        } else {
            panic!("bit required")
        }
    }
    fn word(&self) -> u64 {
        match self {
            P(i) => 1 << i,
            Sum(x) => *x,
            L(x) => x[0].word(),
            _ => panic!("bad profile"),
        }
    }
    fn vec(&self) -> &[V] {
        if let L(v) = self {
            v
        } else {
            panic!("list required")
        }
    }
    fn lift(&self, b: &V, m: u8) -> V {
        match (self, b) {
            (L(x), L(y)) => {
                assert_eq!(x.len(), y.len());
                L(x.iter().zip(y).map(|(u, v)| u.lift(v, m)).collect())
            }
            (Bit(x), Bit(y)) => Bit(if m == 0 { x ^ y } else { x & y }),
            _ => {
                assert_eq!(m, 0);
                Sum(self.word() ^ b.word())
            }
        }
    }
}
#[derive(Default)]
struct Env {
    rows: Vec<u64>,
    names: BTreeMap<String, V>,
    ops: usize,
    jud: usize,
}
fn parts(s: &str) -> Vec<&str> {
    let mut z = 0;
    let mut start = 0;
    let mut a = vec![];
    for (i, c) in s.char_indices() {
        match c {
            '[' | '(' => z += 1,
            ']' | ')' => z -= 1,
            ',' if z == 0 => {
                a.push(&s[start..i]);
                start = i + 1
            }
            _ => (),
        }
    }
    assert_eq!(z, 0);
    a.push(&s[start..]);
    a
}
fn covers(r: &V, t: &V) -> bool {
    let mut m = [None; 2];
    assert_eq!(r.vec().len(), t.vec().len());
    for (a, b) in r.vec().iter().zip(t.vec()) {
        let d = &mut m[a.bit() as usize];
        if d.is_some() && *d != Some(b.bit()) {
            return false;
        }
        *d = Some(b.bit())
    }
    true
}
impl Env {
    fn b(&self, mut a: u64, q: u64) -> u8 {
        let mut z = 0;
        while a > 0 {
            z ^= self.rows[a.trailing_zeros() as usize];
            a &= a - 1
        }
        ((z & q).count_ones() & 1) as u8
    }
    fn eval(&self, s: &str) -> V {
        if s.starts_with('[') {
            return L(parts(&s[1..s.len() - 1])
                .into_iter()
                .map(|t| self.eval(t))
                .collect());
        }
        if let Some((name, rest)) = s.split_once('(') {
            let a: Vec<_> = parts(&rest[..rest.len() - 1])
                .into_iter()
                .map(|x| self.eval(x))
                .collect();
            let v = &a[0];
            let w = &a[1];
            return match name {
                "compare" => {
                    if let L(items) = w {
                        if matches!(items[0], Edge(..)) {
                            L(items
                                .iter()
                                .map(|e| {
                                    if let Edge(i, j) = e {
                                        Bit((v.id() == *i || v.id() == *j) as u8)
                                    } else {
                                        panic!()
                                    }
                                })
                                .collect())
                        } else {
                            Bit(self.b(v.word(), w.word()))
                        }
                    } else {
                        Bit(self.b(v.word(), w.word()))
                    }
                }
                "read" => v.vec()[w.bit() as usize].clone(),
                "line" => Edge(v.id(), w.id()),
                "other" => v.lift(w, 0),
                "change" => v.lift(w, 1),
                "branch" => a[2 - v.bit() as usize].clone(),
                "covers" => Bit(covers(v, w) as u8),
                "turn" | "braid" => {
                    let (x, y) = (v.word(), w.word());
                    let out = Sum(y ^ x * u64::from(self.b(x, y)));
                    if name == "turn" {
                        out
                    } else {
                        L(vec![out, Sum(x)])
                    }
                }
                "force" => {
                    let mut size = 0;
                    let mut ok = true;
                    assert_eq!(v.vec().len(), a[2].vec().len());
                    for (key, b) in v.vec().iter().zip(a[2].vec()) {
                        if key.bit() == w.bit() {
                            size += 1;
                            ok &= b.bit() == a[3].bit()
                        }
                    }
                    assert!(size > 0);
                    Bit(ok as u8)
                }
                _ => panic!("unknown operation {name}"),
            };
        }
        match s {
            "1" => Bit(1),
            "0" => Bit(0),
            _ => self.names[s].clone(),
        }
    }
    fn run(src: &str) -> Self {
        let mut e = Self::default();
        let mut lines = src.lines();
        assert_eq!(lines.next(), Some("model Aperture {"));
        let ns = lines
            .next()
            .unwrap()
            .strip_prefix(" port [")
            .unwrap()
            .trim_end_matches(']')
            .split(',');
        for (i, k) in ns.enumerate() {
            e.names.insert(k.into(), P(i));
        }
        let mat = e.eval(lines.next().unwrap().strip_prefix(" compare = ").unwrap());
        let n = e.names.len();
        assert_eq!(n, mat.vec().len());
        assert!(n <= 64);
        for row in mat.vec() {
            assert_eq!(n, row.vec().len());
            e.rows.push(
                row.vec()
                    .iter()
                    .rev()
                    .fold(0, |v, b| v * 2 + u64::from(b.bit())),
            );
        }
        for i in 0..n {
            assert_eq!(e.b(1 << i, 1 << i), 0);
            for j in 0..n {
                assert_eq!(e.b(1 << i, 1 << j), e.b(1 << j, 1 << i))
            }
        }
        assert_eq!(lines.next(), Some("}"));
        for row in lines {
            if let Some((left, right)) = row.split_once(" = ") {
                let k = left.split_whitespace().last().unwrap();
                let v = e.eval(right);
                assert!(e.names.insert(k.into(), v).is_none());
                e.ops += 1;
            } else {
                let (what, expr) = row.split_once(' ').unwrap();
                assert!(matches!(what, "prove" | "refute"));
                assert_eq!(e.eval(expr).bit(), (what == "prove") as u8);
                e.jud += 1
            }
        }
        e
    }
}
fn get(file: &str) -> String {
    fs::read_to_string(format!("native/{file}.obl")).unwrap()
}
fn main() {
    let mut paths: Vec<_> = fs::read_dir("native")
        .unwrap()
        .map(|x| x.unwrap().path())
        .filter(|p| p.extension().unwrap() == "obl")
        .collect();
    paths.sort();
    let mut total = 0;
    let mut scored = 0;
    for p in &paths {
        let e = Env::run(&fs::read_to_string(p).unwrap());
        assert_eq!(e.jud, 1);
        scored += e.names["observed"].vec().len();
        total += e.ops;
    }
    let row = |s: &str| {
        Env::run(&get(s)).names["packet"]
            .vec()
            .iter()
            .map(V::bit)
            .collect::<Vec<_>>()
    };
    assert_eq!(row("Last2Eok"), row("Last2EplaneSwap"));
    for rank in [6, 8] {
        for u in [false, true] {
            let stem = format!("{}{rank}", if u { "U" } else { "E" });
            let f = |s: &str| row(&format!("{stem}{s}"));
            assert_eq!(f("Ok"), vec![1, 1, 1, u as u8]);
            for mode in ["General", "Move", "Both"] {
                assert_eq!(f(mode), f("Ok"))
            }
            for mode in ["Skip", "Clone", "Late", "Cross", "Alias", "Off", "Hole"] {
                assert_eq!(f(mode)[0], 0)
            }
            let s = get(&format!("{stem}Stop"));
            let prefix = s.split("admitted = ").next().unwrap().len();
            let through = prefix + s[prefix..].find('\n').unwrap() + 1;
            assert!(get(&format!("{stem}Ok")).starts_with(&s[..through]));
            let held = Env::run(&s[..through]);
            assert_eq!(held.names["admitted"].bit(), 1);
            assert!(!held.names.contains_key("packet"));
            println!(
                "{stem} holds after {through} source bytes, {} assignments",
                held.ops
            );
        }
    }
    for stem in ["E", "U"] {
        let word = row(&format!("{stem}Survey"));
        assert_eq!(word[..5], [1, 1, 1, 0, 0]);
        assert_eq!(row(&format!("{stem}Short")), vec![1, 0, 0]);
        let d = word[5..].iter().rev().fold(0u32, |a, &b| a * 2 + b as u32);
        assert_eq!(d, if stem == "E" { 0 } else { 75 });
        println!("Live {stem} tensor {d}, both scalar defects zero");
    }
    println!("Independent native subset: {} programs, {total} assignments including audit, {scored} scored bits",paths.len());
}
