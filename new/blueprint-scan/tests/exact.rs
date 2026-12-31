//! Independent enumeration of ambient embeddings of each local data tuple,
//! scalar 07B reference, and bit-sliced simulation of the emitted networks.
use exterior07::{
    factor::{Counter, Effect},
    Space,
};
use scan08::{
    dag::{Scan, Weights},
    route::lower,
    Net,
};
use std::array::from_fn;
#[derive(Copy, Clone, Debug, PartialEq, Eq, Default)]
struct Code {
    row: u64,
    shift: u64,
    j: u64,
}
impl Code {
    fn map(self, v: &Space) -> (u64, u64) {
        let mut domain = !1;
        for i in 0..6 {
            let x = (self.row >> (7 * i)) as usize & 127;
            let mask = v.masks[x & 63];
            domain &= if x >= 64 { mask } else { !mask }
        }
        (domain, self.shift)
    }
    fn fields(self, t: usize, a: u64) -> [u64; 5] {
        [self.row, self.shift, self.j, t as u64, a]
    }
}
struct Output {
    code: Code,
    a: u64,
    ok: bool,
    route: u64,
    left: [u64; 12],
    total: u64,
    width: u64,
    geo: [u64; 4],
}
fn execute(g: &Net, undo: bool, queries: &[[u64; 5]]) -> Vec<Output> {
    let mut results = vec![];
    for batch in queries.chunks(64) {
        let mut xs = vec![];
        for (k, n) in [42, 6, 44, 4, if undo { 0 } else { 6 }]
            .into_iter()
            .enumerate()
        {
            for i in 0..n {
                xs.push(
                    batch
                        .iter()
                        .enumerate()
                        .fold(0, |s, (j, q)| s | ((q[k] >> i & 1) << j)),
                )
            }
        }
        let out = g.eval(&xs);
        for lane in 0..batch.len() {
            let mut wire = out.iter();
            let mut get =
                |n| -> u64 { (0..n).fold(0, |s, i| s | ((wire.next().unwrap() >> lane & 1) << i)) };
            let code = Code {
                row: get(42),
                shift: get(6),
                j: get(44),
            };
            let a = if undo { get(6) } else { 0 };
            results.push(Output {
                code,
                a,
                ok: get(1) == 1,
                route: get(12),
                left: from_fn(|_| get(44)),
                total: get(44),
                width: get(44),
                geo: [get(3), get(3), get(6), get(6)],
            });
            assert!(wire.next().is_none());
        }
    }
    results
}
#[derive(Debug)]
struct Query {
    input: Code,
    t: usize,
    size: u64,
    geo: [u64; 4],
    sample: Option<(Effect, u128, u64)>,
}
fn geometries(space: &Space, c: &mut Counter) -> Vec<Query> {
    let mut cases = vec![];
    let mut peak = vec![0; 10];
    for r in 1..=6 {
        for m in (0..=r).step_by(2) {
            if 2 * r - m > 6 {
                continue;
            }
            for l in 1..1u64 << r {
                for d in 0..1u64 << r {
                    let swap = (((d & 0x15) << 1) | ((d & 0x2a) >> 1)) & ((1 << m) - 1);
                    if swap == l {
                        continue;
                    }
                    let mut u = Code::default();
                    for i in 0..r {
                        let b = 1 << if i < m { i } else { m + (i - m) * 2 };
                        u.row |= (b | ((l >> i & 1) << 6)) << (i * 7);
                        u.shift |= b * (d >> i & 1)
                    }
                    let (domain, shift) = u.map(space);
                    let e = Effect::from_table(6, domain, shift as u8);
                    for t in 1..=10 {
                        let size = c.count(t, &e) as u64;
                        peak[t - 1] = peak[t - 1].max(size);
                        let geo = [r, m, l, d];
                        let mut push = |j: u64| {
                            let sample = if j < size && (t == 10 || cases.len().is_multiple_of(11))
                            {
                                c.pop(t, &e, j as u128)
                            } else {
                                None
                            };
                            cases.push(Query {
                                input: Code { j, ..u },
                                t,
                                size,
                                geo,
                                sample,
                            })
                        };
                        push(size); // first padding position, including unoccupied effects
                        if size != 0 {
                            push(0);
                            if size > 1 {
                                push(size - 1)
                            }
                            if size > 2 {
                                push(((domain ^ shift).wrapping_mul(15994707)) % size)
                            }
                        }
                    }
                }
            }
        }
    }
    assert_eq!(
        peak,
        [
            1,
            2,
            8,
            128,
            12288,
            5308416,
            327942144,
            13714587648,
            496537436160,
            16862860541952
        ]
    );
    cases
}

