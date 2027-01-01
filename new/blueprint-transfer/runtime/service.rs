//! Blueprint 24. Private inhabited addresses, one consumed transaction, no reverse-label input.
//! Grade and word algebra adapted from Blueprint 23 (8683c63, new/blueprint-eight/audit/service.rs).
//! This is an operational host for the declared transfer model. No physical provenance is inferred.
#![forbid(unsafe_code)]
#[cfg(live)]
mod native;
use std::collections::{BTreeMap, BTreeSet};
const X: usize = 7;
const W: usize = 9;
const H: [u8; 5] = [36, 96, 67, 99, 100];
const ROWS: [u8; 8] = [22, 41, 73, 134, 97, 146, 148, 104];
const PAIRS: [(u8, u8); 4] = [(6, 33), (9, 18), (105, 106), (151, 255)];
fn dot(a: u8, b: u8) -> u8 {
    ((a & b).count_ones() % 2) as u8
}
fn b(x: u8, y: u8) -> u8 {
    ROWS.iter()
        .enumerate()
        .fold(0, |r, (k, a)| r ^ (((x >> k) & 1) * dot(*a, y)))
}
fn roots(tag: char) -> [u8; 8] {
    match tag {
        'E' => [1, 2, 4, 8, 16, 32, 64, 128],
        'U' => [14, 13, 11, 7, 16, 32, 64, 128],
        _ => panic!("bank"),
    }
}
fn installation(tag: char) -> [(usize, usize); 5] {
    match tag {
        'E' => [(8, 5), (0, 1), (5, 1), (1, 2), (2, 6)],
        'U' => [(8, 5), (5, 3), (3, 6), (0, 1), (5, 1)],
        _ => panic!("bank"),
    }
}
fn rank(rows: impl Iterator<Item = u16>) -> usize {
    let mut basis = [0; 16];
    for mut x in rows {
        while x != 0 {
            let k = x.trailing_zeros() as usize;
            if basis[k] == 0 {
                basis[k] = x;
                break;
            }
            x ^= basis[k];
        }
    }
    basis.iter().filter(|x| **x != 0).count()
}
#[derive(Clone, Copy, Eq, PartialEq, Debug)]
struct Word {
    x: u8,
    z: u8,
    s: u8,
}
impl Word {
    fn at(v: u8) -> Self {
        let mut w = Self { x: 0, z: 0, s: 0 };
        for (k, (p, r)) in PAIRS.into_iter().enumerate() {
            w.x |= b(v, r) << k;
            w.z |= b(v, p) << k;
        }
        w
    }
    fn mul(self, v: Self) -> Self {
        Self {
            x: self.x ^ v.x,
            z: self.z ^ v.z,
            s: self.s ^ v.s ^ dot(self.z, v.x),
        }
    }
    fn neg(self, f: u8) -> Self {
        Self {
            s: self.s ^ f,
            ..self
        }
    }
    fn inv(self) -> Self {
        self.neg(dot(self.z, self.x))
    }
    fn scalar(self) -> u8 {
        assert_eq!((self.x, self.z), (0, 0));
        self.s
    }
}
#[derive(Clone, Copy, Debug, Eq, PartialEq)]
struct Role {
    g: u8,
    w: Word,
}
#[derive(Debug, Eq, PartialEq)]
struct Bank {
    tag: char,
    slots: Vec<Role>,
    graph: Vec<u16>,
}
impl Bank {
    fn new(tag: char, orientation: u8) -> Self {
        let mut a = Bank {
            tag,
            slots: vec![],
            graph: vec![],
        };
        for (i, g) in roots(tag).into_iter().enumerate() {
            a.insert(Role {
                g,
                w: Word::at(g).neg((orientation >> i) & 1),
            });
        }
        a.invariant();
        a
    }
    fn insert(&mut self, r: Role) {
        let j = self.slots.len();
        let mut row = 0;
        for (i, x) in self.slots.iter().enumerate() {
            let bit = u16::from(b(x.g, r.g));
            row |= bit << i;
            self.graph[i] |= bit << j;
        }
        self.slots.push(r);
        self.graph.push(row);
    }
    fn bit(&self, i: usize, j: usize) -> u8 {
        ((self.graph[i] >> j) & 1) as u8
    }
    fn invariant(&self) {
        let n = self.slots.len();
        assert_eq!(self.graph.len(), n);
        assert_eq!(rank(self.graph.iter().copied()), 8);
        assert_eq!(rank(self.slots.iter().map(|r| r.g.into())), 8);
        for (i, x) in self.slots.iter().enumerate() {
            // Coordinates and rank are checked independently, never used as a phase oracle.
            assert_eq!(x.w, Word::at(x.g).neg(x.w.s));
            assert_eq!(self.graph[i] >> n, 0);
            for (j, y) in self.slots.iter().enumerate() {
                assert_eq!(self.bit(i, j), b(x.g, y.g));
            }
        }
    }
    fn open(&mut self, x: usize, a: usize) {
        let j = self.slots.len();
        assert!(matches!((x, a, j), (0, 1, 8) | (7, 6, 9)));
        assert_eq!(self.bit(x, a), 1);
        let l = self.slots[x];
        let r = self.slots[a];
        self.insert(Role {
            g: l.g ^ r.g,
            w: l.w.mul(r.w),
        });
        self.invariant();
    }
    fn can_close(&self, x: usize, a: usize) -> bool {
        let j = self.slots.len() - 1;
        matches!((x, a, j), (0, 1, 8) | (7, 6, 9))
            && self.bit(x, a) == 1
            && self.slots[j].g == self.slots[x].g ^ self.slots[a].g
            && self.slots[j].w == self.slots[x].w.mul(self.slots[a].w)
    }
    fn close(&mut self, x: usize, a: usize) {
        assert!(self.can_close(x, a));
        self.slots.pop();
        self.graph.pop();
        for row in &mut self.graph {
            *row &= (1 << self.slots.len()) - 1;
        }
        self.invariant();
    }
    fn update(&mut self, i: usize, j: usize, undo: bool, flip: u8) {
        assert_ne!(i, j);
        let a = self.slots[i];
        let t = &mut self.slots[j];
        let factor = if undo { a.w.inv() } else { a.w };
        t.g ^= a.g;
        t.w = t.w.mul(factor.neg(flip));
        // Evolving Graph conjugation. Actor and target incidences are read before the update.
        self.graph[j] ^= self.graph[i];
        for row in &mut self.graph {
            *row ^= ((*row >> i) & 1) << j;
        }
        self.invariant();
    }
    fn hit(&mut self, i: usize, j: usize, undo: bool, flip: u8) {
        assert_eq!(self.bit(i, j), 1);
        self.update(i, j, undo, flip)
    }
    fn silent64(&mut self, undo: bool) {
        // Narrow authorization. The only allowed silent recipient is the returning junction.
        let expected = if undo { 67 } else { 3 };
        assert_eq!(self.slots.len(), 9);
        assert_eq!(
            (self.slots[6].g, self.slots[8].g, self.bit(6, 8)),
            (64, expected, 0)
        );
        assert_eq!(rank(self.slots[..8].iter().map(|r| r.g.into())), 8);
        assert_eq!(
            self.slots[8].g,
            self.slots[0].g ^ self.slots[1].g ^ (if undo { 64 } else { 0 })
        );
        self.update(6, 8, undo, 0);
        assert_eq!(self.slots[8].g, expected ^ 64);
    }
    fn load(&mut self, tag: char) {
        self.open(0, 1);
        self.silent64(false);
        for (i, j) in installation(tag) {
            self.hit(i, j, false, 0);
        }
        self.open(7, 6);
        assert_eq!(self.slots[9].g, 164);
        assert_eq!(self.slots[7].g, 128);
        assert_eq!(self.slots[4].g, 16);
        assert_eq!(self.slots[6].g, 36);
    }
    fn unload(&mut self, tag: char) {
        self.close(7, 6);
        for (i, j) in installation(tag).into_iter().rev() {
            self.hit(i, j, true, 0);
        }
        self.silent64(true);
        self.close(0, 1);
    }
    fn terminal(&self) -> u8 {
        self.slots[9]
            .w
            .inv()
            .mul(self.slots[7].w)
            .mul(self.slots[6].w)
            .scalar()
    }
    fn coords(&self) -> [usize; 5] {
        let wired = [6, 1, 8, 5, if self.tag == 'E' { 2 } else { 3 }];
        assert_eq!(wired.map(|i| self.slots[i].g), H);
        wired
    }
}
impl Bank {
    fn snapshot(&self) -> Vec<[u8; 2]> {
        self.slots.iter().map(|r| [r.g, r.w.s]).collect()
    }
    fn twist(&mut self, j: usize, d: u8) {
        self.slots[j].w = self.slots[j].w.neg(d)
    }
}
#[derive(Clone, Copy, Debug)]
struct Node {
    g: u8,
    code: u8,
    q: u8,
    local: u8,
    j: u8,
    n: u8,
    parent: i16,
    l: i8,
    h: u8,
    p: u8,
}
// Immutable program memory. State addresses are resolved from only (actual X grade,code).
struct Program {
    deferred: bool,
    terminals: Vec<u8>,
    node: Vec<Node>,
    index: BTreeMap<(u8, u8), usize>,
    succ: BTreeMap<(usize, u8), usize>,
}
impl Program {
    fn new() -> Self {
        let mut node = vec![];
        let mut index = BTreeMap::new();
        let mut succ = BTreeMap::new();
        for line in include_str!("../controller.tsv").lines().skip(1) {
            let f: Vec<i16> = line
                .split_whitespace()
                .map(|s| s.parse().unwrap())
                .collect();
            assert_eq!(f.len(), 11);
            let id = node.len();
            assert_eq!(f[0], id as i16);
            let v = Node {
                g: f[1] as u8,
                code: f[2] as u8,
                q: f[3] as u8,
                local: f[4] as u8,
                j: f[5] as u8,
                n: f[6] as u8,
                parent: f[7],
                l: f[8] as i8,
                h: f[9] as u8,
                p: f[10] as u8,
            };
            assert!(index.insert((v.g, v.code), id).is_none());
            if id > 0 {
                assert!(succ.insert((v.parent as usize, v.l as u8), id).is_none());
            }
            node.push(v);
        }
        let mut out = Self {
            node,
            index,
            succ,
            deferred: false,
            terminals: vec![],
        };
        out.terminals = (0..out.node.len())
            .filter(|i| out.done(*i))
            .map(|i| out.node[i].code)
            .collect();
        assert_eq!(out.terminals.len(), 44);
        out.verify();
        out
    }
    fn verify(&self) {
        let mut cells = BTreeSet::new();
        let mut widths = BTreeMap::new();
        let mut local = BTreeSet::new();
        let mut edges = BTreeSet::new();
        let mut intervals = BTreeMap::new();
        let mut sizes = BTreeMap::new();
        for (i, n) in self.node.iter().enumerate() {
            assert!(n.j < n.n && n.n <= 28 && n.code < 59 && n.local < 15);
            assert!(cells.insert((n.q, n.j)));
            assert_eq!(sizes.entry(n.q).or_insert(n.n), &n.n);
            *widths.entry(n.g).or_insert(0) += 1;
            local.insert((n.g, n.local, n.q));
            if i == 0 {
                assert_eq!((n.parent, n.l, n.g, n.j), (-1, -1, 128, 0));
                continue;
            }
            let prev = self.node[n.parent as usize];
            let h = b(prev.g, H[n.l as usize]);
            assert_eq!(prev.g ^ (h * H[n.l as usize]), n.g);
            assert_eq!(n.h, h);
            assert_eq!(h, u8::from(n.l != 4));
            edges.insert((prev.q, n.l, n.q));
            let offset = n.j.checked_sub(prev.j).unwrap();
            let range = (prev.q, offset, prev.n);
            assert_eq!(intervals.entry((n.q, n.l)).or_insert(range), &range);
        }
        assert_eq!(
            (
                cells.len(),
                local.len(),
                edges.len(),
                intervals.len(),
                self.succ.len()
            ),
            (231, 85, 116, 116, 230)
        );
        assert_eq!(sizes.len(), 85);
        assert_eq!(widths.values().max(), Some(&59));
        assert_eq!(sizes.values().max(), Some(&28));
        assert_eq!(edges.iter().filter(|e| e.1 == 4).count(), 18);
        for (q, n) in sizes {
            for j in 0..n {
                assert!(cells.contains(&(q, j)))
            }
        }
    }
    fn id(&self, g: u8, c: u8) -> usize {
        self.index[&(g, c)]
    }
    fn done(&self, i: usize) -> bool {
        !(0..5).any(|l| self.succ.contains_key(&(i, l)))
    }
}
type Edge = [u8; 13];
type Checked<T> = Result<T, &'static str>;
type Hook = fn(char, &[[u8; 2]], u8, Option<u8>) -> Edge;
struct Gate<'p> {
    bank: Bank,
    program: &'p Program,
    code: u8,
    check: Option<Hook>,
}
struct Request<'a, 'p> {
    gate: &'a mut Gate<'p>,
    label: Option<u8>,
}
// A hostile alternative can offer a copy. It cannot make that copy be the owned slot.
enum Leg<'a> {
    Resident(usize),
    Another(&'a Role),
}
impl<'p> Gate<'p> {
    fn open(program: &'p Program, tag: char, orientation: u8, check: Option<Hook>) -> Self {
        let mut bank = Bank::new(tag, orientation);
        bank.load(tag);
        let sample = if program.deferred {
            0
        } else {
            bank.slots[X].w.s
        };
        Self {
            bank,
            program,
            code: program.node[0].code + 59 * sample,
            check,
        }
    }
    fn base(&self) -> u8 {
        if self.code < 59 {
            return self.code;
        }
        if !self.program.deferred {
            return self.code - 59;
        }
        assert_eq!(self.bank.slots[X].g, 128);
        self.program.terminals[usize::from(self.code - 59)]
    }
    fn id(&self) -> usize {
        self.program.id(self.bank.slots[X].g, self.base())
    }
    fn offer(&mut self, l: u8) -> Request<'_, 'p> {
        Request {
            gate: self,
            label: Some(l),
        }
    }
    fn pop(&mut self) -> Checked<Edge> {
        Request {
            gate: self,
            label: None,
        }
        .commit()
    }
    fn diagnose_and_repair(&mut self) -> Checked<[u8; 3]> {
        let id = self.id();
        if !self.program.done(id) {
            return Err("not terminal");
        }
        let p = self.program.node[id].p;
        let rel = self.bank.terminal();
        let time = u8::from(self.code >= 59) ^ self.bank.slots[X].w.s;
        // No injected fault symbol enters this function.
        self.bank.twist(X, p ^ time);
        self.bank.twist(W, rel ^ time);
        Ok([p, rel, time])
    }
    fn release(mut self) -> Bank {
        assert_eq!(self.id(), 0);
        if !self.program.deferred {
            assert_eq!(self.bank.slots[X].w.s, u8::from(self.code >= 59));
        }
        self.bank.unload(self.bank.tag);
        self.bank
    }
}
impl Request<'_, '_> {
    fn resolve(&self) -> Checked<(u8, Node)> {
        let g = &self.gate;
        let id = g.id();
        let p = g.program;
        if let Some(l) = self.label {
            let dest = *p.succ.get(&(id, l)).ok_or("inadmissible")?;
            Ok((l, p.node[dest]))
        } else {
            if id == 0 {
                return Err("root");
            }
            let n = p.node[id];
            // (grade,code) locates the precise incoming interval without any side label.
            Ok((n.l as u8, p.node[n.parent as usize]))
        }
    }
    fn commit(self) -> Checked<Edge> {
        let (l, _) = self.resolve()?;
        let i = self.gate.bank.coords()[l as usize];
        self.present(&[Leg::Resident(i), Leg::Resident(X), Leg::Resident(W)])
    }
    fn present(self, legs: &[Leg<'_>]) -> Checked<Edge> {
        let (l, dest) = self.resolve()?;
        let g = self.gate;
        let oldcode = g.base();
        let live = &mut g.bank;
        let i = live.coords()[l as usize];
        if legs.len() != 3 {
            return Err("nonjoint");
        }
        for (leg, j) in legs.iter().zip([i, X, W]) {
            let operand = match leg {
                Leg::Resident(k) => live.slots.get(*k).ok_or("outside")?,
                Leg::Another(r) => *r,
            };
            if !std::ptr::eq(operand, &live.slots[j]) {
                return Err("substitution");
            }
        }
        let actor = live.slots[i];
        let old = live.slots[X];
        let child = live.slots[W];
        let h = live.bit(i, X);
        if h != b(old.g, actor.g) || h != u8::from(l != 4) {
            return Err("disagreement");
        }
        let undo = self.label.is_none();
        let new = if h != 0 {
            Role {
                g: old.g ^ actor.g,
                w: old.w.mul(if undo { actor.w.inv() } else { actor.w }),
            }
        } else {
            old
        };
        if new.g != dest.g {
            return Err("projection");
        }
        let edge = [
            l, i as u8, actor.g, actor.w.s, h, old.g, old.w.s, oldcode, new.g, new.w.s, dest.code,
            child.g, child.w.s,
        ];
        let edge = if let Some(check) = g.check {
            let driven = check(live.tag, &live.snapshot(), oldcode, self.label);
            if driven != edge {
                return Err("native mismatch");
            }
            driven
        } else {
            edge
        };
        let next = if !g.program.deferred {
            edge[10] + 59 * u8::from(g.code >= 59)
        } else if !undo && g.program.done(g.program.id(edge[8], edge[10])) {
            // Last admitted transition. W*A^-1 is still the initial X, before the late fault window.
            let sample = child.w.mul(live.slots[6].w.inv()).s;
            if sample == 0 {
                edge[10]
            } else {
                59 + g
                    .program
                    .terminals
                    .iter()
                    .position(|v| *v == edge[10])
                    .unwrap() as u8
            }
        } else {
            edge[10]
        };
        // No result or public commit operation is allowed between these writes.
        if edge[4] != 0 {
            live.hit(live.coords()[edge[0] as usize], X, undo, 0)
        }
        g.code = next;
        assert_eq!(live.slots[X], new);
        assert_eq!(live.slots[W], child);
        Ok(edge)
    }
}

// Everything below is a harness. Output vectors are never members of Gate or arguments to pop.
fn language() -> Vec<String> {
    fn visit(x: u8, w: String, out: &mut Vec<String>) {
        if w.len() == 4 {
            assert_eq!(b(x, 100), 0);
            visit(x, w + "E", out);
        } else if w.len() == 9 {
            assert_eq!(x, 128);
            out.push(w);
        } else {
            for i in 0..4u8 {
                let a = H[i as usize];
                if b(a, x) == 1 && w.bytes().filter(|k| *k == b'A' + i).count() < 2 {
                    visit(a ^ x, format!("{w}{}", char::from(b'A' + i)), out);
                }
            }
        }
    }
    let mut words = vec![];
    visit(128, String::new(), &mut words);
    assert_eq!(words.len(), 44);
    words
}
fn run(
    program: &Program,
    bank: char,
    word: &str,
    tx: u8,
    w: u8,
    orientation: u8,
    emit: bool,
    hook: Option<Hook>,
) {
    assert!(tx < 2 && w < 2);
    let mut g = Gate::open(program, bank, orientation, hook);
    let installed = g.bank.snapshot();
    let mut forward = vec![];
    for label in word.bytes() {
        forward.push(g.offer(label - b'A').commit().expect("authorized"));
    }
    // Two independent exogenous late disturbances. They affect only the indicated signed operands.
    g.bank.twist(X, tx);
    g.bank.twist(W, w);
    let [p, rel, time] = g.diagnose_and_repair().unwrap();
    assert_eq!((rel, time), (p ^ tx ^ w, p ^ tx));
    let mut inverse = vec![];
    while g.id() != 0 {
        inverse.push(g.pop().expect("unlabelled inverse"));
        assert!(inverse.len() <= 9);
    }
    assert_eq!(inverse.len(), 9);
    assert_eq!(g.pop(), Err("root"));
    for (row, back) in forward.iter().rev().zip(&inverse) {
        let mut reversed = *row;
        for k in 5..8 {
            reversed.swap(k, k + 3)
        }
        assert_eq!(reversed, *back);
    }
    assert_eq!(installed, g.bank.snapshot());
    let restored = g.release();
    assert_eq!(restored, Bank::new(bank, orientation));
    let restored = restored.snapshot();
    if emit {
        println!(
            r#"{{"bank":"{bank}","word":"{word}","tx":{tx},"w":{w},"p":{p},"rel":{rel},"time":{time},"installed":{installed:?},"forward":{forward:?},"inverse":{inverse:?},"restored":{restored:?}}}"#
        );
    }
}
fn main() {
    let args = std::env::args().collect::<Vec<_>>();
    let p = Program::new();
    let words = language();
    #[cfg(live)]
    if args.get(1).map(String::as_str) == Some("--live") {
        assert!(args.len() == 6 || args.len() == 7);
        let mut p = p;
        p.deferred = true;
        let bank = args[2].parse().unwrap();
        assert!(args[3].bytes().all(|c| (b'A'..=b'E').contains(&c)));
        run(
            &p,
            bank,
            &args[3],
            args[4].parse().unwrap(),
            args[5].parse().unwrap(),
            args.get(6).map(|s| s.parse().unwrap()).unwrap_or(0),
            true,
            Some(native::live),
        );
        return;
    }
    let traces = match args.get(1).map(String::as_str) {
        Some("--traces") => true,
        None => false,
        _ => panic!("expected --traces or self-test"),
    };
    for bank in ['E', 'U'] {
        for word in &words {
            for tx in 0..2 {
                for w in 0..2 {
                    for orientation in 0..=if traces { 0 } else { 255 } {
                        run(&p, bank, word, tx, w, orientation, traces, None);
                    }
                }
            }
        }
    }
    if !traces {
        controls(&p, &words);
        let mut packed = p;
        packed.deferred = true;
        strong_cut(&packed, &words);
        for bank in ['E', 'U'] {
            for word in &words {
                for tx in 0..2 {
                    for w in 0..2 {
                        for u in 0..=255 {
                            run(&packed, bank, word, tx, w, u, false, None);
                        }
                    }
                }
            }
        }
        println!("90112 additional deferred-sample runs restored. No early private bit in proper prefixes.");
    }
}

fn bad_record(_: char, _: &[[u8; 2]], _: u8, _: Option<u8>) -> Edge {
    [0; 13]
}
fn controls(p: &Program, words: &[String]) {
    use Leg::{Another, Resident};
    let mut collisions = 0;
    let mut visited = BTreeSet::new();
    for tag in ['E', 'U'] {
        for word in words {
            let mut g = Gate::open(p, tag, 0, None);
            visited.insert(g.id());
            for a in word.bytes().take(4) {
                g.offer(a - b'A').commit().unwrap();
                visited.insert(g.id());
            }
            let before = (g.bank.snapshot(), g.bank.graph.clone(), g.code);
            let i = g.bank.loc_e();
            let old = g.bank.slots[X];
            let witness = g.bank.slots[W];
            let actor = g.bank.slots[i];
            // Drop an unserved demand. A positive suffix has no legal handoff yet.
            let _ = g.offer(4);
            for a in 0..4 {
                assert_eq!(g.offer(a).commit(), Err("inadmissible"))
            }
            assert_eq!(g.diagnose_and_repair(), Err("not terminal"));
            // Two half deliveries never produce one joint loan, even in sequence.
            assert_eq!(g.offer(4).present(&[Resident(i)]), Err("nonjoint"));
            assert_eq!(
                g.offer(4).present(&[Resident(X), Resident(W)]),
                Err("nonjoint")
            );
            assert_eq!(
                g.offer(4)
                    .present(&[Another(&actor), Resident(X), Resident(W)]),
                Err("substitution")
            );
            assert_eq!(
                g.offer(4)
                    .present(&[Resident(i), Another(&old), Resident(W)]),
                Err("substitution")
            );
            assert_eq!(
                g.offer(4)
                    .present(&[Resident(i), Resident(X), Another(&witness)]),
                Err("substitution")
            );
            let alt = g
                .bank
                .coords()
                .into_iter()
                .find(|a| *a != i && g.bank.bit(*a, X) == 0)
                .unwrap();
            assert_eq!(
                g.offer(4)
                    .present(&[Resident(alt), Resident(X), Resident(W)]),
                Err("substitution")
            );
            // Stronger observer requires custody. A clone of all payloads at the genuine
            // addresses is completely invisible to any of these value or address checks.
            if g.bank.slots[X] == Bank::new(tag, 0).slots[X] {
                collisions += 1;
            }
            g.check = Some(bad_record);
            assert_eq!(g.offer(4).commit(), Err("native mismatch"));
            g.check = None;
            assert_eq!(before, (g.bank.snapshot(), g.bank.graph.clone(), g.code));
            let e = g.offer(4).commit().unwrap();
            assert_eq!(e[4], 0);
            assert_eq!(before.0, g.bank.snapshot());
            assert_eq!(before.1, g.bank.graph);
            assert_ne!(before.2, g.code);
            let code = g.code;
            visited.insert(g.id());
            assert_eq!(g.offer(4).commit(), Err("inadmissible"));
            assert_eq!(g.code, code);
            for a in word.bytes().skip(5) {
                g.offer(a - b'A').commit().unwrap();
                visited.insert(g.id());
            }
            let p_sign = g.program.node[g.id()].p;
            g.bank.twist(W, 1);
            let rw = g.bank.terminal();
            g.bank.twist(W, 1);
            g.bank.twist(X, 1);
            assert_eq!(g.bank.terminal(), rw);
            assert_eq!(rw, p_sign ^ 1);
            g.bank.twist(W, 1);
            assert_eq!(g.bank.terminal(), p_sign);
            assert_eq!(
                g.diagnose_and_repair().unwrap(),
                [p_sign, p_sign, p_sign ^ 1]
            );
            g.check = Some(bad_record);
            let before = (g.bank.snapshot(), g.bank.graph.clone(), g.code);
            assert_eq!(g.pop(), Err("native mismatch"));
            assert_eq!(before, (g.bank.snapshot(), g.bank.graph.clone(), g.code));
            g.check = None;
            while g.id() != 0 {
                g.pop().unwrap();
            }
            assert_eq!(g.release(), Bank::new(tag, 0));
        }
    }
    assert_eq!(visited.len(), 231);
    println!("85 signed states, 116 admitted edges, 18 E edges, 231 decorated nodes. Peak grade width 59. Largest within-state interval 28.");
    println!("90112 runs (2 banks x 44 words x 4 independent terminal faults x 256 original signs). Every signed resident, graph, and grade restored.");
    println!("All 88 E cuts reject omitted suffix, split legs, alternate miss, copied X, actor or witness, duplicate and wrong native return. Stale X equal even in sign on {collisions}.");
    println!("Independent reference or late target faults give the same relation. Both together give faithful relation. Calibrated temporal sample distinguishes them.");
}
impl Bank {
    fn loc_e(&self) -> usize {
        self.coords()[4]
    }
}

// The lower bound uses only admissible worlds and compares *all* stored payloads.
fn strong_cut(p: &Program, words: &[String]) {
    for bank in ['E', 'U'] {
        let target = Gate::open(p, bank, 0, None);
        let mut alternatives = BTreeMap::<(String, u8), u8>::new();
        for word in words {
            for u in 0..2u8 {
                let mut g = Gate::open(p, bank, u << 7, None);
                for d in 0..=9 {
                    if d == 9 {
                        let order = p.node[g.id()].p;
                        g.bank.twist(X, u ^ order);
                        g.bank.twist(W, u);
                    }
                    if g.bank.slots[X].g == 128 && (u == 0 || d == 9) {
                        assert_eq!(g.bank, target.bank);
                        assert!(g.code < 103);
                        if let Some(c) = alternatives.insert((word[..d].to_string(), u), g.code) {
                            assert_eq!(g.code, c)
                        }
                    }
                    if d < 9 {
                        g.offer(word.as_bytes()[d] - b'A').commit().unwrap();
                    }
                }
                g.diagnose_and_repair().unwrap();
                while g.id() != 0 {
                    g.pop().unwrap();
                }
                let r = g.release();
                assert_eq!(r, Bank::new(bank, u << 7));
            }
        }
        assert_eq!(alternatives.len(), 103);
        assert_eq!(
            alternatives.values().copied().collect::<BTreeSet<_>>(),
            (0u8..103).collect()
        );
        println!("{bank} sharp joint cut: 15 proper + 44 x 2 terminal alternatives above one identical signed bank and graph. All codes 0..102 used.");
    }
}
