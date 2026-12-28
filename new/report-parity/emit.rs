// Call the archived library. The replay script checks the import adjustment.
use obelisk_fundamental::{compile_and_run, lean_cert::emit_lean_certificate};
fn main() {
    let file = std::env::args().nth(1).expect("give a .obl file");
    let src = std::fs::read_to_string(file).unwrap();
    let (_, env, report) = compile_and_run(&src).unwrap();
    assert!(report.all_satisfied);
    print!("{}", emit_lean_certificate(&env, &report));
}
