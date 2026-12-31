//! Independent bridge on the attained pointed image of Origin 21.
//! The directed shears are a comparison in Rust, never a new .obl word.
//! Adjacent-bit labels here permute the two halves of Origin's chart:
//! bit 2j moves to j, bit 2j+1 to j+d/2. The full bank is relabelled too.
//! A column is indexed by the bank rows (1..63). Its *column name* need
//! not accompany the readings, but it must be the actual successful column.
//!
//! Additional access lemma for an unmarked table. Assume all labelled rows
//! and columns of an attained X(3) are readable. In K every row sums to 156.
//! A leaf leaves exactly one such row, independent of which successful x
//! was used. In a proper join, the last leaf already increased the ultimate
//! target row y because its actor hits y. Every subsequent join pivots on y.
//! The last shear leaves that row while adding at least 36 copies of it to
//! every other row. Thus the unique minimum row sum exceeds 156 and names y.
//! Modulo two the columns are precisely the comparison profiles of a
//! permutation (the product of the total leaf transvections). Exactly one
//! column has profile y. Its index is the actual x. Unmarked K and single
//! leaves remain ambiguous. This is full table access, not an endpoint probe.
//!
//! Each initial entry is at most 3. Products grow by factors at most 10 per
//! leaf and 55 per join, giving 3*10^10*55^9 for ten calls. The tests reach
//! 87 bits, so a common unsigned width for readings needs all 87 bits.
//! Even malformed inverse trials use at most 54 times that bound, and sums
//! use at most 63 times it. All intermediate arithmetic fits u128.

use tree10::{codec, Net};

const BASE: [usize; 12] = [0, 1, 2, 3, 5, 10, 24, 66, 198, 627, 2057, 6919];
const BOUND: u128 = 3 * 10u128.pow(10) * 55u128.pow(9);

fn partner(x: u8) -> u8 {
    ((x & 0x15) << 1) | ((x & 0x2a) >> 1)
}
fn hit(x: u8, a: u8) -> bool {
    (partner(x) & a).count_ones() % 2 == 1
}
fn k(i: u8, j: u8) -> u128 {
    if i == j {
        0
    } else {
        2 + u128::from(hit(i, j))
    }
}
fn bank(x: u8, size: u8) -> Vec<u128> {
    (1..=size).map(|i| k(i, x)).collect()
}

#[derive(Debug, Clone, PartialEq, Eq)]
enum Node {
    Empty,
    Leaf(u8),
    Pair(Box<Node>, Box<Node>),
}
use Node::{Empty, Leaf, Pair};

fn ways(n: usize) -> usize {
    BASE[n + 1] - BASE[n]
}
fn rank(i: usize, left: usize, j: usize, right: usize) -> usize {
    let n = i + j;
    BASE[n]
        + (1..i).map(|t| ways(t) * ways(n - t)).sum::<usize>()
        + (left - BASE[i]) * ways(j)
        + right
        - BASE[j]
}

fn children(tag: usize, n: usize) -> (usize, usize, usize) {
    let mut z = tag - BASE[n];
    for (i, &begin) in BASE.iter().enumerate().take(n).skip(1) {
        let j = n - i;
        if z < ways(i) * ways(j) {
            return (i, begin + z / ways(j), BASE[j] + z % ways(j));
        }
        z -= ways(i) * ways(j);
    }
    unreachable!()
}

fn word_tree(tag: usize, w: &[u8]) -> Node {
    match w {
        [] => Empty,
        [a] => Leaf(*a),
        _ => {
            let (i, l, r) = children(tag, w.len());
            Pair(
                Box::new(word_tree(l, &w[..i])),
                Box::new(word_tree(r, &w[i..])),
            )
        }
    }
}

fn omit(x: u8, a: u8) -> u8 {
    let low = (1u8 << partner(x).trailing_zeros()) - 1;
    (a & low) | ((a >> 1) & !low)
}
fn insert(x: u8, d: u8) -> u8 {
    let p = 1u8 << partner(x).trailing_zeros();
    let a = (d & (p - 1)) | ((d & !(p - 1)) << 1);
    if hit(x, a) {
        a
    } else {
        a | p
    }
}