#[test]
fn all_coordinate_data() {
    let s = Scan::build();
    let w = Weights::build(&s);
    let pop = lower(&s, &w, true);
    let push = lower(&s, &w, false);
    let v = Space::new(6);
    let mut counter = Counter::default();
    let cases = geometries(&v, &mut counter);
    let mut refs = 0;
    let mut success = 0;
    let mut checked = 0usize;
    let mut negatives = Vec::new();
    for chunk in cases.chunks(4096) {
        let pops: Vec<_> = chunk.iter().map(|q| q.input.fields(q.t, 0)).collect();
        let back = execute(&pop, true, &pops);
        let mut valid = vec![];
        let mut requests = vec![];
        for (q, o) in chunk.iter().zip(&back) {
            assert_eq!(o.geo, q.geo);
            assert_eq!(o.total, q.size, "{q:?}");
            assert_eq!(o.ok, q.input.j < q.size);
            if !o.ok {
                continue;
            }
            let mut z = q.input.j;
            let mut bound = o.total;
            for (k, &l) in o.left.iter().enumerate() {
                assert!(l <= bound);
                assert_eq!(o.route >> k & 1, u64::from(z >= l));
                if z >= l {
                    z -= l;
                    bound -= l
                } else {
                    bound = l
                }
            }
            assert_eq!((z, bound), (o.code.j, o.width));
            assert!(z < bound);
            let (domain, shift) = o.code.map(&v);
            let next = v
                .act(
                    exterior07::Effect {
                        domain,
                        shift: shift as u8,
                    },
                    o.a as u8,
                )
                .unwrap();
            assert_eq!(q.input.map(&v), (next.domain, next.shift as u64));
            if let Some((prior, k, a)) = &q.sample {
                assert_eq!(
                    ((domain, shift), o.code.j, o.a),
                    (prior.describe(6), *k as u64, *a)
                );
                assert_eq!(counter.count(q.t - 1, prior) as u64, o.width);
                refs += 1
            }
            valid.push((q, o));
            requests.push(o.code.fields(q.t, o.a));
            if checked.is_multiple_of(53) {
                negatives.extend([
                    o.code.fields(q.t, 0),
                    o.code.fields(0, o.a),
                    o.code.fields(11, o.a),
                    Code {
                        j: o.width,
                        ..o.code
                    }
                    .fields(q.t, o.a),
                    Code { row: 64, ..o.code }.fields(q.t, o.a),
                ]);
            }
            checked += 1;
        }
        for ((q, o), f) in valid.into_iter().zip(execute(&push, false, &requests)) {
            assert!(f.ok);
            assert_eq!(f.code, q.input);
            assert_eq!(f.route, o.route);
            assert_eq!(f.left, o.left);
            assert_eq!(f.geo, o.geo);
            assert_eq!((f.width, f.total), (o.width, o.total));
            success += 1
        }
    }
    // Legal first actor followed by a miss on the newly restricted domain.
    // Force an inconsistent equation by supplying a prior with B(shift,actor)=1
    // and a conflicting restriction.
    let u = Code {
        row: 65 | (66 << 7),
        shift: 1,
        j: 0,
    };
    // This particular shape has actor 2 blocked at every start.
    negatives.push(u.fields(4, 2));
    assert!(execute(&push, false, &negatives).iter().all(|o| !o.ok));
    assert!(refs > 10000);
    assert_eq!(success, checked);
    println!(
        "{} pop queries, {} accepted round trips, {} direct 07B selections, {} extra push refusals",
        cases.len(),
        success,
        refs,
        negatives.len()
    );
}
