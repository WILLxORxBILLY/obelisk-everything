//! Finite oracle for the reconstruction in FOUR.md.
use blueprint::{Force, Independent};
use std::collections::{HashMap, HashSet, VecDeque};

type Word = [usize; 4];
type Set = [bool; 256];
type Counts = [u64; 256];
type Table = Vec<Vec<usize>>;
type Graph = Vec<Vec<(usize, usize)>>;

fn word(n: usize) -> Word {
    [n / 27, n / 9 % 3, n / 3 % 3, n % 3]
}

fn frame(w: Word) -> usize {
    let mut f = 0;
    let mut b = 0;
    for i in 1..4 {
        b ^= usize::from(w[i] == w[i - 1]);
        f |= (3 * b) << (2 * i);
    }
    f
}

// The local permutation sending x to y with sign s is t -> s*t + y - s*x
// modulo three. Between successive permutations a sign change costs one
// transposition, a nonzero translation costs two. Ends are the identity.
fn nearest(x: Word, y: Word) -> Vec<usize> {
    let mut result = vec![];
    for mask in 0..256 {
        let (mut sign, mut bias, mut cost) = (1, 0, 0);
        for i in 0..=8 {
            let s = 1 + ((mask >> i) & 1);
            let t = if i == 8 {
                0
            } else {
                (y[i / 2] + 6 - s * x[i / 2]) % 3
            };
            cost += if s != sign {
                1
            } else if t != bias {
                2
            } else {
                0
            };
            (sign, bias) = (s, t);
        }
        if cost == 2 {
            result.push(mask ^ frame(x) ^ frame(y));
        }
    }
    result.sort_unstable();
    result
}

#[derive(Clone, Debug, PartialEq, Eq)]
struct Action {
    shift: usize,
    intervals: Vec<(usize, usize)>,
}

fn bits(l: usize, r: usize) -> usize {
    (1 << r) - (1 << l)
}

impl Action {
    fn from_words(x: Word, y: Word) -> Self {
        let a = (0..4).find(|&i| x[i] != y[i]).unwrap();
        let b = (0..4).rfind(|&i| x[i] != y[i]).unwrap() + 1;
        let untouched = 3 - x[a] - y[a];
        let (mut l, mut r) = (a, b);
        while l > 0 && x[l - 1] == untouched {
            l -= 1;
        }
        while r < 4 && x[r] == untouched {
            r += 1;
        }
        // A leftward extension is a suffix. Complement it within its bank
        // by absorbing that entire bank into the fixed shift.
        let shift = frame(x) ^ frame(y) ^ bits(2 * l, 2 * b);
        let intervals = [(2 * l, 2 * a), (2 * b, 2 * r)]
            .into_iter()
            .filter(|&(i, j)| i < j)
            .collect();
        Self { shift, intervals }
    }
    fn displacements(&self) -> Vec<usize> {
        let mut v = vec![self.shift];
        for &(l, r) in &self.intervals {
            v = v
                .into_iter()
                .flat_map(|x| (l..=r).map(move |j| x ^ bits(l, j)))
                .collect();
        }
        v.sort_unstable();
        v
    }
    fn update(&self, bank: &mut Independent) {
        for i in 0..8 {
            if self.shift >> i & 1 != 0 {
                bank.flip(i);
            }
        }
        for &(l, r) in &self.intervals {
            bank.prefix(l, r);
        }
    }
}

fn exchanges() -> (Graph, Vec<Action>, Vec<Vec<usize>>) {
    let mut graph = vec![vec![]; 81];
    let mut actions = vec![];
    let mut shifts = vec![];
    let mut bins = [0; 16];
    for x in 0..81 {
        for y in x + 1..81 {
            let v = nearest(word(x), word(y));
            let link = blueprint::Exchange::between(&word(x), &word(y));
            assert_eq!(link.is_some(), !v.is_empty());
            if v.is_empty() {
                continue;
            }
            let link = link.unwrap();
            let mut choices: Vec<usize> = (0..link.choices())
                .map(|k| {
                    link.mask(k)
                        .unwrap()
                        .into_iter()
                        .fold(0, |b, i| b ^ (1 << i))
                })
                .collect();
            choices.sort_unstable();
            assert_eq!(choices, v);
            assert!(link.mask(v.len()).is_none());
            bins[v.len()] += 1;
            let action = Action::from_words(word(x), word(y));
            assert_eq!(v, action.displacements());
            let id = shifts.iter().position(|w| *w == v).unwrap_or_else(|| {
                shifts.push(v);
                actions.push(action.clone());
                shifts.len() - 1
            });
            assert_eq!(action, actions[id]);
            graph[x].push((y, id));
            graph[y].push((x, id));
        }
    }
    assert_eq!(bins, [0, 402, 0, 180, 0, 36, 0, 6, 0, 18, 0, 0, 0, 0, 0, 6]);
    assert_eq!(actions.len(), 21);
    println!(
        "{} words, {} pairs x 256 matchings, {} links, {} normalized actions",
        graph.len(),
        graph.len() * (graph.len() - 1) / 2,
        bins.iter().sum::<usize>(),
        actions.len()
    );
    println!(
        "one-sector choices -> undirected links {:?}",
        bins.iter()
            .enumerate()
            .filter(|(_, &n)| n > 0)
            .collect::<Vec<_>>()
    );
    (graph, actions, shifts)
}

