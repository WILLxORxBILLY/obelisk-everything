// Blueprint 14. No dependencies. This is a receipt encoder/decoder,
// not an issuer, capture circuit or attestation of a physical event.
use std::env;
type History = [u8; 63]; // projected net differences at labels 1..=63
type Bits = [u64; 4]; // up to 252 retained bits, low bit first
type Site = (u8, u8);

const fn product(mut x: u8, mut y: u8) -> u8 {
    let mut a = 0;
    let mut r = 0;
    while r < 6 {
        if y & 1 != 0 {
            a ^= x;
        }
        x = if x & 32 != 0 { (x << 1) ^ 0x43 } else { x << 1 };
        y >>= 1;
        r += 1;
    }
    a
}
static TABLE: [[u8; 64]; 64] = {
    let mut a = [[0u8; 64]; 64];
    let mut i = 0;
    while i < 64 {
        let mut j = 0;
        while j < 64 {
            a[i][j] = product(i as u8, j as u8);
            j += 1;
        }
        i += 1;
    }
    a
};
fn mul(x: u8, y: u8) -> u8 {
    TABLE[x as usize][y as usize]
}
fn pow(mut x: u8, mut n: usize) -> u8 {
    let mut z = 1;
    while n != 0 {
        if n & 1 != 0 {
            z = mul(z, x)
        }
        n >>= 1;
        x = mul(x, x)
    }
    z
}
fn inv(x: u8) -> u8 {
    assert!(x != 0);
    pow(x, 62)
}
fn sites(h: &History) -> Vec<Site> {
    h.iter()
        .enumerate()
        .filter(|(_, v)| **v != 0)
        .map(|(i, &v)| (i as u8 + 1, v))
        .collect()
}
fn net(records: &[Site]) -> History {
    let mut h = [0; 63];
    for &(i, y) in records {
        assert!((1..=63).contains(&i) && y < 16);
        h[i as usize - 1] ^= y;
    }
    h
}
fn samples(s: &[Site], m: usize) -> Vec<u8> {
    let mut out = vec![0; m];
    for &(i, mut y) in s {
        for z in &mut out {
            *z ^= y;
            y = mul(i, y);
        }
    }
    out
}
fn single(i: u8, y: u8) -> u16 {
    (y as u16) | ((mul(i, y) as u16) << 4)
}
fn parse_single(x: u16) -> Option<Option<Site>> {
    if x == 0 {
        return Some(None);
    }
    if x >= 1024 || x & 15 == 0 || x >> 4 == 0 {
        return None;
    }
    let y = x as u8 & 15;
    Some(Some((mul((x >> 4) as u8, inv(y)), y)))
}

