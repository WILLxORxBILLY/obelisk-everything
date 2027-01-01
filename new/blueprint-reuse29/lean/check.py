"""Recheck every theorem with plain Lean. No project, Mathlib or network."""
import hashlib, os, pathlib, re, subprocess, sys, tempfile

root = pathlib.Path(__file__).resolve().parent
lean = os.environ.get("LEAN", "lean")
approved = {"propext", "Quot.sound", "Classical.choice"}
total = 0
version = subprocess.check_output([lean, "--version"], text=True).strip()
if "4.36.0" not in version:
    raise SystemExit("Expected Lean 4.36.0")
receipt = "Lean 4.36.0, Std\n"
with tempfile.TemporaryDirectory() as temp:
    for stem in ("Residual", "Reverse", "Transport", "Compiler", "Limits"):
        filename = stem + ".lean"
        data = (root / filename).read_bytes()
        text = data.decode("utf-8")
        if re.search(r"\b(sorry|admit|native_decide|axiom|sorryAx)\b", text):
            raise SystemExit("Disallowed construct")
        names = []
        ns = []
        for line in text.splitlines():
            if line.startswith("namespace "):
                ns.append(line.split()[1])
            if line.startswith("end ") and line.split()[1] in {"Queries","Receipts","Conditioning"}:
                continue
            if line.startswith("end "):
                if line.split()[1] != ns.pop():
                    raise SystemExit("Mismatched namespace")
            if line.startswith("theorem "):
                names.append(".".join(ns + [line.split()[1]]))
        if not names or ns:
            raise SystemExit("Missing theorem or open namespace")
        (pathlib.Path(temp) / filename).write_bytes(data + b"\n" + b"".join(
            f"#print axioms {name}\n".encode() for name in names))
        p = subprocess.run([lean, "-j2", "-s", "160000", "-o", stem+".olean", filename],
                           cwd=temp, capture_output=True, text=True,
                           env=dict(os.environ, LEAN_PATH=temp))
        lines = p.stdout.splitlines()
        if p.returncode or p.stderr or len(lines) != len(names):
            raise SystemExit(p.stdout + p.stderr)
        for name, line in zip(names, lines):
            if line == f"'{name}' does not depend on any axioms":
                continue
            m = re.fullmatch("'" + re.escape(name) + r"' depends on axioms: \[(.*)\]", line)
            if not m or not set(m[1].split(", ")) <= approved:
                raise SystemExit("Unexpected dependency or diagnostic " + line)
        receipt += f"\n{filename} SHA-256 {hashlib.sha256(data).hexdigest()}\n" + p.stdout
        print(filename, len(names), "kernel checks passed", flush=True)
        total += len(names)
target = root / "receipts.log"
if sys.argv[1:] == ["--record"]:
    target.write_text(receipt)
elif sys.argv[1:] or target.read_text() != receipt:
    raise SystemExit("Bad arguments or receipt mismatch")
print("Total", total, "theorems. All dependencies approved.")
