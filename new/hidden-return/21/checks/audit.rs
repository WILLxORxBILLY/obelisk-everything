use std::collections::{BTreeSet as Set, VecDeque};
fn lin(m: &[u16], x: u16) -> u16 {
    m.iter()
        .enumerate()
        .fold(0, |y, (i, v)| if x >> i & 1 == 1 { y ^ v } else { y })
}
const B: [u16; 8] = [22, 41, 73, 134, 97, 146, 148, 104];
fn dot(x: u16, y: u16) -> u16 {
    ((lin(&B, x) & y).count_ones() & 1) as u16
}
fn mul(x: u16, y: u16) -> u16 {
    let mut p = x ^ y;
    for (i, t) in B.iter().enumerate() {
        if x >> i & 1 == 1 {
            p ^= (((y & ((t & ((1 << i) - 1)) | 1 << i)).count_ones() & 1) as u16) << 8
        }
    }
    p
}
fn turn(x: u16, y: u16) -> u16 {
    if dot(x, y) == 1 {
        mul(x, y)
    } else {
        x
    }
}
fn pulse(x: u16, z: u16) -> u16 {
    turn(turn(x, mul(z, 100)), z)
}
fn main() {
    let m = [63, 94, 97, 104, 134, 176, 185, 209, 216, 238];
    let mut g = Set::from([64]);
    let mut queue = VecDeque::from([64]);
    let mut links = 0;
    while let Some(x) = queue.pop_front() {
        for z in m {
            let y = pulse(x, z);
            assert_eq!(pulse(y, z), x ^ 256);
            assert_eq!(dot(x, z) + dot(x, z ^ 100), 1);
            if g.insert(y) {
                queue.push_back(y);
            }
            for w in m {
                let a = pulse(y, w);
                let b = pulse(pulse(x, w), z);
                assert_eq!(a ^ b, dot(z, w) << 8);
                links += usize::from(dot(z, w));
            }
        }
    }
    assert_eq!((g.len(), links), (32, 1920));
    println!(
        "{} witness states, {} ordered negative exchanges across all states",
        g.len(),
        links
    );
    for x in 0..64u16 {
        let a = |i: usize, v: u16| v ^ (((x >> i) & 1) << 8);
        let (p, q, s, r, t) = (a(0, 27), a(1, 91), a(2, 58), a(3, 134), a(4, 226));
        let c = mul(p, q);
        let rb = mul(c, s ^ 256);
        assert_eq!(mul(rb, s), c);
        let temp = turn(s, q);
        assert_eq!(turn(p, temp), rb);
        assert_eq!(turn(q, temp), s);
        assert_eq!(turn(temp, s), q);
        assert_eq!(dot(rb, temp), 1);
        assert_eq!(dot(p, s), 0);
        for (u, v, sign) in [(q, s, 0), (s, q, 256)] {
            let mut y = c;
            for w in [u, v] {
                let rotated = turn(turn(w, r), t);
                assert_eq!(dot(w, y) + dot(rotated, y), 1);
                y = turn(turn(y, w), rotated);
            }
            assert_eq!(y, mul(mul(mul(p, s), r), t) ^ 256 ^ sign);
        }
    }
    for (rows, order) in [([51, 217, 167, 193, 223], 25), ([23, 33, 213, 175, 76], 19)] {
        let mut reports = Set::new();
        for i in 0..14 {
            let flip = if i == 13 { 0 } else { 1u16 << i };
            let code = rows.iter().enumerate().fold(0, |a, (j, r)| {
                a | ((((r | (256u16 << j)) & flip).count_ones() & 1) << j)
            });
            assert!(reports.insert(code));
            assert!(reports.insert(code ^ order));
        }
        assert_eq!(reports.len(), 28);
    }
    println!("28 distinct order and fault syndromes on each stock");
    let d = [32, 16, 8, 52, 10, 9];
    let a = [96, 80, 136, 308, 522, 521, 68, 131, 304, 651];
    let r = [1, 2, 4, 8, 16, 32, 640, 256, 128, 320];
    let src = std::fs::read_to_string("../19/source/packet.csv").unwrap();
    let input: Vec<u16> = src
        .lines()
        .map(|l| l.split(',').collect::<Vec<_>>())
        .filter(|t| t[0] == "286")
        .map(|t| t[8].parse().unwrap())
        .collect();
    assert_eq!(input.len(), 512);
    // abstract generators i,j with exponents (m,n,k) in i^m j^n (-1)^k
    let mut seen = Set::new();
    let mut q = VecDeque::new();
    for u in input {
        q.push_back((u % 64, u % 64, u, 0u16, 0u16, 0u16, 0u16, 0u16));
    }
    let mut count = [Set::new(), Set::new(), Set::new(), Set::new()];
    while let Some(next) = q.pop_front() {
        if !seen.insert(next) {
            continue;
        }
        let (x, y, u, p, t, i, j, k) = next;
        let role = p + 2 * (t & 1);
        let live = role + 4 * i + 8 * j;
        let lit = live + 16 * k;
        for (s, val) in count.iter_mut().zip([role, live, lit, lit + 32 * (t >> 1)]) {
            s.insert((x, y, u, val));
        }
        let (z, b, c) = (lin(&a, x), lin(&d, y), lin(&B, u));
        q.push_back((lin(&a, lin(&r, x)), b, c, p ^ 1, t, i, j, k));
        q.push_back((z, b, c, p, (t + 1) % 4, i ^ 1, j, k ^ i ^ j));
        q.push_back((z, b, c, p, (t + 1) % 4, i, j ^ 1, k ^ j));
    }
    let totals = count.map(|s| s.len());
    assert_eq!(totals, [7956, 15912, 31824, 63648]);
    println!("Independent closure {:?}", totals);
}