fn packet(x: u8, tree: &Node) -> Option<u128> {
    fn write(y: &mut u8, t: &Node, code: &mut u128, pos: &mut usize) -> Option<(usize, usize)> {
        match t {
            Empty => Some((0, 0)),
            Leaf(a) => {
                if *pos >= 10 || !hit(*y, *a) {
                    return None;
                }
                *code |= u128::from(omit(*y, *a)) << (6 + 5 * *pos);
                *y ^= *a;
                *pos += 1;
                Some((1, 1))
            }
            Pair(l, r) => {
                let (i, u) = write(y, l, code, pos)?;
                let (j, v) = write(y, r, code, pos)?;
                if i == 0 || j == 0 {
                    return None;
                }
                Some((i + j, rank(i, u, j, v)))
            }
        }
    }
    let mut code = x as u128;
    let mut y = x;
    let (_, tag) = write(&mut y, tree, &mut code, &mut 0)?;
    Some(code | ((tag as u128) << 56))
}
fn unpack(code: u128) -> Option<(u8, Node)> {
    let x = (code & 63) as u8;
    if x == 0 || code >> 69 != 0 {
        return None;
    }
    let tag = (code >> 56) as usize;
    let n = (0..=10).find(|&i| tag < BASE[i + 1])?;
    let mut z = (code & ((1 << 56) - 1)) >> 6;
    let mut y = x;
    let mut w = vec![];
    for _ in 0..n {
        let a = insert(y, (z & 31) as u8);
        z >>= 5;
        w.push(a);
        y ^= a;
    }
    (z == 0).then(|| (x, word_tree(tag, &w)))
}

// Events are local scratch of this test conversion. They do not cross a port.
fn events(t: &Node, y: &mut u8, stream: &mut Vec<(u8, bool)>) {
    match t {
        Empty => {}
        Leaf(a) => {
            assert!(hit(*y, *a));
            *y ^= *a;
            stream.push((*a, false));
        }
        Pair(l, r) => {
            events(l, y, stream);
            events(r, y, stream);
            stream.push((*y, true));
        }
    }
}
fn apply(h: &mut [u128], stream: &[(u8, bool)], t: u128) {
    for &(a, join) in stream {
        let c = if join { t * t * (t - 1) } else { t };
        let v = h[a as usize - 1];
        for (i, p) in h.iter_mut().enumerate() {
            *p += c * k(i as u8 + 1, a) * v;
            assert!(*p <= BOUND);
        }
    }
}
fn column(x: u8, tree: &Node, size: u8, t: u128) -> Vec<u128> {
    let mut stream = vec![];
    let mut y = x;
    events(tree, &mut y, &mut stream);
    let mut h = bank(x, size);
    apply(&mut h, &stream, t);
    h
}

/// Rank-six pointed packet -> normalized actual column X(3)[:,x].
pub fn packet_to_column(code: u128) -> Option<Vec<u128>> {
    let (x, t) = unpack(code)?;
    Some(column(x, &t, 63, 3))
}

fn minimum(h: &[u128]) -> Option<(u8, u128)> {
    let m = *h.iter().min()?;
    let mut indices = h.iter().enumerate().filter(|&(_, p)| *p == m);
    let a = indices.next()?.0 as u8 + 1;
    indices.next().is_none().then_some((a, m))
}
fn points_to(h: &[u128], a: u8) -> bool {
    h.iter()
        .enumerate()
        .all(|(i, x)| (x & 1 == 1) == hit(i as u8 + 1, a))
}
fn peel(h: &mut [u128], fuel: &mut usize) -> Option<Node> {
    *fuel = fuel.checked_sub(1)?;
    let (a, m) = minimum(h)?;
    if m == 0 {
        return None;
    }
    let join = m % 2 == 0;
    if join && !points_to(h, a) {
        return None;
    }
    let c = if join { 18 } else { 3 };
    for (i, p) in h.iter_mut().enumerate() {
        *p = p.checked_sub(c * k(i as u8 + 1, a) * m)?;
    }
    if !join {
        return Some(Leaf(a));
    }
    let right = peel(h, fuel)?;
    let left = peel(h, fuel)?;
    Some(Pair(Box::new(left), Box::new(right)))
}

/// No duration, root cut or x is passed. The unique base zero recovers x.
/// Re-encoding rejects spurious shears, incorrect endpoint pivots and malformed trees.
pub fn column_to_packet(input: &[u128]) -> Option<u128> {
    if !matches!(input.len(), 3 | 15 | 63) || input.iter().any(|&v| v > BOUND) {
        return None;
    }
    let mut h = input.to_vec();
    let t = if minimum(&h)?.1 == 0 {
        Empty
    } else {
        peel(&mut h, &mut 19)?
    };
    let (x, m) = minimum(&h)?;
    if m != 0 || h != bank(x, input.len() as u8) {
        return None;
    }
    let code = packet(x, &t)?;
    (column(x, &t, input.len() as u8, 3) == input).then_some(code)
}

