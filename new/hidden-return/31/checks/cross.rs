// Rebuild the action from integral roots. Reconstruct all 396 rows in the field,
// solve against 135 columns, then conjugate the preparations at the 23 cuts.
use std::collections::HashSet;
const P: i32 = 1009;
const N: usize = 35;
type Row = Vec<i32>;
fn red(a: i32) -> i32 {
    a.rem_euclid(P)
}
fn inv(a: i32) -> i32 {
    (1..P).find(|k| red(k * red(a)) == 1).unwrap()
}
fn b(x: usize, y: usize) -> usize {
    let mut s = 0;
    for (k, r) in [22, 41, 73, 134, 97, 146, 148, 104].iter().enumerate() {
        if (x >> k) & 1 != 0 {
            s += (y & r).count_ones() as usize;
        }
    }
    s % 2
}
fn singular(x: usize) -> bool {
    (x.count_ones() as usize
        + (0..8)
            .map(|k| ((x >> k) & 1) * b(1 << k, x % (1 << k)))
            .sum::<usize>())
        % 2
        == 0
}
fn gate(r: &[i32]) -> Row {
    let mut z = Vec::new();
    for j in 1..8usize {
        let mut a = vec![0; 64];
        for i in 0..8 {
            a[9 * i] = 1 - 2 * ((i & j).count_ones() as i32 % 2);
        }
        z.push(a)
    }
    for i in 0..8 {
        for j in i + 1..8 {
            let mut a = vec![0; 64];
            a[8 * i + j] = 2;
            a[8 * j + i] = 2;
            z.push(a)
        }
    }
    let mut u = vec![0; N * N];
    let f = |i: usize, j: usize| 4 * i32::from(i == j) - r[i] * r[j];
    for (k, a) in z.iter().enumerate() {
        for i in 0..8 {
            for j in 0..8 {
                let mut t = 0;
                for x in 0..8 {
                    for y in 0..8 {
                        t += f(i, x) * a[x * 8 + y] * f(y, j);
                    }
                }
                for (l, h) in z.iter().enumerate() {
                    u[k * N + l] += h[8 * i + j] * t;
                }
            }
        }
    }
    for x in &mut u {
        *x = red(*x * inv(128));
    }
    u
}
fn turn(a: &Row, g: &Row) -> Row {
    let mut m = vec![0; N * N];
    let mut out = vec![0; N * N];
    for (l, r) in [(a, &mut m)] {
        for i in 0..N {
            for j in 0..N {
                let t = g[i * N + j];
                if t != 0 {
                    for k in 0..N {
                        r[i * N + k] += t * l[j * N + k];
                    }
                }
            }
        }
    }
    for v in &mut m {
        *v = red(*v)
    }
    for i in 0..N {
        for j in 0..N {
            for k in 0..N {
                out[i * N + j] += m[i * N + k] * g[j * N + k];
            }
        }
    }
    for v in &mut out {
        *v = red(*v)
    }
    out
}
fn elim(m: &mut [Row], dim: usize) -> Vec<usize> {
    let mut ids: Vec<_> = (0..m.len()).collect();
    let mut n = 0;
    for j in 0..dim {
        if n == m.len() {
            break;
        }
        let Some(k) = (n..m.len()).find(|&k| m[k][j] != 0) else {
            continue;
        };
        ids.swap(n, k);
        m.swap(n, k);
        let a = inv(m[n][j]);
        for x in &mut m[n][j..] {
            *x = red(*x * a)
        }
        let base = m[n].clone();
        for (i, row) in m.iter_mut().enumerate() {
            if n == i || row[j] == 0 {
                continue;
            }
            let t = P - row[j];
            for (x, y) in row[j..].iter_mut().zip(&base[j..]) {
                *x = (*x + t * y) % P
            }
        }
        n += 1
    }
    ids.truncate(n);
    ids
}
fn main() {
    let file = std::fs::read_to_string("data/seeds.txt").unwrap();
    let mut s = file.split_whitespace().map(|x| x.parse::<i32>().unwrap());
    let g: Vec<Row> = (0..8)
        .map(|_| gate(&s.by_ref().take(8).collect::<Row>()))
        .collect();
    let e: Vec<usize> = (1..256).filter(|x| singular(*x)).collect();
    assert_eq!(e.len(), 135);
    let mut rows: Vec<(Row, usize)> = vec![];
    for _ in 0..15 {
        let f = s.next().unwrap() as usize;
        let h = s.next().unwrap();
        let u = inv(s.next().unwrap());
        let v = inv(s.next().unwrap());
        let mut m = vec![0; N * N];
        for i in 0..N {
            for j in i..N {
                let a = red(red(s.next().unwrap()) * u);
                m[i * N + j] = a;
                m[j * N + i] = a;
            }
        }
        for i in 0..N {
            for j in i + 1..N {
                let a = red(red(s.next().unwrap()) * v);
                m[i * N + j] = red(m[i * N + j] + a);
                m[j * N + i] = red(m[j * N + i] - a);
            }
        }
        let mut todo = vec![(m.clone(), f, h)];
        let mut seen = HashSet::new();
        seen.insert((m, f));
        let mut k = 0;
        while k < todo.len() {
            let (m, t, d) = todo[k].clone();
            k += 1;
            if d < 6 {
                for (i, a) in g.iter().enumerate() {
                    let l = t ^ (b(1 << i, t) << i);
                    let z = turn(&m, a);
                    if seen.insert((z.clone(), l)) {
                        todo.push((z, l, d + 1))
                    }
                }
            }
            rows.push((m, t))
        }
    }
    let r = |x, y| red((36 * i32::from(x == y) - 9 * (b(x, y) as i32) + 4) * 4 * inv(27));
    assert_eq!(rows.len(), 396);
    let mut a: Vec<Row> = rows
        .iter()
        .map(|(x, f)| {
            let mut v: Row = rows
                .iter()
                .map(|(y, _)| red(x.iter().zip(y).map(|(i, j)| i * j).sum()))
                .collect();
            v.extend(e.iter().map(|z| r(*f, *z)));
            v
        })
        .collect();
    assert_eq!(elim(&mut a, 396).len(), 396);
    let mut b: Vec<Row> = e
        .iter()
        .map(|x| e.iter().map(|y| r(*x, *y)).collect())
        .collect();
    let ids = elim(&mut b, 135);
    assert_eq!(ids.len(), 50);
    let z: Vec<Row> = ids
        .iter()
        .map(|i| {
            let mut v = vec![0; N * N];
            for (l, (x, _)) in rows.iter().enumerate() {
                for j in 0..N * N {
                    v[j] += a[l][396 + i] * x[j]
                }
            }
            for k in &mut v {
                *k = red(*k)
            }
            v
        })
        .collect();
    // Push the projected preparation forward instead of pulling an effect back.
    assert_eq!(ids[0], 0);
    assert_eq!(e[0], 6);
    let mut col = z[0].clone();
    let mut grade = e[0];
    for i in [0, 1, 2, 5, 6] {
        col = turn(&col, &g[i]);
        grade ^= crate::b(1 << i, grade) << i;
    }
    let got = red(col.iter().zip(&rows[0].0).map(|(x, y)| x * y).sum());
    assert_eq!(got, 188);
    assert_eq!(r(6, grade), 748);
    println!(
        "Rust seventh turn, pushed input 6 to {grade}, residues {got} vs {}",
        r(6, grade)
    );
    let mut f = vec![];
    for _ in 0..23 {
        let l = s.next().unwrap() as usize;
        let w: Vec<_> = s
            .by_ref()
            .take(l)
            .map(|k| k.trailing_zeros() as usize)
            .collect();
        for t in &z {
            f.push(w.iter().fold(t.clone(), |m, i| turn(&m, &g[*i])))
        }
    }
    assert!(s.next().is_none());
    let mut g = f[..1100].to_vec();
    let before = elim(&mut g, N * N).len();
    let after = elim(&mut f, N * N).len();
    assert!(before <= 1100);
    assert_eq!(after, 1105);
    println!(
        "Rust field 1009. Gram 396, correction 50, first 22 words {before}, all 23 words {after}."
    );
}
