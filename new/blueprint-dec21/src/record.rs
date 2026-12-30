//! A mode-indexed reduced ordered decision diagram over current hidden sites.
//! Leaves contain count and nonnegative supplied mass per full assignment.
use crate::{normalize, Force, Reading};
use num_bigint::BigUint;
use serde_json::{json, Value};
use std::collections::{BTreeMap, HashMap};

type Id = usize;
pub type Mode = u32;
pub const MAX_SITES: usize = 512; // recursive implementation limit
#[derive(Debug, Clone, Default, PartialEq, Eq, Hash)]
pub struct Total {
    pub count: BigUint,
    pub mass: BigUint,
}
impl Total {
    pub fn possible(&self) -> bool {
        self.count.bits() != 0
    }
    pub fn odd(&self) -> bool {
        self.count.bit(0)
    }
    fn add(&self, r: &Self) -> Self {
        Self {
            count: &self.count + &r.count,
            mass: &self.mass + &r.mass,
        }
    }
    fn repeat(&self, d: usize) -> Self {
        Self {
            count: &self.count << d,
            mass: &self.mass << d,
        }
    }
}
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Answer {
    pub yes: Total,
    pub no: Total,
}
impl Answer {
    pub fn force(&self) -> Force {
        Force::sides(self.yes.possible(), self.no.possible())
    }
    /// Numerator and denominator under supplied weights. Never infer a choice.
    pub fn ratio(&self) -> Option<(BigUint, BigUint)> {
        let d = &self.yes.mass + &self.no.mass;
        (d.bits() != 0).then(|| (self.yes.mass.clone(), d))
    }
}

/// One distinct alternative. Repeated indices cancel by XOR. Duplicate
/// alternatives are distinct witnesses even when their effects agree.
#[derive(Clone, Debug)]
pub struct Edge {
    pub from: Mode,
    pub to: Mode,
    pub flips: Vec<usize>,
    pub weight: BigUint,
}
impl Edge {
    pub fn new(from: Mode, to: Mode, flips: Vec<usize>, weight: u64) -> Self {
        Self {
            from,
            to,
            flips,
            weight: weight.into(),
        }
    }
    fn mask(&self, width: usize) -> Vec<bool> {
        let mut m = vec![false; width];
        for &i in &self.flips {
            m[i] ^= true;
        }
        m
    }
}

/// Only externally supplied edge indices can advance this actual state.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Actual {
    mode: Mode,
    word: Vec<bool>,
}
impl Actual {
    pub fn origin(width: usize) -> Self {
        assert!(width <= MAX_SITES);
        Self {
            mode: 0,
            word: vec![false; width],
        }
    }
    pub fn enact(&self, menu: &[Edge], choice: usize) -> Option<Self> {
        let e = menu.get(choice)?;
        if e.from != self.mode || e.flips.iter().any(|&i| i >= self.word.len()) {
            return None;
        }
        let mut word = self.word.clone();
        for &i in &e.flips {
            word[i] ^= true;
        }
        Some(Self { mode: e.to, word })
    }
    pub fn state(&self) -> (Mode, &[bool]) {
        (self.mode, &self.word)
    }
    pub fn observes(&self, q: &Reading) -> bool {
        q.iter().all(|&(i, b)| self.word.get(i) == Some(&b))
    }
}

#[derive(Clone, Debug, Hash, PartialEq, Eq)]
enum Node {
    Leaf(Total),
    Bit(usize, Id, Id),
}
impl Node {
    fn top(&self) -> usize {
        match self {
            Self::Leaf(_) => usize::MAX,
            Self::Bit(i, ..) => *i,
        }
    }
    fn children(&self, id: Id, at: usize) -> (Id, Id) {
        match self {
            Self::Bit(i, a, b) if *i == at => (*a, *b),
            _ => (id, id),
        }
    }
}
#[derive(Default)]
struct Pool {
    nodes: Vec<Node>,
    seen: HashMap<Node, Id>,
    sums: HashMap<(Id, Id), Id>,
}
impl Pool {
    fn new() -> Self {
        let mut p = Self::default();
        p.put(Node::Leaf(Total::default()));
        p
    }
    fn put(&mut self, node: Node) -> Id {
        if let Node::Bit(_, a, b) = node {
            if a == b {
                return a;
            }
        }
        *self.seen.entry(node.clone()).or_insert_with(|| {
            self.nodes.push(node);
            self.nodes.len() - 1
        })
    }
    fn add(&mut self, a: Id, b: Id) -> Id {
        if a == 0 {
            return b;
        }
        if b == 0 {
            return a;
        }
        let key = (a.min(b), a.max(b));
        if let Some(&r) = self.sums.get(&key) {
            return r;
        }
        let x = &self.nodes[a];
        let y = &self.nodes[b];
        let node = match (x, y) {
            (Node::Leaf(u), Node::Leaf(v)) => Node::Leaf(u.add(v)),
            _ => {
                let i = x.top().min(y.top());
                let (l, r) = x.children(a, i);
                let (s, t) = y.children(b, i);
                Node::Bit(i, self.add(l, s), self.add(r, t))
            }
        };
        let out = self.put(node);
        self.sums.insert(key, out);
        out
    }
}