// Eliminate rows over GF64. Never divide by a presumed leading moment.
fn echelon(a: &mut [Vec<u8>], n: usize) -> usize {
    let mut r = 0;
    for k in 0..n {
        let Some(pivot) = (r..a.len()).find(|&i| a[i][k] != 0) else {
            continue;
        };
        a.swap(r, pivot);
        let v = inv(a[r][k]);
        for c in &mut a[r][k..] {
            *c = mul(*c, v);
        }
        for i in 0..a.len() {
            if i == r || a[i][k] == 0 {
                continue;
            }
            let v = a[i][k];
            for j in k..a[i].len() {
                a[i][j] ^= mul(v, a[r][j]);
            }
        }
        r += 1;
    }
    r
}
fn solve(mut a: Vec<Vec<u8>>) -> Option<Vec<u8>> {
    let n = a.len();
    if echelon(&mut a, n) != n {
        return None;
    }
    Some(a.into_iter().map(|r| r[n]).collect())
}
fn decode(t: usize, ms: &[u8]) -> Option<Vec<Site>> {
    if !(1..=63).contains(&t) || ms.len() != (2 * t).min(63) || ms.iter().any(|&z| z >= 64) {
        return None;
    }
    if t == 1 {
        return if ms[0] < 16 {
            Some(
                parse_single(ms[0] as u16 | ((ms[1] as u16) << 4))?
                    .into_iter()
                    .collect(),
            )
        } else {
            None
        };
    }
    // With a full period, use the inverse character sum.
    if ms.len() == 63 {
        let mut out = Vec::new();
        for i in 1..=63 {
            let inv_i = inv(i);
            let y = ms.iter().rev().fold(0, |z, &m| mul(z, inv_i) ^ m);
            if y >= 16 {
                return None;
            }
            if y != 0 {
                out.push((i, y))
            }
        }
        return (out.len() <= t && samples(&out, ms.len()) == ms).then_some(out);
    }
    // Rank of the full t-square Hankel matrix gives the actual support
    // on-promise. The leading s-square block is then invertible.
    let mut h = (0..t).map(|r| ms[r..r + t].to_vec()).collect::<Vec<_>>();
    let s = echelon(&mut h, t);
    let coeff = solve((0..s).map(|r| ms[r..=r + s].to_vec()).collect())?;
    let roots = (1..=63)
        .filter(|&i| coeff.iter().rev().fold(1, |z, &c| mul(z, i) ^ c) == 0)
        .collect::<Vec<u8>>();
    if roots.len() != s {
        return None;
    }
    let mut a = vec![vec![0; s + 1]; s];
    for (k, &i) in roots.iter().enumerate() {
        let mut u = 1;
        for row in &mut a {
            row[k] = u;
            u = mul(u, i)
        }
    }
    for (r, row) in a.iter_mut().enumerate() {
        row[s] = ms[r];
    }
    let weights = solve(a)?;
    if weights.iter().any(|&y| y == 0 || y >= 16) {
        return None;
    }
    let out = roots.into_iter().zip(weights).collect::<Vec<_>>();
    (samples(&out, ms.len()) == ms).then_some(out)
}

fn set(a: &mut Bits, i: usize) {
    a[i / 64] |= 1u64 << (i % 64)
}
fn xor(a: &mut Bits, b: &Bits) {
    for (d, s) in a.iter_mut().zip(b) {
        *d ^= s
    }
}
fn first(a: &Bits) -> Option<usize> {
    a.iter()
        .enumerate()
        .find(|(_, v)| **v != 0)
        .map(|(i, v)| 64 * i + v.trailing_zeros() as usize)
}
fn dot(a: &Bits, b: &Bits) -> u8 {
    (a.iter()
        .zip(b)
        .fold(0u64, |s, (p, q)| s ^ (p & q))
        .count_ones()
        & 1) as u8
}
fn weight(a: &Bits) -> usize {
    a.iter().map(|v| v.count_ones() as usize).sum()
}
fn adds(rows: &[Bits]) -> usize {
    rows.iter().map(|row| weight(row).saturating_sub(1)).sum()
}
fn row_rank(m: usize) -> usize {
    (0..63)
        .map(|j| (0..6).filter(|r| (j << r) % 63 < m).count().min(4))
        .sum()
}
struct Plan {
    t: usize,
    // Each selected output row has 252 possible input bits.
    bank: Vec<Bits>,
    // Each raw output row is reconstructed from the bank bits.
    restore: Vec<Bits>,
}
impl Plan {
    fn new(t: usize) -> Self {
        assert!((1..=63).contains(&t));
        let m = (2 * t).min(63);
        let mut all = vec![[0; 4]; 6 * m];
        for i in 1..=63u8 {
            for b in 0..4 {
                let mut v = 1 << b;
                for j in 0..m {
                    for k in 0..6 {
                        if v >> k & 1 != 0 {
                            set(&mut all[6 * j + k], 4 * (i as usize - 1) + b)
                        }
                    }
                    v = mul(i, v);
                }
            }
        }
        let mut pivots = [None; 252];
        let mut bank = Vec::new();
        let mut restore = Vec::new();
        for original in all {
            let mut row = original;
            let mut recipe = [0; 4];
            while let Some(i) = first(&row) {
                if let Some((v, r)) = pivots[i] {
                    xor(&mut row, &v);
                    xor(&mut recipe, &r);
                } else {
                    let mut here = [0; 4];
                    set(&mut here, bank.len());
                    bank.push(original);
                    xor(&mut recipe, &here);
                    pivots[i] = Some((row, recipe));
                    recipe = here;
                    break;
                }
            }
            restore.push(recipe);
        }
        assert_eq!(bank.len(), row_rank(m));
        Self { t, bank, restore }
    }
    fn pack(&self, h: &History) -> Bits {
        let mut x = [0; 4];
        for (i, &v) in h.iter().enumerate() {
            assert!(v < 16);
            x[i / 16] |= (v as u64) << (4 * (i % 16));
        }
        let mut b = [0; 4];
        for (j, row) in self.bank.iter().enumerate() {
            if dot(row, &x) != 0 {
                set(&mut b, j)
            }
        }
        b
    }
    fn unpack(&self, b: &Bits) -> Vec<u8> {
        let mut m = vec![0; self.restore.len() / 6];
        for (i, row) in self.restore.iter().enumerate() {
            m[i / 6] |= dot(row, b) << (i % 6)
        }
        m
    }
    fn recover(&self, b: &Bits) -> Option<Vec<Site>> {
        decode(self.t, &self.unpack(b))
    }
    fn display(&self, b: &Bits) -> String {
        (0..self.bank.len())
            .map(|i| {
                if b[i / 64] >> (i % 64) & 1 == 0 {
                    '0'
                } else {
                    '1'
                }
            })
            .collect()
    }
    fn parse(&self, z: &str) -> Option<Bits> {
        if z.len() != self.bank.len() {
            return None;
        }
        let mut b = [0; 4];
        for (i, x) in z.bytes().enumerate() {
            match x {
                b'0' => {}
                b'1' => set(&mut b, i),
                _ => return None,
            }
        }
        Some(b)
    }
}