// Access test. A full relation is a list of columns indexed by *all* inputs.
// Guarded evaluation chooses the events once, then algebra moves the other
// columns even if those starts would miss a hit. An actual leaf table is
// independent of its start. A joined table, in contrast, reveals its final
// target from its minimum row sum. This extra decoder uses all columns.
fn table(x: u8, tree: &Node) -> Vec<Vec<u128>> {
    relation(x, tree, 63)
}
fn relation(x: u8, tree: &Node, size: u8) -> Vec<Vec<u128>> {
    let mut y = x;
    let mut v = vec![];
    events(tree, &mut y, &mut v);
    (1..=size)
        .map(|i| {
            let mut h = bank(i, size);
            apply(&mut h, &v, 3);
            h
        })
        .collect()
}
/// On the attained image, recover the packet even without a marked column
/// if the root is a join. Never identify a generated target as an input pin.
pub fn unmarked_join(cols: &[Vec<u128>]) -> Option<u128> {
    let size = cols.len();
    if !matches!(size, 3 | 15 | 63)
        || cols
            .iter()
            .any(|h| h.len() != size || h.iter().any(|&p| p > BOUND))
    {
        return None;
    }
    let sums: Vec<u128> = (0..size)
        .map(|row| cols.iter().map(|h| h[row]).sum())
        .collect();
    let (y, v) = minimum(&sums)?;
    // A leaf leaves one row at its original sum. In a join the last leaf
    // already increased row y, since its actor hits the resulting target.
    if v <= bank(1, size as u8).iter().sum() {
        return None;
    }
    // Parity columns carry the permutation induced by the total linear turns.
    let mut matching = cols.iter().enumerate().filter(|(_, h)| points_to(h, y));
    let (i, h) = matching.next()?;
    if matching.next().is_some() {
        return None;
    }
    let code = column_to_packet(h)?;
    let (x, t) = unpack(code)?;
    (matches!(t, Pair(..)) && x as usize == i + 1 && relation(x, &t, size as u8) == cols)
        .then_some(code)
}

#[test]
fn planes_and_access() {
    let mut plane = 0;
    for x in 1u8..=3 {
        for a in 1u8..=3 {
            if !hit(x, a) {
                continue;
            }
            assert_eq!(unmarked_join(&relation(x, &Leaf(a), 3)), None);
            for b in 1u8..=3 {
                if !hit(x ^ a, b) {
                    continue;
                }
                let pair = word_tree(2, &[a, b]);
                let cols = relation(x, &pair, 3);
                assert!(cols.iter().flatten().all(|&v| v > 0));
                assert_eq!(unmarked_join(&cols), packet(x, &pair));
                plane += 1;
                for c in 1u8..=3 {
                    if !hit(x ^ a ^ b, c) {
                        continue;
                    }
                    for tag in [3, 4] {
                        let t = word_tree(tag, &[a, b, c]);
                        let cols = relation(x, &t, 3);
                        assert!(cols.iter().flatten().all(|&v| v > 0));
                        assert_eq!(unmarked_join(&cols), packet(x, &t));
                        plane += 1;
                    }
                }
            }
        }
    }
    assert_eq!(plane, 60);
    println!(
        "Unmarked X(3) recovered the actual start and tree on 12 plane pairs and 48 plane triples"
    );

    assert_eq!(BOUND.ilog2() + 1, 87);
    let w = [1, 1, 1];
    let (l, r) = (word_tree(4, &w), word_tree(3, &w));
    assert_eq!(column(2, &l, 3, 3), [1582095, 1605501, 29244]);
    assert_eq!(column(2, &r, 3, 3), [9075, 9153, 84]);
    assert_eq!(column(2, &l, 63, 1), column(2, &r, 63, 1));
    assert_eq!(table(2, &Leaf(1)), table(3, &Leaf(1)));
    assert_eq!(table(2, &Empty), table(3, &Empty));
    assert_ne!(column(2, &Leaf(1), 63, 3), column(3, &Leaf(1), 63, 3));
    assert_eq!(unmarked_join(&table(2, &Leaf(1))), None);
    assert_eq!(unmarked_join(&table(2, &Empty)), None);
    for (t, expected) in [
        (&l, [[2919, 54, 2973], [3, 27, 30]]),
        (&r, [[3, 27, 30], [2919, 2973, 54]]),
    ] {
        let h = column(2, t, 63, 3);
        assert_eq!(&h[..3], column(2, t, 3, 3));
        let code = column_to_packet(&h).unwrap();
        assert_eq!(Some(code), packet(2, t));
        assert_eq!(Some(code), unmarked_join(&table(2, t)));
        let Pair(a, b) = t else { unreachable!() };
        let mut mid = 2;
        events(a, &mut mid, &mut vec![]);
        assert_eq!(column(2, a, 3, 3), expected[0]);
        assert_eq!(column(mid, b, 3, 3), expected[1]);
    }
    for x in 1..64 {
        let h = column(x, &Empty, 63, 3);
        assert_eq!(column_to_packet(&h), Some(x.into()));
    }
    assert_eq!(column_to_packet(&[0; 63]), None);
    assert_eq!(column_to_packet(&[u128::MAX; 63]), None);
    let mut bad = column(2, &l, 63, 3);
    bad[54] += 2;
    assert_eq!(column_to_packet(&bad), None);
    println!("Origin 21 exact plane triples and children, t=1 collapse, unmarked root tests, 87-bit upper bound per reading");
}