/// Immutable checkpoint. Root order and postorder numbering are canonical.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Record {
    width: usize,
    roots: BTreeMap<Mode, Id>,
    nodes: Vec<Node>,
}

impl Record {
    pub fn origin(width: usize) -> Self {
        assert!(width <= MAX_SITES);
        let mut p = Pool::new();
        let mut root = p.put(Node::Leaf(Total {
            count: 1u32.into(),
            mass: 1u32.into(),
        }));
        for i in (0..width).rev() {
            root = p.put(Node::Bit(i, root, 0));
        }
        Self {
            width,
            roots: BTreeMap::from([(0, root)]),
            nodes: p.nodes,
        }
    }
    pub fn nodes(&self) -> usize {
        self.nodes.len()
    }
    pub fn modes(&self) -> usize {
        self.roots.len()
    }
    pub fn width(&self) -> usize {
        self.width
    }

    fn compact(width: usize, roots: BTreeMap<Mode, Id>, nodes: &[Node]) -> Self {
        fn copy(id: Id, src: &[Node], p: &mut Pool, seen: &mut HashMap<Id, Id>) -> Id {
            if let Some(&k) = seen.get(&id) {
                return k;
            }
            let n = match &src[id] {
                Node::Leaf(t) => Node::Leaf(t.clone()),
                &Node::Bit(i, l, r) => Node::Bit(i, copy(l, src, p, seen), copy(r, src, p, seen)),
            };
            let k = p.put(n);
            seen.insert(id, k);
            k
        }
        let mut p = Pool::new();
        let mut memo = HashMap::new();
        let mut new = BTreeMap::new();
        for (mode, id) in roots {
            let r = copy(id, nodes, &mut p, &mut memo);
            if r != 0 {
                new.insert(mode, r);
            }
        }
        Self {
            width,
            roots: new,
            nodes: p.nodes,
        }
    }

    /// Advance all compatible alternatives. A source with no edge dies.
    pub fn step(&self, edges: &[Edge]) -> Self {
        self.batches(edges.iter().map(|e| (e, 1)))
    }