// Construct both finite tables directly from the microscopic choices.
fn closure(shifts: &[Vec<usize>], odd: bool) -> (Vec<Set>, Table) {
    let mut start = [false; 256];
    start[0] = true;
    let mut ids = HashMap::from([(start, 0)]);
    let mut records = vec![start];
    let mut table = vec![];
    while table.len() < records.len() {
        let current = records[table.len()];
        let mut row = vec![];
        for v in shifts {
            let mut next = [false; 256];
            for (i, &present) in current.iter().enumerate() {
                if present {
                    for &j in v {
                        next[i ^ j] = !odd || !next[i ^ j];
                    }
                }
            }
            row.push(*ids.entry(next).or_insert_with(|| {
                records.push(next);
                records.len() - 1
            }));
        }
        table.push(row);
    }
    (records, table)
}

fn joint_count(s: &Table, p: &Table) -> usize {
    let mut seen = HashSet::from([(0, 0)]);
    let mut q = VecDeque::from([(0, 0)]);
    while let Some((i, j)) = q.pop_front() {
        for (&u, &v) in s[i].iter().zip(&p[j]) {
            if seen.insert((u, v)) {
                q.push_back((u, v));
            }
        }
    }
    seen.len()
}

// Every selected witness must be a legal walk from 0000 back to 0000.
// A shortest word over the normalized action alphabet may not be such a walk.
fn closed_walks(graph: &Graph, table: &Table, full: usize) -> Vec<Vec<usize>> {
    let mut prev = vec![vec![None; table.len()]; 81];
    let mut q = VecDeque::from([(0, 0, 0)]);
    let mut shortest = None;
    prev[0][0] = Some((0, 0, 0));
    let mut total = 0;
    while let Some((x, s, d)) = q.pop_front() {
        total += 1;
        if s == full && shortest.is_none() {
            shortest = Some(d);
        }
        for &(y, a) in &graph[x] {
            let t = table[s][a];
            if prev[y][t].is_none() {
                prev[y][t] = Some((x, s, a));
                q.push_back((y, t, d + 1));
            }
        }
    }
    assert_eq!(total, 129357);
    assert_eq!(shortest, Some(6));
    let mut walks = vec![];
    for s in 0..table.len() {
        let mut path = vec![];
        let mut at = (0, s);
        while at != (0, 0) {
            let (x, t, a) = prev[at.0][at.1].unwrap();
            path.push(a);
            at = (x, t);
        }
        path.reverse();
        walks.push(path);
    }
    assert_eq!(walks[full].len(), 7);
    println!(
        "{total} word/support states, shortest walks to full support {} open, {} closed",
        shortest.unwrap(),
        walks[full].len()
    );
    walks
}

#[derive(Clone, Copy, Debug)]
struct Event(usize, usize);

impl Event {
    fn reading(self) -> Vec<(usize, bool)> {
        (0..8)
            .filter(|&i| self.0 >> i & 1 != 0)
            .map(|i| (i, self.1 >> i & 1 != 0))
            .collect()
    }
    fn count(self, counts: &Counts) -> u64 {
        let mut free = 255 ^ self.0;
        let mut sum = 0;
        loop {
            sum += counts[free | self.1];
            if free == 0 {
                return sum;
            }
            free = (free - 1) & !self.0;
        }
    }
}

fn check_force(bank: &Independent, counts: &Counts, totals: &mut [usize; 4]) {
    // New fixtures. Include disjoint, overlapping and conflicting readings.
    for (condition, query) in [
        (Event(0, 0), Event(255, 85)),
        (Event(0, 0), Event(255, 170)),
        (Event(85, 85), Event(170, 0)),
        (Event(170, 170), Event(85, 0)),
        (Event(15, 0), Event(31, 0)),
        (Event(15, 0), Event(31, 1)),
    ] {
        let mut yes = false;
        let mut no = false;
        for (x, &n) in counts.iter().enumerate() {
            if n > 0 && x & condition.0 == condition.1 {
                if x & query.0 == query.1 {
                    yes = true;
                } else {
                    no = true;
                }
            }
        }
        let expected = match (yes, no) {
            (true, false) => Force::Is,
            (false, true) => Force::Isnt,
            (true, true) => Force::Both,
            (false, false) => Force::Neither,
        };
        let actual = bank.force(&condition.reading(), &query.reading());
        assert_eq!(actual, expected, "{condition:?} {query:?}");
        totals[actual as usize] += 1;
    }
}