// Bit-sliced evaluation of the Rust-emitted native gate graph. Registers are
// 69-bit numbers throughout. No decoded tree is a wire entering either graph.
fn send(g: &Net, z: &[u128], v: Option<&[u128]>) -> Vec<u64> {
    let mut pins = vec![u64::MAX]; // pointed contract
    for data in [Some(z), v].into_iter().flatten() {
        pins.extend((0..69).map(|j| {
            data.iter()
                .enumerate()
                .fold(0u64, |bits, (i, x)| bits | (((x >> j) & 1) as u64) << i)
        }));
    }
    g.eval(&pins)
}
fn read(w: &[u64], lane: usize) -> u128 {
    w[..69]
        .iter()
        .enumerate()
        .fold(0, |a, (i, x)| a | (((x >> lane) & 1) as u128) << i)
}
fn check_gates(split: &Net, join: &Net, rows: &[(u128, u128, u128)]) {
    for batch in rows.chunks(64) {
        let input: Vec<_> = batch.iter().map(|e| e.0).collect();
        let out = send(split, &input, None);
        let mut left = vec![];
        let mut right = vec![];
        for (i, &(_, a, b)) in batch.iter().enumerate() {
            assert_eq!(out[0] >> i & 1, 1);
            let p = read(&out[1..], i);
            let q = read(&out[70..], i);
            assert_eq!((p, q), (a, b));
            left.push(p);
            right.push(q);
        }
        let result = send(join, &left, Some(&right));
        for (i, &(code, _, _)) in batch.iter().enumerate() {
            assert_eq!(result[0] >> i & 1, 1);
            assert_eq!(read(&result[1..], i), code);
        }
    }
}

#[test]
fn both_translations_commute_at_rank_six() {
    let (split, join) = (codec::split(), codec::join());
    let mut maximum = 0;
    let mut total = 0;
    let mut tens = 0;
    // First two actual Report 09 examples, both with the sole start 1.
    for (x, word) in [
        (2, &[1u8, 1, 1][..]),
        (1, &[38, 38, 38, 38, 38, 47, 44, 52, 43, 63][..]),
        (1, &[47, 62, 62, 62, 57, 44, 39, 58, 49, 45][..]),
    ] {
        let mut cases = vec![];
        for tag in 2..BASE[word.len() + 1] {
            let n = (2..=word.len()).find(|&i| tag < BASE[i + 1]).unwrap();
            let t = word_tree(tag, &word[..n]);
            let h = column(x, &t, 63, 3);
            maximum = maximum.max(*h.iter().max().unwrap());
            let code = column_to_packet(&h).unwrap();
            assert_eq!(packet(x, &t), Some(code));
            assert_eq!(code >> 56, tag as u128);
            assert_eq!(packet_to_column(code), Some(h));
            if tag == BASE[n] || tag == BASE[n + 1] - 1 {
                let cols = table(x, &t);
                assert!(cols.iter().flatten().all(|&v| v > 0));
                assert_eq!(unmarked_join(&cols), Some(code));
            }
            let Pair(left, right) = t else { unreachable!() };
            let mut mid = x;
            events(&left, &mut mid, &mut vec![]);
            let a = column_to_packet(&column(x, &left, 63, 3)).unwrap();
            let b = column_to_packet(&column(mid, &right, 63, 3)).unwrap();
            cases.push((code, a, b));
            tens += usize::from(n == 10);
        }
        check_gates(&split, &join, &cases);
        total += cases.len();
    }
    assert_eq!(tens, 9724);
    assert_eq!(total, 13837);
    let bits = maximum.ilog2() + 1;
    println!("{total} pointed gate splits/rejoins via t=3, {tens} at ten leaves. Peak actual-column reading {maximum} ({bits} bits).");
}