// For t>=29, a second bank preserving the sparse vector rather than every
// moment of an unrestricted input. Column coordinates are labelled site then bit.
struct Dense {
    t: usize,
    pivot: Vec<usize>,
    basis: Vec<History>,
}
fn bit(h: &History, j: usize) -> bool {
    h[j / 4] >> (j % 4) & 1 != 0
}
fn merge(h: &mut History, w: &History) {
    for (a, b) in h.iter_mut().zip(w) {
        *a ^= b
    }
}
impl Dense {
    fn new(t: usize) -> Self {
        assert!((29..=63).contains(&t));
        let dim = match t {
            29 => 10,
            30 | 31 => 4,
            _ => 0,
        };
        let mut basis = (0..dim)
            .map(|j| {
                std::array::from_fn(|i| {
                    if j < 4 {
                        1u8 << j
                    } else {
                        mul(i as u8 + 1, 1u8 << (j - 4)) & 15
                    }
                })
            })
            .collect::<Vec<History>>();
        let mut pivot = Vec::new();
        for col in 0..252 {
            let j = pivot.len();
            if let Some(k) = (j..dim).find(|&i| bit(&basis[i], col)) {
                basis.swap(j, k);
                pivot.push(col);
                let w = basis[j];
                for (i, h) in basis.iter_mut().enumerate() {
                    if i != j && bit(h, col) {
                        merge(h, &w)
                    }
                }
            }
        }
        assert_eq!(dim, pivot.len());
        Self { t, basis, pivot }
    }
    fn encode(&self, h: &History) -> Vec<bool> {
        let mut c = *h;
        for (&p, w) in self.pivot.iter().zip(&self.basis) {
            if bit(&c, p) {
                merge(&mut c, w)
            }
        }
        (0..252)
            .filter(|k| !self.pivot.contains(k))
            .map(|k| bit(&c, k))
            .collect()
    }
    fn kernel(&self, index: usize) -> History {
        let mut c = [0; 63];
        for (j, w) in self.basis.iter().enumerate() {
            if index >> j & 1 != 0 {
                merge(&mut c, w)
            }
        }
        c
    }
    fn recover(&self, b: &[bool]) -> Option<History> {
        if b.len() != 252 - self.pivot.len() {
            return None;
        }
        let mut c = [0; 63];
        let mut j = 0;
        for k in 0..252 {
            if !self.pivot.contains(&k) {
                if b[j] {
                    c[k / 4] |= 1 << (k % 4)
                }
                j += 1;
            }
        }
        for k in 0..(1 << self.pivot.len()) {
            let mut h = self.kernel(k);
            merge(&mut h, &c);
            if h.iter().filter(|&&v| v != 0).count() <= self.t {
                return Some(h);
            }
        }
        None
    }
}

