// Independent scalar and register check. Includes exhaustive domain and monitor transitions.
fn dot(a: usize, b: usize) -> usize {
    (a & b).count_ones() as usize & 1
}
fn apply(a: &[usize], x: usize) -> usize {
    a.iter()
        .enumerate()
        .fold(0, |z, (j, v)| z ^ (v * ((x >> j) & 1)))
}
fn run(n: usize, cols: &[usize], actors: &[usize]) {
    let w = cols.len();
    let lim = 1 << n;
    let b = |x, y| dot(apply(cols, x), y);
    let turn = |v, x| x ^ (v * b(v, x));
    let a = |x| actors.iter().fold(x, |y, &v| turn(v, y));
    let back = |x| actors.iter().rev().fold(x, |y, &v| turn(v, y));
    let mut flips = 0;
    for x in 0..1 << w {
        assert_eq!((a(a(x)), back(a(x))), (x, x));
    }
    for x in 0..lim {
        for y in 0..lim {
            assert_eq!(b(a(x), y), dot(x, y));
            assert_eq!(b(a(x), y), b(x, a(y)));
            assert_eq!(b(a(x), a(y)), b(x, y));
        }
        flips += usize::from(back(a(x) & (lim - 1)) != x);
    }
    let step = |s: usize, k: usize| {
        if k >= n || s >= lim || (s >> k) & 1 == 1 {
            lim
        } else {
            s | (1 << k)
        }
    };
    for mask in 0..=lim {
        for letter in 0..=n {
            let next = step(mask, letter);
            if mask == lim || letter == n || mask & (1 << letter) != 0 {
                assert_eq!(next, lim);
            } else {
                assert_eq!(next, mask + (1 << letter));
            }
            if next < lim {
                assert_eq!(next.count_ones(), mask.count_ones() + 1);
            }
        }
    }
    for i in 0..n {
        for v in 0..lim {
            let tag = 1 << (w + 2 * i);
            let f = tag * 2;
            let flip = |q| q ^ ((v ^ tag) * (b(v, q) ^ dot(f, q)));
            let write = flip(f);
            assert_eq!(write ^ f ^ tag, v);
            assert_eq!(flip(write), f);
            for j in 0..n {
                assert_eq!(dot(1 << (w + 2 * j), write ^ f), usize::from(i == j));
            }
        }
    }
    // The inverse and two checks use the full lifted argument.
    let mut tested = 0;
    for u in [false, true] {
        let frame: Vec<_> = (0..n)
            .map(|k| if k < 4 && u { 15 ^ (1 << k) } else { 1 << k })
            .collect();
        let dual: Vec<_> = frame.iter().map(|&v| a(v)).collect();
        let images: Vec<_> = (0..lim)
            .map(|x| {
                dual.iter()
                    .enumerate()
                    .fold(0, |p, (i, &v)| p | (b(v, x) << i))
            })
            .collect();
        let meet = |x: usize, y: usize| {
            let first = a(x);
            let arg = a(y);
            let mut out = turn(x, y);
            for &v in &frame {
                let h = turn(v, arg);
                let m = turn(first, h);
                let t = turn(v, m);
                assert_eq!(turn(v, turn(first, turn(v, t))), arg);
                out ^= t ^ m;
            }
            out
        };
        for x in 0..lim {
            assert_eq!(meet(x, x), x);
            for y in 0..lim {
                let q = meet(x, y);
                assert_eq!(q, apply(&frame, images[x] & images[y]));
                assert_eq!(meet(x, q), q);
                for z in 0..lim {
                    assert_eq!(dot(q, z), dot(images[x] & images[y], images[z]));
                    tested += 1;
                }
            }
        }
    }
    println!("rank {n}, {tested} triples, {flips} damaged returns, {} monitor transitions, {} mounted values", (lim+1)*(n+1),lim*n);
}
fn main() {
    run(
        6,
        &[36, 20, 11, 4, 2, 1, 128, 64, 512, 256],
        &[140, 538, 553, 708, 884],
    );
    run(
        8,
        &[22, 41, 73, 134, 97, 146, 148, 104],
        &[23, 142, 178, 212],
    );
    for q in 0..16384u32 {
        let mut borrow = 1;
        let mut val = 0;
        for i in 0..14 {
            let x = (q >> i) & 1;
            val |= (x ^ borrow) << i;
            borrow &= 1 - x;
        }
        assert_eq!(borrow, u32::from(q == 0));
        if borrow == 0 {
            assert_eq!(val, q - 1);
        }
    }
    println!("All 16384 registered countdown inputs match.");
}