#[test]
fn four_letter_exchange() {
    let (graph, actions, shifts) = exchanges();
    let (supports, s) = closure(&shifts, false);
    let (parities, p) = closure(&shifts, true);
    assert_eq!(supports.len(), 1597);
    let transitions = s.iter().map(Vec::len).sum::<usize>();
    assert_eq!(transitions, 33537);
    assert_eq!(parities.len(), 1024);
    let joint = joint_count(&s, &p);
    assert_eq!(joint, 12486);
    println!("{} supports, {transitions} support transitions, {} parity records, {joint} support/parity pairs", supports.len(),parities.len());
    let full = supports.iter().position(|x| *x == [true; 256]).unwrap();
    let walks = closed_walks(&graph, &s, full);
    let longest = walks.iter().map(Vec::len).max().unwrap();
    assert_eq!(longest, 11); // At most 15^11 ordered one-sector choices fit u64.
    println!(
        "{} closed witnesses from 0000, maximum length {longest}",
        walks.len()
    );

    let mut events = vec![];
    for mask in 0usize..256 {
        for value in 0..256 {
            if value & !mask == 0 {
                events.push(Event(mask, value));
            }
        }
    }
    events.sort_by_key(|e| e.0.count_ones());
    assert_eq!(events.len(), 6561);
    let readings: Vec<_> = events.iter().map(|&e| e.reading()).collect();
    let mut profiles = vec![];
    let mut force = [0; 4];
    let mut outcomes = [0usize; 3];
    let mut projected = 0;
    let mut direct = 0;
    let mut exceptions = vec![];
    for (id, path) in walks.iter().enumerate() {
        let mut counts = [0u64; 256];
        counts[0] = 1;
        let mut bank = Independent::new(8);
        let mut parity = 0;
        for &a in path {
            let mut next = [0u64; 256];
            for (i, &n) in counts.iter().enumerate() {
                for &j in &shifts[a] {
                    next[i ^ j] += n;
                }
            }
            counts = next;
            actions[a].update(&mut bank);
            parity = p[parity][a];
        }
        assert_eq!(counts.map(|n| n > 0), supports[id]);
        assert_eq!(counts.map(|n| n % 2 != 0), parities[parity]);
        let missing: Vec<_> = (0..256).filter(|&i| counts[i] == 0).collect();
        let special = missing.len() <= 1;
        if special {
            exceptions.push(missing);
        }
        let mut profile = Vec::with_capacity(events.len());
        for (&e, q) in events.iter().zip(&readings) {
            let n = e.count(&counts);
            profile.push(n != 0);
            assert_eq!(
                bank.event(q),
                (n != 0, n % 2 != 0),
                "record {id}, path {path:?}, {e:?}"
            );
            if special && e.0 != 255 {
                assert_ne!(n, 0);
            }
            direct += usize::from(e.0 == 255);
            projected += usize::from(special);
            outcomes[usize::from(n > 0) + usize::from(n % 2 != 0)] += 1;
        }
        profiles.push(profile);
        check_force(&bank, &counts, &mut force);
    }
    exceptions.sort();
    assert_eq!(exceptions, [vec![], vec![85], vec![170]]);
    assert_eq!((direct, projected), (408832, 19683));
    assert_eq!(force.iter().sum::<usize>(), 9582);
    assert!(force.iter().all(|&n| n > 0));
    let mut classes = vec![];
    for width in 1..=8 {
        let k = events.partition_point(|e| e.0.count_ones() <= width);
        let signatures: HashSet<_> = profiles.iter().map(|v| &v[..k]).collect();
        classes.push(signatures.len());
    }
    let total = outcomes.iter().sum::<usize>();
    assert_eq!(total, 10477917);
    println!("{total} event comparisons, including {direct} full readings and {projected} on the three special walks");
    println!("impossible, positive even, odd {outcomes:?}");
    println!("excluded assignments on special walks {exceptions:?}");
    println!("projection classes {classes:?}");
    println!(
        "{} Force comparisons [Is, Isnt, Both, Neither] {force:?}",
        force.iter().sum::<usize>()
    );
    assert_eq!(classes, [41, 317, 753, 1211, 1471, 1577, 1595, 1597]);
}
