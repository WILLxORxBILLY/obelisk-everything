"""Build the pinned native evaluator in scratch and check the archived controls."""
from pathlib import Path
import hashlib, json, os, subprocess, sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
PIN = "40b85a58275272ba094c78797fd6b204e1c877b2"
def sha(b):
    return hashlib.sha256(b).hexdigest()

def inputs(name):
    for line in (HERE / "archive" / (name + ".sha256")).read_text().splitlines():
        digest, path = line.split("  ", 1)
        f = ROOT / path
        b = f.read_bytes() if f.is_file() else subprocess.check_output(
            ["git", "show", PIN + ":" + path], cwd=ROOT)
        if sha(b) != digest:
            raise ValueError(path)
        yield Path(path), b

def run(binary, f):
    data = json.loads(subprocess.check_output([binary, "run", f]))["payload"]
    results = data["result"]
    js = results["judgments"]
    if (data["input"]["source_sha256"] != sha(f.read_bytes()) or not js
        or not results["all_satisfied"] or not all(j["satisfied"] for j in js)):
        raise ValueError(f)
    return len(js), sha(json.dumps(data,sort_keys=True,separators=(",",":")).encode())

def build(work):
    work.mkdir(parents=True, exist_ok=False)
    for p, b in inputs("engine"):
        if "fundamental-9d56c052" in p.parts:
            dest = work / "w" / "fundamental" / Path(*p.parts[3:])
        else:
            dest = work / "obelisk-v8/rust/crates/obelisk-core" / Path(*p.parts[3:])
        dest.parent.mkdir(parents=True, exist_ok=True)
        dest.write_bytes(b)
    subprocess.run(["cargo", "build", "--quiet", "--locked"], check=True,
        env=dict(os.environ, CARGO_TARGET_DIR=str(work / "target")),
        cwd=work / "w/fundamental/rust")
    return work / "target/debug/obelisk-lang"

def baseline(binary, work):
    list(inputs("sources"))
    rows = []
    total = 0
    for p, b in inputs("programs"):
        f = work / "programs" / Path(*p.parts[3:])
        f.parent.mkdir(parents=True, exist_ok=True)
        f.write_bytes(b)
        n, digest = run(binary, f)
        total += n
        rows.append(f"{f.relative_to(work/'programs')}\t{n}\t{digest}")
    if len(rows) != 77:
        raise ValueError("incomplete archive")
    print("program\tjudgments\tcanonical_payload_sha256")
    print(*rows, sep="\n")
    print(f"TOTAL\t{total}\t{len(rows)} programs")

if __name__ == "__main__":
    work = Path(sys.argv[1]).resolve()
    baseline(build(work), work)
