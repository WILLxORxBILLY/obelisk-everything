"""Check a fresh checkout and replay the composed native program."""

import argparse
import os
from pathlib import Path
import re
import subprocess
import sys
import tempfile


ROOT = Path(__file__).resolve().parents[2]
FUNDAMENTAL = "20261222-repo-obelisk-obl-foundations/fundamental-9d56c052"
SPARSE_PATHS = ("canonical", FUNDAMENTAL)
RUST_VERSION = "1.88.0"


def version(command):
    try:
        value = subprocess.run(
            command, cwd=ROOT, capture_output=True, text=True, check=True, timeout=15
        )
    except (OSError, subprocess.SubprocessError):
        return None
    return value.stdout.strip() or None


def doctor():
    """Report prerequisites without fetching or writing files."""
    problems = []
    commit = version(["git", "rev-parse", "--verify", "HEAD"])
    git_version = version(["git", "--version"])
    print(f"Git: {git_version or 'unavailable'}")
    print(f"Checkout: {commit or 'unavailable'}")
    print(f"Python: {sys.version.split()[0]} (reference 3.12)")
    if not commit:
        problems.append("Run from a Git checkout with Git on PATH.")
    if sys.version_info < (3, 10):
        problems.append("Use Python 3.10 or newer for this bootstrap. The reference is 3.12.")

    rust_ready = True
    for tool in ("rustc", "cargo"):
        output = version([tool, "--version"])
        print(f"{tool}: {output or 'unavailable'}")
        if output is None or not re.match(rf"^{tool} {re.escape(RUST_VERSION)}(?:\s|$)", output):
            rust_ready = False
    if not rust_ready:
        problems.append(
            f"Select Rust and Cargo {RUST_VERSION} on PATH. With rustup, run "
            f"`rustup toolchain install {RUST_VERSION} --profile minimal` and "
            f"`export RUSTUP_TOOLCHAIN={RUST_VERSION}`."
        )

    required_files = (
        "canonical/tools/replay.py",
        "canonical/fixture/closure.obl",
        "canonical/obelisk-core-stand-in/Cargo.toml",
        f"{FUNDAMENTAL}/rust/Cargo.lock",
        f"{FUNDAMENTAL}/rust/src/main.rs",
    )
    missing = [name for name in required_files if not (ROOT / name).is_file()]
    examples = sorted((ROOT / FUNDAMENTAL / "examples").glob("*.obl"))
    if len(examples) != 5:
        missing.append(f"{FUNDAMENTAL}/examples (five programs expected)")
    for example in examples:
        name = f"{FUNDAMENTAL}/certs/{example.stem}.receipt.json"
        if not (ROOT / name).is_file():
            missing.append(name)
    if missing:
        print("Missing inputs:")
        for name in missing:
            print(f"  {name}")
        problems.append(f"From the checkout root run `git sparse-checkout add {' '.join(SPARSE_PATHS)}`.")

    if problems:
        sys.stdout.flush()
        for problem in problems:
            print(problem, file=sys.stderr)
        return False
    print("Checkout and tool versions are ready. The native build checks linker and crate availability.")
    return True


def proof_check():
    import shutil
    with tempfile.TemporaryDirectory(prefix="obelisk-proof-") as tmp:
        for unit in ("Guarded", "Composition"):
            source = unit + ".lean"
            shutil.copyfile(ROOT / "canonical/fixture" / source, Path(tmp) / source)
            report = subprocess.check_output(
                ["lean", "--trust=0", "-DwarningAsError=true", "-o", unit + ".olean", source],
                cwd=tmp, env=dict(os.environ, LEAN_PATH=tmp), text=True)
            if unit == "Composition":
                lines = [s for s in report.splitlines() if s.startswith("'Composition.")]
                if (len(lines) != 15 or sum(s.endswith("does not depend on any axioms") for s in lines) != 11
                        or sum(s.endswith("depends on axioms: [propext]") for s in lines) != 2
                        or sum(s.endswith("depends on axioms: [propext, Quot.sound]") for s in lines) != 2):
                    raise ValueError("Unexpected Composition axiom report")
                print(report, end="")


def smoke(output=None):
    # Import the repository's replay functions under -I without writing a .pyc.
    os.chdir(ROOT)
    sys.dont_write_bytecode = True
    sys.path.insert(0, str(ROOT / "canonical/tools"))
    import replay
    import guarded
    import port_fusion
    import compose

    with tempfile.TemporaryDirectory(prefix="obelisk-bootstrap-") as directory:
        replay.WORK = Path(directory)
        replay.RUST = replay.WORK / "w/fundamental/rust"
        target = replay.RUST / "target"
        replay.BIN = target / "debug/obelisk-lang"
        os.environ["CARGO_TARGET_DIR"] = str(target)
        replay.build()
        replay.fixture()
        guarded.check()
        port_fusion.check()
        records = {p.name: replay.result(p) for p in sorted(compose.FIXTURES.glob("*.obl"))}
        compose.run(records, output)
    print("PASS native bootstrap. Five archived results, nine closure reversals and eight delivery reversals, 449 port and fusion reversals.")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    modes = parser.add_mutually_exclusive_group()
    modes.add_argument("--doctor", action="store_true", help="check inputs and tool versions")
    modes.add_argument("--sparse-paths", action="store_true", help="print the two initial checkout paths")
    parser.add_argument("--receipt", type=Path, help="write regenerated program and trace in a new directory")
    parser.add_argument("--lean", action="store_true", help="check Guarded and Composition with Lean 4.15")
    args = parser.parse_args()
    if args.sparse_paths:
        print(*SPARSE_PATHS, sep="\n")
        return 0
    if not doctor():
        return 1
    if args.doctor:
        return 0
    sys.stdout.flush()
    try:
        if args.lean:
            proof_check()
        smoke(args.receipt.resolve() if args.receipt else None)
    except (OSError, ValueError, subprocess.SubprocessError) as exc:
        print(f"Native bootstrap failed. {exc}", file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