    pub(crate) fn labels(&self) -> impl Iterator<Item = Mode> + '_ {
        self.roots.keys().copied()
    }

    // In a grouped menu the edge holds the SUM of the weights of
    // indistinguishable alternatives. Its companion is their cardinality.
    pub(crate) fn batches<'a>(&self, edges: impl Iterator<Item = (&'a Edge, usize)>) -> Self {
        let mut p = Pool::new();
        let mut dest = BTreeMap::new();
        for (e, copies) in edges {
            assert!(copies > 0);
            let mask = e.mask(self.width);
            let Some(&src) = self.roots.get(&e.from) else {
                continue;
            };
            let mut map = Vec::with_capacity(self.nodes.len());
            for node in &self.nodes {
                let v = match node {
                    Node::Leaf(t) => Node::Leaf(Total {
                        count: &t.count * copies,
                        mass: &t.mass * &e.weight,
                    }),
                    &Node::Bit(i, l, r) => {
                        let (a, b) = if mask[i] { (r, l) } else { (l, r) };
                        Node::Bit(i, map[a], map[b])
                    }
                };
                map.push(p.put(v));
            }
            let id = dest.entry(e.to).or_default();
            *id = p.add(*id, map[src]);
        }
        Self::compact(self.width, dest, &p.nodes)
    }

    pub fn translate(&self, mask: &[usize]) -> Self {
        self.step(
            &self
                .roots
                .keys()
                .map(|&m| Edge::new(m, m, mask.to_vec(), 1))
                .collect::<Vec<_>>(),
        )
    }

    /// Independent renewal on each live mode. An explicit zero is still a stop.
    pub fn prefix(&self, lo: usize, weights: &[u64]) -> Self {
        assert!(!weights.is_empty() && lo <= self.width && weights.len() - 1 <= self.width - lo);
        let edges = self
            .roots
            .keys()
            .flat_map(|&m| {
                weights
                    .iter()
                    .enumerate()
                    .map(move |(j, &w)| Edge::new(m, m, (lo..lo + j).collect(), w))
            })
            .collect::<Vec<_>>();
        self.step(&edges)
    }

    /// Persistent conjunction on *current* sites, including skipped variables.
    pub fn keep(&self, query: &Reading) -> Self {
        let Some(q) = normalize(self.width, query) else {
            return self.step(&[]);
        };
        fn visit(
            src: &[Node],
            id: Id,
            q: &Reading,
            p: &mut Pool,
            memo: &mut HashMap<(Id, usize), Id>,
        ) -> Id {
            if id == 0 {
                return 0;
            }
            let key = (id, q.len());
            if let Some(&r) = memo.get(&key) {
                return r;
            }
            let test = q.first().map_or(usize::MAX, |t| t.0);
            let i = test.min(src[id].top());
            let node = if i == usize::MAX {
                src[id].clone()
            } else {
                let (a, b) = src[id].children(id, i);
                if test == i {
                    if q[0].1 {
                        Node::Bit(i, 0, visit(src, b, &q[1..], p, memo))
                    } else {
                        Node::Bit(i, visit(src, a, &q[1..], p, memo), 0)
                    }
                } else {
                    Node::Bit(i, visit(src, a, q, p, memo), visit(src, b, q, p, memo))
                }
            };
            let r = p.put(node);
            memo.insert(key, r);
            r
        }
        let mut p = Pool::new();
        let mut memo = HashMap::new();
        let roots = self
            .roots
            .iter()
            .map(|(&m, &id)| (m, visit(&self.nodes, id, &q, &mut p, &mut memo)))
            .collect();
        Self::compact(self.width, roots, &p.nodes)
    }

    pub fn total(&self) -> Total {
        let mut sums: Vec<Total> = Vec::new();
        let top = |id: Id| self.width.min(self.nodes[id].top());
        for node in &self.nodes {
            let t = match node {
                Node::Leaf(t) => t.clone(),
                &Node::Bit(i, a, b) => sums[a]
                    .repeat(top(a) - i - 1)
                    .add(&sums[b].repeat(top(b) - i - 1)),
            };
            sums.push(t);
        }
        self.roots
            .values()
            .fold(Total::default(), |t, &id| t.add(&sums[id].repeat(top(id))))
    }
    pub fn ask(&self, q: &Reading) -> Answer {
        let all = self.total();
        let yes = self.keep(q).total();
        let no = Total {
            count: all.count - &yes.count,
            mass: all.mass - &yes.mass,
        };
        Answer { yes, no }
    }
    pub fn at(&self, mode: Mode, word: &[bool]) -> Total {
        assert_eq!(word.len(), self.width);
        let Some(&root) = self.roots.get(&mode) else {
            return Total::default();
        };
        let mut id = root;
        loop {
            match self.nodes[id] {
                Node::Leaf(ref t) => return t.clone(),
                Node::Bit(i, l, r) => id = if word[i] { r } else { l },
            }
        }
    }

    /// Schema identifies the caller's site order and mode meanings.
    pub fn save(&self, schema: &str) -> String {
        assert!(!schema.is_empty());
        let nodes: Vec<_> = self
            .nodes
            .iter()
            .map(|node| match node {
                Node::Leaf(t) => json!([t.count.to_string(), t.mass.to_string()]),
                Node::Bit(i, a, b) => json!([i, a, b]),
            })
            .collect();
        let roots: Vec<_> = self.roots.iter().map(|(m, r)| json!([m, r])).collect();
        json!(["obl-joint-v1", schema, self.width, roots, nodes]).to_string()
    }

    /// Reject noncanonical, cyclic, dangling, unordered or mismatched records.
    pub fn load(schema: &str, encoded: &str) -> Option<Self> {
        fn index(v: &Value) -> Option<usize> {
            v.as_u64()?.try_into().ok()
        }
        let v: Value = serde_json::from_str(encoded).ok()?;
        let [version, name, size, rs, ns] = v.as_array()?.as_slice() else {
            return None;
        };
        if version != "obl-joint-v1" || name != schema || schema.is_empty() {
            return None;
        }
        let width = index(size)?;
        if width > MAX_SITES {
            return None;
        }
        let mut nodes: Vec<Node> = vec![];
        for n in ns.as_array()? {
            let node = match n.as_array()?.as_slice() {
                [c, m] => {
                    let t = Total {
                        count: c.as_str()?.parse().ok()?,
                        mass: m.as_str()?.parse().ok()?,
                    };
                    if !t.possible() && t.mass.bits() != 0 {
                        return None;
                    }
                    Node::Leaf(t)
                }
                [i, l, r] => {
                    let (i, l, r) = (index(i)?, index(l)?, index(r)?);
                    if i >= width || i >= nodes.get(l)?.top() || i >= nodes.get(r)?.top() {
                        return None;
                    }
                    Node::Bit(i, l, r)
                }
                _ => return None,
            };
            nodes.push(node);
        }
        let mut roots = BTreeMap::new();
        for root in rs.as_array()? {
            let [m, id] = root.as_array()?.as_slice() else {
                return None;
            };
            let id = index(id)?;
            nodes.get(id)?;
            roots.insert(m.as_u64()?.try_into().ok()?, id);
        }
        let r = Self::compact(width, roots, &nodes);
        (r.save(schema) == encoded).then_some(r)
    }
}
