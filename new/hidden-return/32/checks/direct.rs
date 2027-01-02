// Independent ambient reconstruction at sqrt(-15) = 60 in F_241.
type Row = Vec<i32>;
const P: i32 = 241;
fn red(x: i32) -> i32 {
    x.rem_euclid(P)
}
fn inv(x: i32) -> i32 {
    (1..P).find(|&y| red(y * red(x)) == 1).unwrap()
}
fn b(x: usize, y: usize) -> usize {
    [22, 41, 73, 134, 97, 146, 148, 104]
        .iter()
        .enumerate()
        .map(|(i, a)| ((x >> i) & 1) * (y & a).count_ones() as usize)
        .sum::<usize>()
        % 2
}
fn singular(x: usize) -> bool {
    ((x.count_ones() as usize)
        + (0..8)
            .map(|i| ((x >> i) & 1) * b(1 << i, x % (1 << i)))
            .sum::<usize>())
        % 2
        == 0
}
struct Space {
    base: Vec<Row>,
    rank: usize,
}
impl Space {
    fn new(dim: usize) -> Self {
        Self {
            base: vec![vec![]; dim],
            rank: 0,
        }
    }
    fn push(&mut self, mut x: Row) -> bool {
        // At most 2402 eliminations each subtracting <= 240^2 per coordinate.
        for j in 0..x.len() {
            let a = red(x[j]);
            if a == 0 {
                continue;
            }
            if self.base[j].is_empty() {
                let r = inv(a);
                for y in &mut x[j..] {
                    *y = red(red(*y) * r);
                }
                self.base[j] = x;
                self.rank += 1;
                return true;
            }
            for (v, &y) in x[j..].iter_mut().zip(&self.base[j][j..]) {
                *v -= a * y;
            }
        }
        false
    }
}
struct Chart {
    w: Vec<Row>,
    t: Row,
    dual: Row,
    take: Vec<usize>,
}
impl Chart {
    fn new(r: i32, points: &[usize], src: &[i32]) -> Self {
        let t: Row = (0..135).map(|i| red(src[i] + r * src[135 + i])).collect();
        let dual: Row = (0..135).map(|i| red(src[i] - r * src[135 + i])).collect();
        let mut test = Space::new(135);
        let w: Vec<Row> = points
            .iter()
            .enumerate()
            .map(|(i, &x)| {
                points
                    .iter()
                    .enumerate()
                    .map(|(j, &y)| {
                        red((36 * (x == y) as i32 + 4 - 9 * b(x, y) as i32) * 20 - t[j] * dual[i])
                    })
                    .collect()
            })
            .collect();
        let take: Vec<usize> = (0..135)
            .filter(|&j| test.push(w.iter().map(|v| v[j]).collect()))
            .collect();
        assert_eq!(take.len(), 49);
        Self { w, t, dual, take }
    }
    fn step(&self, x: &Row, g: &[usize]) -> Row {
        // Swap the moved discarded unit vector back into place after the ideal motion.
        let h = red(red((0..135).map(|i| self.dual[i] * x[g[i]]).sum()) * inv(1296));
        (0..135)
            .map(|i| red(x[g[i]] + h * (self.t[g[i]] - self.t[i])))
            .collect()
    }
}
fn main() {
    let src: Row = std::fs::read_to_string("data/phase.txt")
        .unwrap()
        .split_whitespace()
        .map(|x| x.parse().unwrap())
        .collect();
    let e: Vec<usize> = (1..256).filter(|&x| singular(x)).collect();
    assert_eq!(e.len(), 135);
    assert_eq!(red(60 * 60 + 15), 0);
    let g: Vec<Vec<usize>> = (0..8)
        .map(|k| {
            e.iter()
                .map(|&x| e.binary_search(&(x ^ (b(1 << k, x) << k))).unwrap())
                .collect()
        })
        .collect();
    let l = Chart::new(60, &e, &src);
    let r = Chart::new(-60, &e, &src);
    let row = |x: &Row, y: &Row| {
        let mut a = Vec::with_capacity(2402);
        for &i in &l.take {
            for &j in &r.take {
                a.push(red(x[i] * y[j]));
            }
        }
        a.push(0);
        a
    };
    let s: Vec<Row> = (0..135).map(|i| row(&l.w[i], &r.w[i])).collect();
    let mut t = Space::new(2402);
    let mut one = Vec::new();
    for cmd in &g {
        for i in 0..135 {
            let x = l.step(&l.w[i], cmd);
            let y = r.step(&r.w[i], cmd);
            let mut m = row(&x, &y);
            for (a, &v) in m.iter_mut().zip(&s[cmd[i]]) {
                *a -= v
            }
            if t.push(m) {
                one.push((x, y, cmd[i]));
            }
        }
    }
    assert_eq!(t.rank, 459);
    for cmd in &g {
        for (v, w, i) in &one {
            let mut m = row(&l.step(v, cmd), &r.step(w, cmd));
            for (a, &v) in m.iter_mut().zip(&s[cmd[*i]]) {
                *a -= v
            }
            t.push(m);
        }
    }
    assert_eq!(t.rank, 2399);
    for x in [6, 9, 24] {
        let mut m = s[e.binary_search(&x).unwrap()].clone();
        m[2401] = 1 - 2 * b(1, x) as i32;
        assert!(t.push(m));
    }
    assert_eq!(t.rank, 2402);
    println!("Rust F241. Direct word differences 459 and 2399, augmented 2402 on 6, 9, 24.");
}
