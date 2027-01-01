//! Extended-role reference implementation. This is not a change to the .obl engine.
//! The extra binding semantics and the finite adversary model are explicit below.
mod packed;
use std::collections::{BTreeSet, VecDeque};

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
fn q(x: u8) -> u8 {
    ROWS.iter().enumerate().fold(dot(x, 255), |r, (k, a)| {
        r ^ (((x >> k) & 1) * dot(*a, x & ((1 << k) - 1)))
    })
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
    owner: u8,
    revision: u8,
    g: u8,
    w: Word,
}
#[derive(Clone, Copy, Debug, Eq, PartialEq)]
struct Pin {
    addr: usize,
    revision: u8,
}
#[derive(Clone, Copy, Debug, Eq, PartialEq)]
struct Call {
    actor: Pin,
    target: Pin,
}
#[derive(Clone, Debug, Eq, PartialEq)]
struct Bank {
    tag: char,
    slots: Vec<Role>,
    graph: Vec<u16>,
    moves: usize,
    corrections: usize,
}
impl Bank {
    fn new(tag: char) -> Self {
        let mut a = Bank {
            tag,
            slots: vec![],
            graph: vec![],
            moves: 0,
            corrections: 0,
        };
        for (i, g) in roots(tag).into_iter().enumerate() {
            a.insert(Role {
                owner: i as u8,
                revision: 0,
                g,
                w: Word::at(g),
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
    fn pin(&self, i: usize) -> Pin {
        Pin {
            addr: i,
            revision: self.slots[i].revision,
        }
    }
    fn call(&self, i: usize, j: usize) -> Call {
        Call {
            actor: self.pin(i),
            target: self.pin(j),
        }
    }
    fn fresh(&self, p: Pin) -> bool {
        self.slots
            .get(p.addr)
            .is_some_and(|x| x.owner as usize == p.addr && x.revision == p.revision)
    }
    fn owns(&self, i: usize) -> bool {
        self.fresh(self.pin(i))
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
            assert!(x.revision < 32);
            assert_eq!(self.graph[i] >> n, 0);
            for (j, y) in self.slots.iter().enumerate() {
                assert_eq!(self.bit(i, j), b(x.g, y.g));
            }
        }
    }
    fn same_data(&self, v: &Bank) -> bool {
        self.graph == v.graph
            && self.slots.len() == v.slots.len()
            && self
                .slots
                .iter()
                .zip(&v.slots)
                .all(|(x, y)| (x.owner, x.g, x.w) == (y.owner, y.g, y.w))
    }
    fn open(&mut self, x: usize, a: usize) {
        let j = self.slots.len();
        assert!(matches!((x, a, j), (0, 1, 8) | (7, 6, 9)));
        assert!(self.owns(x) && self.owns(a));
        assert_eq!(self.bit(x, a), 1);
        let l = self.slots[x];
        let r = self.slots[a];
        self.insert(Role {
            owner: j as u8,
            revision: 0,
            g: l.g ^ r.g,
            w: l.w.mul(r.w),
        });
        self.moves += 1;
        self.invariant();
    }
    fn can_close(&self, x: usize, a: usize) -> bool {
        let j = self.slots.len() - 1;
        matches!((x, a, j), (0, 1, 8) | (7, 6, 9))
            && self.owns(x)
            && self.owns(a)
            && self.owns(j)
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
        self.moves += 1;
        self.invariant();
    }
    fn update(&mut self, i: usize, j: usize, undo: bool, flip: u8) {
        assert_ne!(i, j);
        assert!(self.owns(i) && self.owns(j));
        let a = self.slots[i];
        let t = &mut self.slots[j];
        let factor = if undo { a.w.inv() } else { a.w };
        t.g ^= a.g;
        t.w = t.w.mul(factor.neg(flip));
        t.revision += 1;
        // Evolving Graph conjugation. Actor and target incidences are read before the update.
        self.graph[j] ^= self.graph[i];
        for row in &mut self.graph {
            *row ^= ((*row >> i) & 1) << j;
        }
        self.moves += 1;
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
        assert_eq!(self.moves, 7);
        assert_eq!(self.slots[7].g, 128);
        assert_eq!(self.slots[4].g, 16);
        assert_eq!(self.slots[6].g, 36);
    }
    fn unload(&mut self, tag: char) {
        for (i, j) in installation(tag).into_iter().rev() {
            self.hit(i, j, true, 0);
        }
        self.silent64(true);
        self.close(0, 1);
    }
    fn terminal(&self) -> u8 {
        assert!(self.owns(7) && self.owns(6) && self.owns(9));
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

// A single transaction. No timer, public "commit" bit input or accepted attempts supplied.
// In progress, step 4 is pending, step 5 is the sole consumed-refusal point.
#[derive(Clone, Debug, Eq, PartialEq)]
struct Gate {
    bank: Bank,
    sequence: [u8; 8],
    axes: [usize; 5],
    step: usize,
    next: Option<Call>,
    z: u8,
}
impl Gate {
    fn new(bank: Bank, sequence: [u8; 8]) -> Self {
        let axes = bank.coords();
        let mut gate = Self {
            bank,
            sequence,
            axes,
            step: 0,
            next: None,
            z: 0,
        };
        gate.arm();
        gate
    }
    fn letter(&self) -> usize {
        match self.step {
            0..=3 => self.sequence[self.step] as usize,
            4 => 4,
            5..=8 => self.sequence[self.step - 1] as usize,
            _ => panic!(),
        }
    }
    fn arm(&mut self) {
        self.next = if self.step < 9 {
            Some(self.bank.call(self.axes[self.letter()], 7))
        } else {
            None
        };
    }
    fn serve(&mut self, call: Call, flip: u8) -> Result<u8, &'static str> {
        if self.next != Some(call) {
            return Err("out of order or stale");
        }
        if !self.bank.fresh(call.actor) || !self.bank.fresh(call.target) {
            return Err("wrong custody");
        }
        let i = call.actor.addr;
        let j = call.target.addr;
        let hit = self.bank.bit(i, j);
        if hit != b(self.bank.slots[i].g, self.bank.slots[j].g) {
            return Err("inconsistent projection");
        }
        if hit != u8::from(self.step != 4) {
            return Err("guard failed");
        }
        // Commit and compare are one private transition, including when the hit bit is zero.
        // This indivisibility is the extra interface hypothesis tested here.
        if hit == 1 {
            // Blueprint 22's chart-specific predictor. No use of the fault input.
            let l = self.letter();
            if l >= 2 {
                let k = [0, 0, 3, 4, 2][l];
                self.z ^= self.bank.bit(self.axes[0], 7) ^ self.bank.bit(self.axes[k], 7);
            }
            self.bank.hit(i, j, false, flip);
        }
        self.step += 1;
        self.arm();
        Ok(hit)
    }
    fn complete(&self) -> bool {
        self.step == 9 && self.next.is_none()
    }
    fn issue(&mut self, flip: u8) -> u8 {
        self.serve(self.next.unwrap(), flip).unwrap()
    }
}
fn enumerate(prefix: &mut Vec<u8>, t: u8, out: &mut Vec<[u8; 8]>) {
    if prefix.len() == 4 && b(t, H[4]) != 0 {
        return;
    }
    if prefix.len() == 8 {
        assert_eq!(t, 128);
        out.push(prefix.as_slice().try_into().unwrap());
        return;
    }
    for k in 0..4 {
        if prefix.iter().filter(|x| **x == k).count() == 2 || b(t, H[k as usize]) == 0 {
            continue;
        }
        prefix.push(k);
        enumerate(prefix, t ^ H[k as usize], out);
        prefix.pop();
    }
}
fn is_distinct(s: &[u8; 8]) -> bool {
    s[..4].iter().fold(0, |m, i| m | (1 << i)) == 15
}
fn literal(w: &[u8; 8]) -> u8 {
    w.iter().enumerate().fold(0, |s, (k, x)| {
        s ^ ((w[..k].iter().filter(|y| *y > x).count() % 2) as u8)
    })
}
fn width_cost(orientation: u8) -> usize {
    // Shortest negative return by successful H hits only, orientation independent.
    let mut seen = BTreeSet::new();
    let mut frontier = VecDeque::from([(128_u8, 0_u8, 0_usize)]);
    while let Some((x, s, d)) = frontier.pop_front() {
        if !seen.insert((x, s)) {
            continue;
        }
        if (x, s) == (128, 1) {
            return d;
        }
        for (k, i) in H.into_iter().enumerate() {
            if b(i, x) == 1 {
                let w = Word::at(x)
                    .neg(s)
                    .mul(Word::at(i).neg((orientation >> k) & 1));
                frontier.push_back((x ^ i, w.s, d + 1));
            }
        }
    }
    unreachable!()
}
fn checks_on_request(g: &Gate, stale: Call) -> usize {
    assert_eq!(g.step, 4);
    let e = g.next.unwrap();
    assert!(!g.complete());
    let mut probe = g.clone();
    let before = probe.clone();
    // Skip E and request the first suffix command. No change, gate remains pending.
    let late = g.bank.call(g.axes[g.sequence[4] as usize], 7);
    assert!(probe.serve(late, 0).is_err());
    assert_eq!(before, probe);
    assert!(probe.serve(stale, 0).is_err());
    assert_eq!(before, probe);
    // Same address, grade and formal sign. The governed handle has changed.
    for id in [e.actor.addr, 7] {
        let mut p = g.clone();
        p.bank.slots[id].owner += 10;
        let b = p.clone();
        assert_eq!(p.serve(e, 0), Err("wrong custody"));
        assert_eq!(b, p);
        // Stale version at identical address and value.
        let mut p = g.clone();
        p.bank.slots[id].revision += 1;
        let b = p.clone();
        assert!(p.serve(e, 0).is_err());
        assert_eq!(b, p);
    }
    // A different held actor also producing zero would be invisible on the bare state.
    let alt = *g
        .axes
        .iter()
        .find(|i| **i != e.actor.addr && g.bank.bit(**i, 7) == 0)
        .unwrap();
    assert!(probe.serve(g.bank.call(alt, 7), 0).is_err());
    assert_eq!(before, probe);
    assert_eq!(probe.serve(e, 0), Ok(0));
    assert_eq!(probe.bank, g.bank);
    assert_ne!(probe.step, g.step);
    let committed = probe.clone();
    assert!(probe.serve(e, 0).is_err());
    assert_eq!(probe, committed);
    // The bare graph and word admit no occurrence inference. Withhold a physical
    // difference from the represented handle and the commit cannot detect it either.
    let mut worlds = vec![];
    for physical_source in [0, 1] {
        let mut m = g.clone();
        m.serve(e, 0).unwrap();
        worlds.push((physical_source, m));
    }
    assert_ne!(worlds[0].0, worlds[1].0);
    assert_eq!(worlds[0].1, worlds[1].1);
    usize::from(g.bank.slots[7].g == 128)
}
fn relations(a: &Bank) -> Vec<usize> {
    (0..1 << a.slots.len())
        .filter(|m| {
            a.slots.iter().enumerate().fold(0, |acc, (k, x)| {
                acc ^ if m & (1 << k) != 0 { x.g } else { 0 }
            }) == 0
        })
        .collect()
}
fn check_relations(tag: char) {
    let mut a = Bank::new(tag);
    a.load(tag);
    let nine = relations(&a);
    assert!(nine.iter().all(|m| m & (1 << 7) == 0));
    assert_eq!(nine.len(), 2);
    let character: Vec<_> = (0..=255u8)
        .filter(|z| {
            a.slots
                .iter()
                .enumerate()
                .all(|(k, x)| b(x.g, *z) == u8::from(k == 7))
        })
        .collect();
    assert_eq!(character.len(), 1);
    a.open(7, 6);
    let ten = relations(&a);
    assert_eq!(ten.len(), 4);
    assert_eq!(ten.iter().filter(|m| *m & (1 << 7) != 0).count(), 2);
    assert!(ten.contains(&((1 << 9) | (1 << 7) | (1 << 6))));
    assert_eq!(a.terminal(), 0);
    let mut both = a.clone();
    both.slots[9].w = both.slots[9].w.neg(1);
    both.slots[7].w = both.slots[7].w.neg(1);
    assert_eq!(both.terminal(), 0);
    assert!(both.can_close(7, 6));
    let mut forged = a.clone();
    forged.slots[9].owner += 10;
    assert!(!forged.can_close(7, 6));
    let mut swapped = a.clone();
    swapped.slots[9].w = swapped.slots[6].w.mul(swapped.slots[7].w);
    assert_eq!(swapped.terminal(), 1);
    assert!(!swapped.can_close(7, 6));
    eprintln!("{tag} relations nine={nine:?}, target-only character={character:?}, ten={ten:?}");
}

fn compressed(a: &Bank, remembered_sign: u8) -> u8 {
    // Called only in the experiment with a separately retained sign field and a
    // guaranteed return of the grade. Does not reread the returned target's OLD sign.
    let x = a.slots[7];
    let y = a.slots[6];
    Word::at(x.g ^ y.g)
        .neg(remembered_sign)
        .inv()
        .mul(x.w)
        .mul(y.w)
        .scalar()
}
fn h_repair(a: &mut Bank) {
    let axes = a.coords();
    for c in [0, 1, 2, 0, 1, 2] {
        a.hit(axes[c], 7, false, 0)
    }
}
#[derive(Default)]
struct Stats {
    runs: usize,
    minus: usize,
    stale_with_equal_grade: usize,
    clean_minus: usize,
    clean_sub: usize,
    raw_tally_issues: usize,
    rev_max: u8,
}
fn execute(tag: char, word: [u8; 8], use_w: bool, fault: i8, totals: &mut Stats) {
    let mut a = Bank::new(tag);
    let original = a.clone();
    a.load(tag);
    let loaded = a.clone(); // verification-only snapshot below. No read or repair consumes it.
    let mut w_log = None;
    if use_w {
        a.open(7, 6);
        assert_eq!(a.slots[9].g, 164);
        w_log = Some(a.slots[9].w.s); // audit only. The service uses the held product.
    }
    let sample = if use_w { None } else { Some(a.slots[7].w.s) };
    let axes = a.coords();
    let stale = a.call(axes[4], 7);
    let mut g = Gate::new(a, word);
    let mut grades = vec![g.bank.slots[7].g];
    let static_rows = original.graph.clone();
    let mut cuts = 0;
    for k in 0..8 {
        if k == 4 {
            totals.stale_with_equal_grade += checks_on_request(&g, stale);
            let e = axes[4];
            if (static_rows[e] >> 7) & 1 == 1 {
                totals.raw_tally_issues += 1;
            }
            assert_eq!(g.issue(0), 0);
            grades.push(g.bank.slots[7].g);
        }
        assert_eq!(g.issue(u8::from(fault == k)), 1);
        grades.push(g.bank.slots[7].g);
        if k == 1 || k == 5 {
            cuts ^= g.bank.bit(4, 7);
        }
    }
    assert!(g.complete());
    assert_eq!(grades.last(), Some(&128));
    let pred = g.z;
    assert_eq!(pred, literal(&word));
    if is_distinct(&word) {
        assert_eq!(cuts, pred);
    }
    let mut a = g.bank;
    let measured = match sample {
        None => a.terminal(),
        Some(x) => x ^ a.slots[7].w.s,
    };
    assert_eq!(measured, pred ^ u8::from(fault >= 0));
    assert_eq!(a.moves, if use_w { 16 } else { 15 });
    if let Some(s) = w_log {
        assert_eq!(a.can_close(7, 6), measured == 0);
        assert_eq!(compressed(&a, s), measured);
        // Recomputing the product with the new X' answers zero even for negative returns.
        let collapsed = a.slots[7].w.mul(a.slots[6].w);
        assert_eq!(compressed(&a, collapsed.s), 0);
        let mut bad = a.clone();
        bad.slots[9].w = bad.slots[9].w.neg(1);
        assert_eq!(bad.terminal(), measured ^ 1);
    }
    // Second independent implementation of sign repair. Branch condition comes from the read.
    let mut slow = a.clone();
    if measured == 1 {
        h_repair(&mut slow);
        assert!(a.owns(7));
        a.slots[7].w = a.slots[7].w.neg(1);
        a.slots[7].revision += 1;
        a.corrections += 1;
        a.invariant();
        totals.minus += 1;
        if fault == -1 {
            totals.clean_minus += 1;
            totals.clean_sub += usize::from(is_distinct(&word));
        }
    }
    assert!(a.same_data(&slow));
    for (ix, r) in [&mut a, &mut slow].into_iter().enumerate() {
        if use_w {
            r.close(7, 6);
        }
        assert!(r.same_data(&loaded));
        r.unload(tag);
        assert!(r.same_data(&original));
        let structural = if use_w { 24 } else { 22 };
        assert_eq!(
            r.moves + r.corrections,
            structural + usize::from(measured) * if ix == 0 { 1 } else { 6 }
        );
        totals.rev_max = totals
            .rev_max
            .max(r.slots.iter().map(|x| x.revision).max().unwrap());
    }
    totals.runs += 1;
    let name: String = word.into_iter().map(|x| char::from(65 + x)).collect();
    let mode = if use_w { "terminal" } else { "temporal" };
    let w = w_log.map_or("null".to_string(), |x| x.to_string());
    let entry = loaded.slots[7].w.s;
    println!(
        r#"{{"tag":"{tag}","word":"{name}","mode":"{mode}","fault":{fault},"sign":{measured},"predicted":{pred},"grades":{grades:?},"entry":{entry},"W":{w}}}"#
    );
}
fn census(tag: char) {
    let r = roots(tag);
    let mut births = 0;
    let mut valid = 0;
    let mut by = [0; 10];
    let span: BTreeSet<u8> = (0..32)
        .map(|i| {
            H.iter()
                .enumerate()
                .fold(0, |x, (j, h)| if i & (1 << j) != 0 { x ^ h } else { x })
        })
        .collect();
    assert!(r.into_iter().all(|x| q(x) == 1));
    for i in 0..8 {
        for j in i + 1..8 {
            if b(r[i], r[j]) == 0 {
                continue;
            }
            births += 1;
            let mut v = r.to_vec();
            v.push(r[i] ^ r[j]);
            assert_eq!(q(v[8]), 1);
            for t in [i, j, 8] {
                for a in 0..9 {
                    if a == t || b(v[a], v[t]) != 0 || v[a] == v[t] {
                        continue;
                    }
                    valid += 1;
                    let mut z = v.clone();
                    z[t] ^= z[a];
                    if H.contains(&z[t]) {
                        let left = z
                            .iter()
                            .filter(|x| q(**x) == 1 && span.contains(*x))
                            .count();
                        assert!(left < 4);
                        by[left] += 1;
                    }
                }
            }
        }
    }
    assert_eq!(
        (births, valid, by[2], by[3]),
        if tag == 'E' {
            (12, 120, 10, 4)
        } else {
            (20, 136, 8, 5)
        }
    );
    eprintln!("{tag} births {births}, supported silent choices {valid}, immediate H leaves two: {}, three: {}, four: 0",by[2],by[3]);
}

// Four histories share one bare nine-role checkpoint. Their suffix rights
// and measured corrections separate the four. Unknown input sign is essential.
fn two_bit_cut(tag: char, seq: [u8; 8]) {
    let mut fixed_bank = None;
    let mut classes = BTreeSet::new();
    for u in 0..=1 {
        for spent in [false, true] {
            let mut a = Bank::new(tag);
            a.slots[7].w = a.slots[7].w.neg(u);
            let original = a.clone();
            a.load(tag);
            let sealed = a.slots[7].w.mul(a.slots[6].w).s;
            let mut g = Gate::new(a, seq);
            // Paired unknown input orientation and the hidden first-use change cancel.
            for k in 0..4 {
                assert_eq!(g.issue(if k == 0 { u } else { 0 }), 1);
            }
            if spent {
                assert_eq!(g.issue(0), 0);
            }
            assert_eq!(fixed_bank.get_or_insert(g.bank.clone()), &g.bank);
            let first_suffix = g.bank.call(g.axes[seq[4] as usize], 7);
            let enabled = g.clone().serve(first_suffix, 0).is_ok();
            assert_eq!(enabled, spent);
            if !spent {
                assert_eq!(g.issue(0), 0);
            }
            while !g.complete() {
                assert_eq!(g.issue(0), 1);
            }
            let mut a = g.bank;
            let theta = compressed(&a, sealed);
            assert_eq!(theta, literal(&seq) ^ u);
            classes.insert((enabled, theta));
            a.slots[7].w = a.slots[7].w.neg(theta);
            a.unload(tag);
            assert!(a.same_data(&original));
        }
    }
    assert_eq!(classes.len(), 4);
}
fn silent_control(tag: char) {
    let mut a = Bank::new(tag);
    a.open(0, 1);
    let b = a.clone();
    assert_eq!(a.bit(6, 8), 0);
    a.silent64(false);
    // Wrong inverse. Grade restoration succeeds, ordered discharge fails.
    a.update(6, 8, false, 0);
    assert_eq!(a.graph, b.graph);
    assert_eq!(a.slots[8].g, b.slots[8].g);
    assert_eq!(a.slots[8].w, b.slots[8].w.neg(1));
    assert!(!a.can_close(0, 1));
}
fn main() {
    for u in 0..=u8::MAX {
        let w = Word::at(u);
        assert_eq!(w.mul(w).scalar(), q(u));
        assert_eq!(w.inv().mul(w), Word::at(0));
        for v in 0..=u8::MAX {
            let z = Word::at(v);
            assert_eq!(w.mul(z), z.mul(w).neg(b(u, v)));
            assert_eq!(w.mul(z).neg(w.mul(z).s), Word::at(u ^ v));
        }
    }
    for orientation in 0..32 {
        assert_eq!(width_cost(orientation), 6);
    }
    let mut words = vec![];
    enumerate(&mut vec![], 128, &mut words);
    assert_eq!(words.len(), 44);
    assert_eq!(words.iter().filter(|w| is_distinct(w)).count(), 16);
    eprintln!("65,536 real products checked. Shortest H-only negative return: 6. 44 histories including 16 with distinct first four.");
    for tag in ['E', 'U'] {
        census(tag);
        silent_control(tag);
        check_relations(tag);
        for word in &words {
            two_bit_cut(tag, *word);
            for fault in -1..=7 {
                packed::compare(tag, *word, fault);
            }
        }
        eprintln!("{tag} packed projection checked on 396 complete runs, all eight pivots retained, two 8+1 records.");
        eprintln!("{tag} 44 two-bit cuts each give four classes above one nine-role state. Repeated forward silent product fails signed closure.");
        for mode in [false, true] {
            let mut t = Stats::default();
            for path in &words {
                for fault in -1..=7 {
                    execute(tag, *path, mode, fault, &mut t);
                }
            }
            assert_eq!(
                (t.runs, t.clean_minus, t.clean_sub, t.minus),
                (396, 16, 8, 240)
            );
            let name = if mode { "terminal" } else { "temporal" };
            eprintln!("{tag} {name}: {} executions. Clean 16/44 negative, 8/16 on distinct. All 352 single-use phase insertions detected. {} total negatives. Both repairs restore. Stale X has same grade on {}. Static E false hits {}. Max revision {}.",t.runs,t.minus,t.stale_with_equal_grade,t.raw_tally_issues,t.rev_max);
        }
    }
    eprintln!("1,584 occupied service runs checked. Every run rejects omission on suffix, stale request, alternate miss, duplicate and replaced role with changed marker. A replacement carrying all markers is invisible. All role and graph restorations matched, excluding retained service metadata.");
}
