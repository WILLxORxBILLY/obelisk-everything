//! Compile a finite, supplied labelled instrument. No random choice or policy.
//! 'letter' is caller-supplied. Slot is a supplied input only for live dispatch.
//! In an observer's update the slots are hidden occurrences, summed by outcome.
use crate::product::Bin;
use blueprint::{Answer, Force};
use num_bigint::BigUint;
use std::collections::BTreeMap;

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Mode {
    Count,
    Mass,
    Parity,
    Support,
    Force,
    Exact,
    Live,
    BothWays,
}
#[derive(Clone, Debug, PartialEq, Eq, PartialOrd, Ord)]
pub struct Edge {
    pub slot: usize,
    pub out: usize,
    pub command: usize,
    pub target: usize,
    pub weight: u64,
}
#[derive(Clone, Debug)]
pub struct Row {
    pub visible: usize,
    pub actions: Vec<Option<Vec<Edge>>>,
}
#[derive(Clone, Debug, PartialEq, Eq, PartialOrd, Ord)]
enum Key {
    Control(Vec<Edge>),
    Law(Vec<(usize, usize, BigUint, BigUint)>),
}
type Back = BTreeMap<(usize, usize, usize), Vec<usize>>;
type Law = Vec<(usize, usize, Bin)>;
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Wire {
    pub out: usize,
    pub command: usize,
    pub target: usize,
    pub weight: u64,
    pub receipt: usize,
}
struct Block {
    visible: usize,
    laws: Vec<Option<Law>>,
    wires: Vec<BTreeMap<usize, Wire>>,
}
pub struct Machine {
    mode: Mode,
    code: Vec<usize>,
    blocks: Vec<Block>,
    back: Back,
}
pub struct Record<'a> {
    m: &'a Machine,
    bins: Vec<Bin>,
}
#[derive(Debug, PartialEq, Eq)]
pub enum Reply {
    Count(BigUint, BigUint),
    Mass(BigUint, BigUint),
    Parity(bool, bool),
    Support(bool, bool),
    Force(Force),
    Exact(Answer),
}
impl Mode {
    fn live(self) -> bool {
        matches!(self, Self::Live | Self::BothWays)
    }
    fn clip(self, b: &mut Bin) {
        match self {
            Self::Mass => b.0 = 0u8.into(),
            Self::Parity => *b = Bin::of(b.0.bit(0) as u64, 0),
            Self::Force | Self::Support => *b = Bin::of((b.0.bits() != 0) as u64, 0),
            Self::Count => b.1 = 0u8.into(),
            _ => (),
        }
    }
    fn law(self, v: &[Edge], part: &[usize]) -> Law {
        let mut table = BTreeMap::new();
        for e in v {
            table
                .entry((e.out, part[e.target]))
                .or_insert_with(Bin::default)
                .add(&Bin::of(1, e.weight));
        }
        table
            .into_iter()
            .filter_map(|((o, t), mut b)| {
                self.clip(&mut b);
                (b.bits() != 0).then_some((o, t, b))
            })
            .collect()
    }
    fn key(self, v: &[Edge], part: &[usize]) -> Key {
        if self.live() {
            Key::Control(
                v.iter()
                    .map(|e| Edge {
                        target: part[e.target],
                        ..*e
                    })
                    .collect(),
            )
        } else {
            Key::Law(
                self.law(v, part)
                    .into_iter()
                    .map(|(o, t, Bin(c, w))| (o, t, c, w))
                    .collect(),
            )
        }
    }
}
impl Machine {
    /// None means disabled, Some([]) is enabled with no surviving occurrences.
    /// BothWays exposes inverse availability too and requires partial injections
    /// for each fixed (letter,slot) on raw states.
    pub fn compile(mut rows: Vec<Row>, mode: Mode) -> Result<Self, &'static str> {
        let n = rows.len();
        let letters = rows.first().ok_or("empty")?.actions.len();
        let mut incoming = vec![BTreeMap::new(); n];
        for (i, r) in rows.iter_mut().enumerate() {
            if r.actions.len() != letters {
                return Err("inconsistent action alphabet");
            }
            for (a, edges) in r.actions.iter_mut().enumerate() {
                if let Some(v) = edges {
                    v.sort_by_key(|e| e.slot);
                    if v.windows(2).any(|q| q[0].slot == q[1].slot) {
                        return Err("ambiguous slot");
                    }
                    for e in v {
                        if e.target >= n {
                            return Err("target");
                        }
                        if mode == Mode::BothWays
                            && incoming[e.target].insert((a, e.slot), i).is_some()
                        {
                            return Err("raw inverse not functional");
                        }
                    }
                }
            }
        }
        let mut code = vec![0; n];
        let reps = loop {
            let mut ids = BTreeMap::new();
            let mut reps = vec![];
            let mut next = vec![];
            for (i, r) in rows.iter().enumerate() {
                let actions: Vec<_> = r
                    .actions
                    .iter()
                    .map(|v| v.as_ref().map(|v| mode.key(v, &code)))
                    .collect();
                let inverse: Vec<_> = incoming[i].iter().map(|(&a, &s)| (a, code[s])).collect();
                let id = ids.len();
                next.push(
                    *ids.entry((code[i], r.visible, actions, inverse))
                        .or_insert_with(|| {
                            reps.push(i);
                            id
                        }),
                );
            }
            if code == next {
                break reps;
            }
            code = next;
        };
        let mut back = Back::new();
        let mut blocks = vec![];
        for (s, i) in reps.into_iter().enumerate() {
            let r = &rows[i];
            let mut wires = vec![];
            let mut laws = vec![];
            for (a, v) in r.actions.iter().enumerate() {
                laws.push(v.as_ref().map(|v| mode.law(v, &code)));
                if mode.live() {
                    let mut w = BTreeMap::new();
                    for e in v.iter().flatten() {
                        let target = code[e.target];
                        let sources = back.entry((a, e.slot, target)).or_default();
                        w.insert(
                            e.slot,
                            Wire {
                                target,
                                out: e.out,
                                weight: e.weight,
                                command: e.command,
                                receipt: sources.len(),
                            },
                        );
                        sources.push(s);
                    }
                    wires.push(w);
                }
            }
            blocks.push(Block {
                visible: r.visible,
                laws,
                wires,
            });
        }
        Ok(Self {
            mode,
            code,
            blocks,
            back,
        })
    }
    pub fn codes(&self) -> &[usize] {
        &self.code
    }
    pub fn size(&self) -> usize {
        self.blocks.len()
    }
    pub fn receipt_alphabet(&self) -> Option<usize> {
        self.mode
            .live()
            .then(|| self.back.values().map(Vec::len).max().unwrap_or(0).max(1))
    }
    pub fn visible(&self, s: usize) -> Option<usize> {
        Some(self.blocks.get(s)?.visible)
    }
    pub fn enabled(&self, s: usize, a: usize) -> Option<bool> {
        Some(self.blocks.get(s)?.laws.get(a)?.is_some())
    }
    /// Returns a command only when the caller provides an actual live code and legal input.
    pub fn dispatch(&self, s: usize, a: usize, slot: usize) -> Option<&Wire> {
        self.blocks.get(s)?.wires.get(a)?.get(&slot)
    }
    pub fn undo(&self, target: usize, a: usize, slot: usize, d: usize) -> Option<usize> {
        self.back.get(&(a, slot, target))?.get(d).copied()
    }
    pub fn load(&self, bins: &[Bin]) -> Option<Record<'_>> {
        if bins.len() != self.code.len() || bins.iter().any(|b| b.0.bits() == 0 && b.1.bits() != 0)
        {
            return None;
        }
        let mut data = vec![Bin::default(); self.size()];
        for (b, &j) in bins.iter().zip(&self.code) {
            data[j].add(b);
            self.mode.clip(&mut data[j]);
        }
        Some(Record {
            m: self,
            bins: data,
        })
    }
}
impl Record<'_> {
    pub fn bins(&self) -> &[Bin] {
        &self.bins
    }
    pub fn ask(&self, test: impl Fn(usize) -> bool) -> Reply {
        let mut pair = [Bin::default(), Bin::default()];
        for (i, v) in self.bins.iter().enumerate() {
            pair[test(self.m.blocks[i].visible) as usize].add(v)
        }
        let [n, y] = pair;
        let ans = Answer {
            yes: y.total(),
            no: n.total(),
        };
        match self.m.mode {
            Mode::Count => Reply::Count(ans.yes.count, ans.no.count),
            Mode::Mass => Reply::Mass(ans.yes.mass, ans.no.mass),
            Mode::Parity => Reply::Parity(ans.yes.odd(), ans.no.odd()),
            Mode::Support => Reply::Support(ans.yes.possible(), ans.no.possible()),
            Mode::Force => Reply::Force(ans.force()),
            _ => Reply::Exact(ans),
        }
    }
    pub fn keep(&mut self, test: impl Fn(usize) -> bool) {
        for (b, r) in self.bins.iter_mut().zip(&self.m.blocks) {
            if !test(r.visible) {
                *b = Bin::default()
            }
        }
    }
    /// Partition by legality without losing either ledger. Disabled records do not advance.
    pub fn split_enabled(&self, a: usize) -> Option<(Self, Self)> {
        self.m.blocks.first()?.laws.get(a)?;
        let mut yes = vec![];
        let mut no = vec![];
        for (r, b) in self.m.blocks.iter().zip(&self.bins) {
            if r.laws[a].is_some() {
                yes.push(b.clone());
                no.push(Bin::default())
            } else {
                no.push(b.clone());
                yes.push(Bin::default())
            }
        }
        Some((
            Self {
                m: self.m,
                bins: yes,
            },
            Self {
                m: self.m,
                bins: no,
            },
        ))
    }
    /// All nonzero coefficients must be on enabled blocks. On error leave self intact.
    /// For actual legality of occurrence paths use Exact or Live, never Mass or Parity alone.
    pub fn step(&mut self, a: usize, out: Option<usize>) -> Result<(), &'static str> {
        let mut next = vec![Bin::default(); self.m.size()];
        for (r, b) in self.m.blocks.iter().zip(&self.bins) {
            let row = r.laws.get(a).ok_or("unknown action")?;
            if b.bits() == 0 {
                continue;
            }
            for (o, t, k) in row.as_ref().ok_or("split disabled branch first")? {
                if out.is_none_or(|z| z == *o) {
                    next[*t].add(&b.times(k));
                    self.m.mode.clip(&mut next[*t]);
                }
            }
        }
        self.bins = next;
        Ok(())
    }
}

