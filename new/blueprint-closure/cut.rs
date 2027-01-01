//! Optional separately paid stop at a compiler checkpoint. It never issues a missing command.
//! Use ONLY on the generated, verified straight-line contact programs. No exception cleanup implied.
use obelisk_fundamental::{
    compile_and_check,
    engine::{Runtime, Val},
};
fn main() {
    for path in std::env::args().skip(1) {
        let s = std::fs::read_to_string(&path).unwrap();
        let (program, env) = compile_and_check(&s).unwrap();
        let mut rt = Runtime::new(&env);
        let mut opportunities = 0;
        let mut done = false;
        let name = std::path::Path::new(&path)
            .file_stem()
            .unwrap()
            .to_str()
            .unwrap();
        let mut steps = 0;
        for d in &program.declarations {
            if d.name.starts_with("role") {
                opportunities += 1;
            }
            let v = rt.eval_term(&d.value).unwrap();
            steps += 1;
            let stop = d.name.starts_with("check") && matches!(v, Val::Bit(0));
            rt.vals.insert(d.name.clone(), v);
            if stop {
                println!(
                    "{name} STOP {}, {opportunities} issued, {steps} assignments retained",
                    d.name
                );
                done = true;
                break;
            }
        }
        if !done {
            if let Val::List(row) = &rt.vals["packet"] {
                assert!(matches!(row[0], Val::Bit(1)));
            } else {
                panic!("bad packet")
            }
            assert!(matches!(rt.vals["closed"], Val::Bit(0)));
            println!("{name} CLOSE {opportunities} issued, {steps} assignments");
        }
    }
}
