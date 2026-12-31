//! Independent full-lattice checks. Input cells are counts, no supplied prefixes.
use std::{collections::BTreeSet, fs};
type Tab = [i32; 21];
type Word = [u64; 8];
type Op = (usize, usize, u8);
fn ix(i: usize, j: usize) -> usize {
    i * (13 - i) / 2 + j - i
}
fn tab(f: impl Fn(usize, usize) -> i32) -> Tab {
    let mut x = [0; 21];
    for i in 0..6 {
        for j in i..6 {
            x[ix(i, j)] = f(i, j)
        }
    }
    x
}
fn tick(x: Tab) -> Tab {
    let temp = |i, j| x[ix(i, j)] * (1 + i32::from(i == j));
    tab(|i, j| {
        let mut v = 4 * x[ix(i, j)];
        for (a, b, f) in [
            (i.wrapping_sub(1), j, i > 0),
            (i + 1, j, i < j),
            (i, j + 1, j < 5),
            (i, j.wrapping_sub(1), i < j),
        ] {
            if f {
                v += temp(a, b) - temp(i, j)
            }
        }
        v
    })
}
fn margins(x: Tab) -> ([i32; 6], [i32; 6]) {
    let mut r = [0; 6];
    let mut c = r;
    for i in 0..6 {
        for j in i..6 {
            r[i] += x[ix(i, j)];
            c[j] += x[ix(i, j)]
        }
    }
    (r, c)
}
fn visit(i: usize, j: usize, r: &mut [i32; 6], c: &mut [i32; 6], x: &mut Tab, all: &mut Vec<Tab>) {
    if i == 6 {
        assert_eq!(c, &[0; 6]);
        all.push(*x);
        return;
    }
    let limit = r[i].min(c[j]);
    for k in 0..=limit {
        if (i == j && k != c[j]) || (j == 5 && k != r[i]) {
            continue;
        }
        r[i] -= k;
        c[j] -= k;
        x[ix(i, j)] = k;
        if j == 5 {
            visit(i + 1, i + 1, r, c, x, all)
        } else {
            visit(i, j + 1, r, c, x, all)
        }
        c[j] += k;
        r[i] += k;
    }
}
fn ops(name: &str) -> Vec<Op> {
    let data = fs::read(name).unwrap();
    assert_eq!(data.len() % 5, 0);
    data.chunks_exact(5)
        .map(|v| {
            let t = u16::from_le_bytes([v[0], v[1]]) as usize;
            let s = u16::from_le_bytes([v[2], v[3]]) as usize;
            assert!(t > 8 && s != t && v[4] <= 1);
            (t, s, v[4])
        })
        .collect()
}
fn run(m: &mut [Word], op: Op) {
    let (t, s, k) = op;
    let mut fire = u64::MAX;
    if k == 1 {
        fire = 0;
        for j in 0..8 {
            fire ^= m[t][j] & m[s][j ^ 4]
        }
    }
    for j in 0..8 {
        m[t][j] ^= m[s][j] & fire
    }
}
fn vecword(f: impl Fn(usize) -> u8) -> Word {
    let mut a = [0; 8];
    for n in 0..64 {
        let v = f(n);
        for j in 0..8 {
            a[j] |= u64::from(v >> j & 1) << n
        }
    }
    a
}
fn pack(m: &mut [Word], pos: usize, n: usize, f: impl Fn(usize) -> i32) {
    for i in 0..n {
        m[pos + i] = vecword(|b| ((f(b) >> i) & 1) as u8)
    }
}
fn check(input: &[Tab], base: Tab, flag: u8, tape: &[Op], load: &[Op]) {
    let select = |b: usize| input[(b / 2) % input.len()];
    let guarded = tape.len() == 196456;
    let (width, steps, retain, decoded, cleared, continued) = if guarded {
        (
            1318,
            [9957, 19396, 35170, 48965],
            82043,
            90640,
            97484,
            98228,
        )
    } else {
        (
            1298,
            [7572, 15831, 28102, 40357],
            73429,
            82102,
            88946,
            89322,
        )
    };
    let mut m = vec![[0; 8]; width];
    for i in 0..8 {
        m[i + 1][i] = !0
    }
    m[9][0] = !0;
    m[10] = vecword(|b| 1 + 2 * (b % 2) as u8);
    m[11] = vecword(|_| 3);
    m[12] = vecword(|_| flag);
    let mut ready = m.clone();
    for i in 0..21 {
        m[420 + i] = vecword(|b| select(b)[i] as u8);
        pack(&mut ready, 13 + i * 5, 5, |b| select(b)[i]);
    }
    let raw = m.clone();
    for &op in load {
        run(&mut m, op)
    }
    assert!(ready == m);
    let mut x: Vec<Tab> = (0..64).map(select).collect();
    let mut expected = ready.clone();
    let mut last = 0;
    let mut h = 0;
    let mut ptr = 118;
    let first = if guarded { 432 } else { 430 };
    let mut current = first;
    for (t, cut) in steps.into_iter().enumerate() {
        for &op in &tape[last..cut] {
            run(&mut m, op)
        }
        last = cut;
        if guarded {
            pack(&mut expected, 430, 2, |_| t as i32)
        }
        let w = 7 + 2 * t;
        for a in &mut x {
            *a = tick(*a)
        }
        for i in 0..21 {
            pack(&mut expected, current, w, |b| x[b][i]);
            current += w
        }
        for k in 1..=3 - t % 2 {
            pack(&mut expected, ptr, w, |b| {
                x[b][..]
                    .iter()
                    .enumerate()
                    .filter(|(l, _)| (0..k).any(|i| *l >= ix(i, i) && *l <= ix(i, k - 1)))
                    .map(|(_, v)| v)
                    .sum()
            });
            ptr += w;
            let y = if guarded { 1 + 4 * t } else { 1 };
            let product = (k & 1) * y ^ (k & 2) * y;
            pack(&mut expected, 216 + 10 * h, 10, |_| {
                (y + 16 * product) as i32
            });
            expected[316 + 2 * h][0] = !0;
            expected[336 + h] = vecword(|b| [0, b as u8 & 1, 1][k - 1]);
            h += 1;
        }
        assert_eq!(&m[9..420], &expected[9..420]);
        assert_eq!(&m[430..], &expected[430..]);
    }

    assert_eq!(ptr, 216);
    assert_eq!(current, first + 840);
    let prefix = |b: usize, i, j| {
        let u = select(b);
        let mut val = 0;
        for p in 0..i {
            for q in p..j {
                val += u[ix(p, q)] - base[ix(p, q)]
            }
        }
        val
    };
    for &op in &tape[last..retain] {
        run(&mut m, op)
    }
    expected[430..].fill([0; 8]);
    assert_eq!(&m[9..420], &expected[9..420]);
    assert_eq!(&m[430..], &expected[430..]);
    expected[406][0] = !0;
    let mut n = 346;
    for i in 1..5 {
        for j in i + 1..6 {
            pack(&mut expected, n, 6, |b| prefix(b, i, j));
            n += 6;
        }
    }
    for &op in &tape[retain..decoded] {
        run(&mut m, op)
    }
    assert_eq!(&m[..420], &expected[..420]);
    assert_eq!(&m[430..], &expected[430..]);
    for &op in &tape[decoded..cleared] {
        run(&mut m, op)
    }
    expected[13..118].fill([0; 8]);
    assert_eq!(&m[..420], &expected[..420]);
    assert_eq!(&m[430..], &expected[430..]);
    let next = |b: usize| 1 + ((b as i32 & 1) ^ i32::from(prefix(b, 2, 3) != 0));
    pack(&mut expected, 407, 2, next);
    pack(&mut expected, 409, 10, |b| 1 + 16 * next(b));
    pack(&mut expected, 419, 1, |b| (next(b) - 1) & b as i32);
    for &op in &tape[cleared..continued] {
        run(&mut m, op)
    }
    assert_eq!(&m[..420], &expected[..420]);
    assert_eq!(&m[430..], &expected[430..]);
    for &op in &tape[continued..] {
        run(&mut m, op)
    }
    assert!(m == ready);
    for &op in load.iter().rev() {
        run(&mut m, op)
    }
    assert!(m == raw);
}
fn main() {
    for guarded in [false, true] {
        let tape = ops(if guarded {
            "evidence/guard.bin"
        } else {
            "evidence/tape.bin"
        });
        let load = ops("evidence/load.bin");
        assert_eq!(tape.len(), if guarded { 196456 } else { 178644 });
        assert_eq!(load.len(), 1696);
        assert!(tape.iter().eq(tape.iter().rev()));
        for &(t, s, _) in &tape[if guarded { 83520..90640 } else { 74982..82102 }] {
            assert!(matches!(s,1|12|118..=215|406|420..));
            assert!(matches!(t,346..=405|430..));
        }
        let physical: Vec<usize> = tape[..tape.len() / 2]
            .iter()
            .filter(|op| (9..=11).contains(&op.0))
            .map(|op| {
                assert_eq!(op.2, 1);
                op.0 - 8
            })
            .collect();
        assert!(physical.into_iter().eq([1, 2, 3, 1, 2, 1, 2, 3, 1, 2, 1, 2]
            .into_iter()
            .flat_map(|k| [k, k])));
        if guarded {
            println!("Phase and three-site monitor")
        }
        for flag in 0..=1 {
            let base = if flag == 0 {
                tab(|i, j| if i == 5 && j == 5 { 4 } else { 1 })
            } else {
                tab(|i, j| {
                    if (i, j) == (1, 3) || (i, j) == (2, 2) {
                        12
                    } else {
                        0
                    }
                })
            };
            let (mut r, mut c) = margins(base);
            let mut all = Vec::new();
            visit(0, 0, &mut r, &mut c, &mut [0; 21], &mut all);
            assert_eq!(all.len(), [25532, 13][flag as usize]);
            let mut set = BTreeSet::new();
            for &u in &all {
                assert_eq!(margins(u), margins(base));
                assert!(set.insert(u))
            }
            for batch in all.chunks(32) {
                check(batch, base, flag, &tape, &load)
            }
            println!("class {} | {} tables | {} schedules with private b in 0,1 | four ticks, retained, decoded, input discharged, continued and fully reversed OK",flag,all.len(),all.len()*2);
        }
    }
}