fn quad(w: u8) -> u8 {
    ((w & (w >> 4)).count_ones() & 1) as u8
}
fn turn(a: u8, z: u8) -> u8 {
    if quad(a ^ z) ^ quad(a) ^ quad(z) == 1 {
        z ^ a
    } else {
        z
    }
}
fn check_field_and_single() {
    let mut used = [false; 64];
    for p in 0..63 {
        let i = pow(2, p);
        assert!(!used[i as usize] && i > 0);
        used[i as usize] = true;
        assert_eq!(mul(i, inv(i)), 1);
    }
    let mut code = [0usize; 1024];
    let mut actors = 0;
    let mut hits = 0;
    for a in 1..=255u8 {
        if quad(a) == 0 {
            continue;
        }
        let y = a >> 4;
        assert!(y != 0);
        actors += 1;
        for i in 1..=63u8 {
            let w = single(i, y);
            assert_eq!(parse_single(w), Some(Some((i, y))));
            code[w as usize] += 1;
            for z in 0..=255u8 {
                let after = turn(a, z);
                assert_eq!(z, turn(a, after));
                assert_eq!(quad(z), quad(after));
                let delta = after ^ z;
                if delta != 0 {
                    assert_eq!(single(i, delta >> 4), w);
                    hits += 1
                } else {
                    assert_eq!(single(i, delta >> 4), 0)
                }
            }
        }
    }
    assert_eq!((actors, hits), (120, 967680));
    for (k, &n) in code.iter().enumerate() {
        assert!(n == 0 || n == 8);
        assert_eq!(parse_single(k as u16).is_some(), k == 0 || n != 0)
    }
    assert_eq!(code.iter().filter(|&&v| v != 0).count(), 945);
    println!("Single contact | 120 actors x 63 labels x 256 recipients, 967680 hits, 945 nonzero codes, 78 invalid words");
}
fn rand(z: &mut u64, n: usize) -> usize {
    *z ^= *z << 13;
    *z ^= *z >> 7;
    *z ^= *z << 17;
    (*z % n as u64) as usize
}
fn packed4(ms: &[u8]) -> usize {
    assert_eq!(ms.len(), 4);
    ms[0] as usize | ((ms[1] as usize) << 4) | ((ms[2] as usize) << 10) | ((ms[3] as usize) << 16)
}
// Cover every binary difference of the four-moment code using explicit
// weight<=4 vectors. Sampling supports cannot cause a false success. Every
// one of the 2^22 entries must be set by an actual example.
fn all_differences() {
    let mut cover = vec![false; 1 << 22];
    let mut todo = cover.len();
    let cols = (1..=63)
        .map(|i| {
            (0..16)
                .map(|y| packed4(&samples(&[(i, y)], 4)))
                .collect::<Vec<_>>()
        })
        .collect::<Vec<_>>();
    let mut seed = 17u64;
    let mut supports = 0u32;
    for _ in 0..2048 {
        let [a, b, c, d] = std::array::from_fn(|_| rand(&mut seed, 63));
        if a == b || a == c || a == d || b == c || b == d || c == d {
            continue;
        }
        supports += 1;
        for &wa in &cols[a] {
            for &wb in &cols[b] {
                for &wc in &cols[c] {
                    for &wd in &cols[d] {
                        let mark = &mut cover[wa ^ wb ^ wc ^ wd];
                        if !*mark {
                            *mark = true;
                            todo -= 1
                        }
                    }
                }
            }
        }
        if todo == 0 {
            break;
        }
    }
    assert_eq!(todo, 0);
    assert!(cover.iter().all(|v| *v));
    println!(
        "Linear projection obstruction | {} support trials, all {} differences covered",
        supports,
        cover.len()
    );
}
fn check_small() {
    let p = Plan::new(2);
    let mut seen = vec![false; 1 << 22];
    let mut check = |s: &[Site]| {
        let h = net(s);
        let b = p.pack(&h);
        let raw = samples(s, 4);
        assert_eq!(p.unpack(&b), raw);
        let i = packed4(&raw);
        assert!(!seen[i]);
        seen[i] = true;
        assert_eq!(b[0] as usize, i);
        assert_eq!(p.recover(&b).as_deref(), Some(s));
    };
    check(&[]);
    for i in 1..=63 {
        for y in 1..=15 {
            check(&[(i, y)]);
            for j in i + 1..=63 {
                for z in 1..=15 {
                    check(&[(i, y), (j, z)])
                }
            }
        }
    }
    assert_eq!(seen.iter().filter(|&&v| v).count(), 440371);
    println!("Two contacts | 440371 distinct accepted words, all packing, inversion and support checks passed");
}
fn controls() {
    let z = 1;
    let a = 0x11;
    let b = 0x13;
    let after = turn(a, z);
    assert_eq!(
        (quad(a), quad(b), after, turn(a, after), turn(b, after)),
        (1, 1, 16, 1, 3)
    );
    let same = [(26, a >> 4), (26, b >> 4)];
    assert_eq!(samples(&same, 126), vec![0; 126]);
    assert_eq!(net(&same), [0; 63]);
    assert_eq!(decode(1, &samples(&same, 2)), Some(vec![]));
    assert_eq!(
        decode(1, &samples(&[(26, 1), (26, 2)], 2)),
        Some(vec![(26, 3)])
    );
    assert_eq!(
        decode(1, &samples(&[(1, 1), (2, 2)], 2)),
        Some(vec![(3, 3)])
    );
    assert_eq!(
        decode(2, &samples(&[(1, 7), (2, 12), (3, 10)], 4)),
        Some(vec![(4, 4), (5, 5)])
    );
    assert_eq!(decode(2, &samples(&[(1, 1), (2, 2), (3, 3)], 4)), None);
    assert_eq!(
        decode(2, &samples(&[(1, 1), (2, 1)], 4)),
        Some(vec![(1, 1), (2, 1)])
    );
    assert_eq!(decode(2, &samples(&[(1, 16)], 4)), None);
    assert_ne!(samples(&[(26, 1)], 2), samples(&[(27, 1)], 2));
    assert_eq!(decode(1, &[0, 1]), None);
    assert_eq!(decode(1, &[1, 0]), None);
    assert_eq!(decode(1, &[16, 1]), None);
    assert_eq!(decode(0, &[]), None);
    assert_eq!(decode(64, &[0; 63]), None);
    assert_eq!(decode(2, &[0; 3]), None);
    assert_eq!(decode(2, &[64; 4]), None);
    println!("Negative controls | malformed fields, wrong site, same-site cancellation and fusion, distinct-site overflow alias and refusal passed");
}
fn count_bits() -> Vec<u32> {
    // Count expanded vector words as a four-limb natural by Pascal recursion.
    fn addmul(a: &mut Bits, b: Bits, k: u128) {
        let mut carry = 0;
        for j in 0..4 {
            let z = a[j] as u128 + (b[j] as u128) * k + carry;
            a[j] = z as u64;
            carry = z >> 64;
        }
        assert_eq!(carry, 0);
    }
    let mut v = [[0; 4]; 64];
    v[0][0] = 1;
    for n in 1..=63 {
        for s in (1..=n).rev() {
            let u = v[s - 1];
            addmul(&mut v[s], u, 15)
        }
    }
    // Bit length of total-1 gives ceil(log2(total)).
    let mut sum = [0; 4];
    (1..=63)
        .map(|s| {
            addmul(&mut sum, v[s], 1);
            256 - sum.iter().rev().take_while(|&&u| u == 0).count() as u32 * 64
                - sum.iter().rev().find(|&&u| u > 0).unwrap().leading_zeros()
        })
        .collect()
}
fn table() {
    println!("t\traw_bits\tdistinct_moment_words\tbinary_rank\tcount_lower_bits\tencoder_taps\tencoder_xors\tunpack_xors\tproven_linear_optimum");
    for (k, lower) in count_bits().into_iter().enumerate() {
        let t = k + 1;
        let plan = Plan::new(t);
        let optimum = match t {
            1 => "10",
            29 => "242",
            30 | 31 => "248",
            32..=63 => "252",
            _ => "-",
        };
        println!(
            "{t}\t{}\t{}\t{}\t{lower}\t{}\t{}\t{}\t{optimum}",
            t * 12,
            (2 * t).min(63),
            plan.bank.len(),
            plan.bank.iter().map(weight).sum::<usize>(),
            adds(&plan.bank),
            adds(&plan.restore)
        );
    }
}
fn broad() {
    let mut seed = 5948751;
    let mut n = 0;
    for t in 1..=63 {
        let p = Plan::new(t);
        let dense = (t >= 29).then(|| Dense::new(t));
        if let Some(d) = dense.as_ref() {
            let dist = (1..1 << d.pivot.len())
                .map(|i| sites(&d.kernel(i)).len())
                .min();
            assert_eq!(
                dist,
                match t {
                    29 => Some(59),
                    30 | 31 => Some(63),
                    _ => None,
                }
            );
        }
        // Check the exact raw-row reconstruction matrix on all input bits.
        for i in 1..=63 {
            for b in 0..4 {
                let cols = [(i, 1 << b)];
                assert_eq!(
                    p.unpack(&p.pack(&net(&cols))),
                    samples(&cols, (2 * t).min(63))
                );
            }
        }
        for depth in 0..=t {
            let mut h = [0; 63];
            let mut labels: [usize; 63] = std::array::from_fn(|j| j);
            for i in 0..depth {
                labels.swap(i, i + rand(&mut seed, 63 - i));
                h[labels[i]] = 1 + rand(&mut seed, 15) as u8;
            }
            let s = sites(&h);
            let ms = samples(&s, 2 * t);
            let bits = p.pack(&h);
            assert_eq!(p.parse(&p.display(&bits)), Some(bits));
            let r = p.unpack(&bits);
            for (j, &v) in ms.iter().enumerate() {
                assert_eq!(v, r[j % 63])
            }
            assert_eq!(p.recover(&bits), Some(s));
            if let Some(d) = dense.as_ref() {
                let b = d.encode(&h);
                assert_eq!(d.recover(&b), Some(h))
            }
            n += 1;
        }
    }
    println!("Matrices | t=1..63, 252 basis directions per t, {n} sparse examples including each possible support size");
    println!("Alternate bank | all 1023 nonzero kernel elements at t=29, distance 59. All 15 nonzero elements at t=30,31, distance 63");
}
fn run() {
    check_field_and_single();
    check_small();
    all_differences();
    controls();
    broad();
}
fn main() {
    let argv = env::args().skip(1).collect::<Vec<_>>();
    if argv.is_empty() {
        run();
        return;
    }
    if argv[0] == "table" {
        table();
        return;
    }
    let usage = "expected table, encode T [i:y ...], decode T LOW_BIT_FIRST, or dense T [i:y ...]";
    let t = argv.get(1).expect(usage).parse::<usize>().expect(usage);
    let p = Plan::new(t);
    let records = || {
        argv.iter()
            .skip(2)
            .map(|a| {
                let (i, y) = a.split_once(':').expect(usage);
                (i.parse().expect(usage), y.parse().expect(usage))
            })
            .collect::<Vec<Site>>()
    };
    match argv[0].as_str() {
        "encode" => {
            let b = p.pack(&net(&records()));
            println!(
                "bits {}\nmoments {:?}\nrecovered {:?}",
                p.display(&b),
                p.unpack(&b),
                p.recover(&b)
            );
        }
        "decode" => {
            assert_eq!(argv.len(), 3);
            println!("{:?}", p.parse(&argv[2]).and_then(|b| p.recover(&b)));
        }
        "dense" => {
            let d = Dense::new(t);
            let b = d.encode(&net(&records()));
            println!(
                "bits {}\nrecovered {:?}",
                b.iter()
                    .map(|&v| if v { '1' } else { '0' })
                    .collect::<String>(),
                d.recover(&b).as_ref().map(sites)
            );
        }
        _ => panic!("{usage}"),
    }
}
