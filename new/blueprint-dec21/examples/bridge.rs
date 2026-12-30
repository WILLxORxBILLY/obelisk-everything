//! Two separate processes, with the checkpoint as their only dynamic link.
use blueprint::{Actual, Edge, Exchange, Force, Independent, Record};
use serde_json::json;
use std::io::{self, Read};

const SCHEMA: &str = "1102:ABC/8 half-sites each;normalized;mode j=(j,2-j,j)";
const X: [usize; 4] = [1, 1, 0, 1];
const Y: [usize; 4] = [1, 1, 0, 2];

fn alternatives(link: &Exchange, from: u32, remember: bool) -> Vec<Edge> {
    [2, 0, 3]
        .into_iter()
        .enumerate()
        .map(|(j, w)| {
            link.joint(from, if remember { j as u32 } else { 0 }, &[j, 2 - j, j], w)
                .unwrap()
        })
        .collect()
}
fn main() {
    let args: Vec<_> = std::env::args().skip(1).collect();
    match args.first().map(String::as_str) {
        Some("prepare") => {
            let link = Exchange::between(&X, &Y).unwrap();
            let mut fast = Independent::new(24);
            let mut independent = Record::origin(24);
            for sector in [0, 8, 16] {
                link.append(&mut fast, sector);
                independent = link.uniform(&independent, sector);
            }
            let condition = [(4, false)];
            let q = [(13, true)];
            assert_eq!(independent.total().count, 27u32.into());
            assert_eq!(fast.force(&condition, &q), Force::Both);
            assert_eq!(independent.keep(&condition).ask(&q).force(), Force::Both);
            let joint = Record::origin(24).step(&alternatives(&link, 0, true));
            let kept = joint.keep(&condition);
            assert_eq!(kept.ask(&q).force(), Force::Is);
            assert_eq!(kept.modes(), 2);
            eprintln!("1101 -> 1102; A[4]=0; B[5]=1 independent Both, linked Is");
            println!("{}", kept.save(SCHEMA));
        }
        Some("resume") => {
            let mut input = String::new();
            io::stdin().read_to_string(&mut input).unwrap();
            let kept = Record::load(SCHEMA, input.trim_end()).expect("wrong checkpoint");
            assert_eq!(kept.width(), 24);
            let back = Exchange::between(&Y, &X).unwrap();
            let reuse: Vec<_> = (0..3)
                .map(|j| back.joint(j as u32, 0, &[j, 2 - j, j], 1).unwrap())
                .collect();
            let renew: Vec<_> = (0..3).flat_map(|m| alternatives(&back, m, false)).collect();
            let home: Vec<_> = (0..24).map(|i| (i, false)).collect();
            let same = kept.step(&reuse);
            let fresh = kept.step(&renew);
            for (op, r) in [("reuse", &same), ("renew", &fresh)] {
                let a = r.ask(&home);
                let total = r.total();
                eprintln!(
                    "{op} -> 1101; return {:?}, paths {}/{}, mass {}/{}",
                    a.force(),
                    a.yes.count,
                    total.count,
                    a.yes.mass,
                    total.mass
                );
            }
            println!(
                "{}",
                json!({"reuse":same.save("1101/ABC"), "renew":fresh.save("1101/ABC")})
            );
        }
        Some("enact") => {
            let link = Exchange::between(&X, &Y).unwrap();
            let j = args
                .get(1)
                .expect("supply index 0, 1 or 2")
                .parse()
                .unwrap();
            let actual = Actual::origin(24)
                .enact(&alternatives(&link, 0, true), j)
                .expect("invalid index");
            println!(
                "supplied j={j}, satisfies A[4]=0: {}, state {:?}",
                actual.observes(&[(4, false)]),
                actual.state()
            );
        }
        _ => panic!("prepare | resume | enact INDEX"),
    }
}
