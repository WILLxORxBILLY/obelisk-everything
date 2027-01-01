"""Independent Lean kernel checks. Run with python3 replay.py in a Lean 4.36.0 environment."""
from pathlib import Path
import os, sys, re, subprocess, tempfile

here = Path(__file__).resolve().parent
lean = os.environ.get("LEAN", "lean")
modules = ["Streams", "Crossing", "Fragments", "Bound", "Relabel", "Triple", "Imbalance", "Hole"]
allowed = {"propext", "Classical.choice", "Quot.sound"}
record = here / "axioms.txt"

def run(work, *args):
    result = subprocess.run([lean,*args], cwd=here, text=True,
                            env=dict(os.environ, LEAN_PATH=work),
                            stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
    if result.returncode:
        sys.exit(result.stdout or f"Lean exited with code {result.returncode}")
    return result.stdout

def check(work, module):
    path = here / (module + ".lean")
    source = path.read_text()
    if re.search(r"\b(sorry|admit|axiom|native_decide|sorryAx)\b", source):
        sys.exit(f"Unexpected declaration or tactic in {module}")
    goals = re.findall(r"^#print axioms ([\w.]+)$", source, re.M)
    output = run(work, "-j2", "-s", "160000", "-o", str(Path(work)/(module+".olean")), path.name)
    lines = output.strip().splitlines()
    if not goals or len(goals) != len(lines):
        sys.exit(output or f"No checks for {module}")
    for goal, line in zip(goals, lines):
        if line == f"'{goal}' does not depend on any axioms":
            continue
        match = re.fullmatch(r"'" + re.escape(goal) + r"' depends on axioms: \[(.*)\]", line)
        if not match or not set(match[1].split(", ")).issubset(allowed):
            sys.exit(f"Unexpected Lean output in {module} for {goal}\n{line}")
    print(f"{module}  {len(lines)} checks", flush=True)
    return lines

if __name__ == "__main__":
    if sys.argv[1:] not in ([], ["--record"]):
        sys.exit("usage: python3 replay.py [--record]")
    with tempfile.TemporaryDirectory(prefix="symbolic-lean-") as work:
        version = run(work, "--version").strip()
        print(version)
        if "version 4.36.0," not in version:
            sys.exit("Use Lean 4.36.0 for exact output.")
        receipt = [line for name in modules for line in check(work, name)]
    text = "\n".join(receipt) + "\n"
    if sys.argv[1:]:
        record.write_text(text)
    elif text != record.read_text():
        sys.exit("Lean output differs from axioms.txt")
    print(f"PASS  {len(receipt)} theorem receipts")
    actual = subprocess.check_output([sys.executable,"-B","delta.py"],cwd=here)
    if actual != (here/"delta.log").read_bytes():
        sys.exit("Signed coefficient replay changed")
    print("PASS signed imbalance arithmetic and omission controls")
    actual = subprocess.check_output([sys.executable,"-B","hole.py"],cwd=here)
    if actual != (here/"hole.log").read_bytes():
        sys.exit("One-hole count replay changed")
    print("PASS unrestricted-quota signed counts in the stated guard families")