/// A state of the reversible history implementation. Different histories
/// reaching one live block can carry different copies of that same block.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Cursor {
    pub block: usize,
    pub copy: BigUint,
}
type Index = (usize, usize, usize);
pub struct Lift<'a> {
    machine: &'a Machine,
    copies: Vec<BigUint>,
    radix: BigUint,
    offsets: BTreeMap<Index, BigUint>,
    ends: BTreeMap<Index, Vec<(BigUint, usize)>>,
    pub rounds: usize,
}
#[derive(Debug, PartialEq, Eq)]
pub enum Failure {
    NoController,
    ZeroAlphabet,
    Impossible,
    RoundBudget,
}
pub struct Move {
    pub command: usize,
    pub out: usize,
    pub weight: u64,
    pub next: Cursor,
    pub receipt: u64,
}
impl Machine {
    /// Compile the least finite history-dependent lift. Inverse is partial
    /// on the implemented transition image. Global proof cap n! R^n, see report.
    /// RoundBudget is inconclusive. This method never expands the copies.
    pub fn lift(&self, alphabet: u64, budget: usize) -> Result<Lift<'_>, Failure> {
        if self.mode != Mode::Live {
            return Err(Failure::NoController);
        }
        if alphabet == 0 {
            return Err(Failure::ZeroAlphabet);
        }
        let n = self.size();
        let one = BigUint::from(1u8);
        let radix = BigUint::from(alphabet);
        let mut copies = vec![one.clone(); n];
        let cap = (1..=n).fold(one.clone(), |b, i| b * i * &radix);
        for round in 1..=budget {
            let mut next = copies.clone();
            for (&(_, _, t), sources) in &self.back {
                let sum: BigUint = sources.iter().map(|&s| &copies[s]).sum();
                let required = (sum + (&radix - &one)) / &radix;
                if required > cap {
                    return Err(Failure::Impossible);
                }
                if required > next[t] {
                    next[t] = required
                }
            }
            if copies == next {
                let mut offsets = BTreeMap::new();
                let mut ends = BTreeMap::new();
                for (&(a, slot, t), sources) in &self.back {
                    let mut at = BigUint::default();
                    let mut intervals = vec![];
                    for &s in sources {
                        offsets.insert((a, slot, s), at.clone());
                        at += &copies[s];
                        intervals.push((at.clone(), s));
                    }
                    ends.insert((a, slot, t), intervals);
                }
                return Ok(Lift {
                    machine: self,
                    copies,
                    radix,
                    offsets,
                    ends,
                    rounds: round,
                });
            }
            copies = next
        }
        Err(Failure::RoundBudget)
    }
}
impl Lift<'_> {
    pub fn copies(&self) -> &[BigUint] {
        &self.copies
    }
    pub fn start(&self, raw: usize) -> Option<Cursor> {
        Some(Cursor {
            block: *self.machine.codes().get(raw)?,
            copy: BigUint::default(),
        })
    }
    pub fn offset_bits(&self) -> u64 {
        self.offsets.values().map(BigUint::bits).sum::<u64>()
            + self
                .ends
                .values()
                .flatten()
                .map(|(n, _)| n.bits())
                .sum::<u64>()
            + self.copies.iter().map(BigUint::bits).sum::<u64>()
    }
    pub fn dispatch(&self, s: &Cursor, a: usize, slot: usize) -> Option<Move> {
        if &s.copy >= self.copies.get(s.block)? {
            return None;
        }
        let w = self.machine.dispatch(s.block, a, slot)?;
        let k = self.offsets.get(&(a, slot, s.block))? + &s.copy;
        Some(Move {
            command: w.command,
            out: w.out,
            weight: w.weight,
            next: Cursor {
                block: w.target,
                copy: &k / &self.radix,
            },
            receipt: (k % &self.radix).try_into().ok()?,
        })
    }
    pub fn undo(&self, t: &Cursor, a: usize, slot: usize, d: u64) -> Option<Cursor> {
        if &t.copy >= self.copies.get(t.block)? || BigUint::from(d) >= self.radix {
            return None;
        }
        let k = &t.copy * &self.radix + d;
        let group = self.ends.get(&(a, slot, t.block))?;
        let j = group.partition_point(|(end, _)| *end <= k);
        let block = group.get(j)?.1;
        let copy = k - self.offsets.get(&(a, slot, block))?;
        Some(Cursor { block, copy })
    }
}
