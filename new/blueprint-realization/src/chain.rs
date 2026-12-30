//! Supplied finite schedules with stage observable. Each row is a history.
//! The table is consumed at compile time. Execution uses one local state,
//! the program counter, and a stack of bounded receipts for undo.
use std::collections::BTreeMap;

#[derive(Debug, Clone, Copy, PartialEq, Eq, PartialOrd, Ord)]
pub struct Label {
    pub visible: usize,
    // For a scheduled stage this is the required actuator command.
    // None is disabled and legal only at the terminal stage.
    pub command: Option<usize>,
}
#[derive(Debug, Clone, PartialEq, Eq)]
struct Node {
    label: Label,
    forward: Option<(usize, usize)>, // local target and receipt
    back: Vec<usize>,                // previous class indexed by receipt
}

#[derive(Debug)]
pub struct Chain {
    stages: Vec<Vec<Node>>,
    entry: Vec<usize>,
}
#[derive(Debug)]
pub struct Run<'a> {
    chain: &'a Chain,
    at: usize,
    state: usize,
    stack: Vec<usize>,
}

impl Chain {
    /// Every possible start is represented by one row, all the same length.
    /// No hidden future input is available during compilation or replay.
    pub fn compile(rows: &[Vec<Label>], alphabet: usize) -> Option<Self> {
        let n = rows.len();
        let depth = rows.first()?.len();
        if alphabet == 0
            || depth == 0
            || rows.iter().any(|row| {
                row.len() != depth
                    || row
                        .iter()
                        .enumerate()
                        .any(|(t, x)| x.command.is_some() != (t + 1 < depth))
            })
        {
            return None;
        }
        // Intern suffixes from right to left, including the controller output.
        let mut suffix = vec![vec![0; n]; depth];
        for t in (0..depth).rev() {
            let mut ids = BTreeMap::new();
            for (x, row) in rows.iter().enumerate() {
                let next = if t + 1 < depth { suffix[t + 1][x] } else { 0 };
                let i = ids.len();
                suffix[t][x] = *ids.entry((row[t], next)).or_insert(i);
            }
        }
        let mut rep = vec![];
        for (x, &i) in suffix[0].iter().enumerate() {
            if i == rep.len() {
                rep.push(x);
            }
        }
        let layer = rep
            .iter()
            .map(|&x| Node {
                label: rows[x][0],
                forward: None,
                back: vec![],
            })
            .collect();
        let mut stages: Vec<Vec<Node>> = vec![layer];
        for t in 1..depth {
            let mut groups: BTreeMap<usize, Vec<usize>> = BTreeMap::new();
            for (s, &x) in rep.iter().enumerate() {
                groups.entry(suffix[t][x]).or_default().push(s);
            }
            let mut dest = vec![];
            let mut reps = vec![];
            for origins in groups.values() {
                for chunk in origins.chunks(alphabet) {
                    let x = rep[chunk[0]];
                    for (d, &src) in chunk.iter().enumerate() {
                        stages[t - 1][src].forward = Some((dest.len(), d));
                    }
                    dest.push(Node {
                        label: rows[x][t],
                        forward: None,
                        back: chunk.to_vec(),
                    });
                    reps.push(x);
                }
            }
            rep = reps;
            stages.push(dest);
        }
        Some(Self {
            stages,
            entry: suffix.remove(0),
        })
    }
    pub fn widths(&self) -> Vec<usize> {
        self.stages.iter().map(Vec::len).collect()
    }
    pub fn start(&self, origin: usize) -> Option<Run<'_>> {
        Some(Run {
            chain: self,
            at: 0,
            state: *self.entry.get(origin)?,
            stack: vec![],
        })
    }
}
impl Run<'_> {
    fn node(&self) -> &Node {
        &self.chain.stages[self.at][self.state]
    }
    pub fn label(&self) -> Label {
        self.node().label
    }
    pub fn state(&self) -> (usize, usize) {
        (self.at, self.state)
    }
    /// Return the prescribed command and append its reversal receipt.
    pub fn dispatch(&mut self) -> Option<usize> {
        let label = self.node().label.command?;
        let (dest, d) = self.node().forward?;
        self.stack.push(d);
        self.state = dest;
        self.at += 1;
        Some(label)
    }
    pub fn undo(&mut self) -> Option<()> {
        let d = *self.stack.last()?;
        let prev = *self.node().back.get(d)?;
        self.stack.pop();
        self.state = prev;
        self.at -= 1;
        Some(())
    }
}
