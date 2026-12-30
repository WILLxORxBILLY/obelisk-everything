"""Check the byte-exact Chain.lean extract in Algorithm.lean, or emit its prefix."""
import argparse
from hashlib import sha256
from pathlib import Path
import subprocess
import sys

HERE = Path(__file__).resolve().parent
PIN = "02fdb3f4ddc2cf0e479339bf4376e797d3f98c77"
SOURCE = "algorithm-20261223/checks/lean/Chain.lean"
BLOB = "3d259c49fcdc3b26b7f96730de3fd7c4fe892601"
SHA = "9d97d7f5bc3cebfdcd591bef758ae0a5da6fc37213881da1dc4e4b32121a468a"
EXTRACT_SHA = "5e048a6019f0836e553276427794014e713144e0e85266fadb5fc6c0e475e9f5"
# Inclusive, one-based source line numbers. Keep the original section scopes.
RANGES = [(6, 6), (1295, 1297), (1406, 1406), (8250, 8263),
          (8267, 8271), (8369, 8369), (8741, 8745), (8911, 8911), (10815, 10815)]
HEADER = b"import Protected\n\nnamespace ForkBeal.Algorithm\n\n-- Begin Chain.lean extract (algorithm.py)\n"
FOOTER = b"-- End Chain.lean extract\n"


def git(*args):
    return subprocess.check_output(["git", "--no-replace-objects", *args], cwd=HERE)


def digest(data):
    return sha256(data).hexdigest()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--emit", action="store_true", help="print the exact Lean file prefix")
    args = parser.parse_args()
    ref = PIN + ":" + SOURCE
    if git("rev-parse", ref).decode().strip() != BLOB:
        raise SystemExit("unexpected source blob")
    source = git("cat-file", "blob", ref)
    if digest(source) != SHA:
        raise SystemExit("unexpected source hash")
    lines = source.splitlines(keepends=True)
    extract = b"".join(b"".join(lines[i-1:j]) for i, j in RANGES)
    if digest(extract) != EXTRACT_SHA:
        raise SystemExit("unexpected extract hash")
    prefix = HEADER + extract + FOOTER
    if args.emit:
        sys.stdout.buffer.write(prefix)
        return
    lean = (HERE / "Algorithm.lean").read_bytes()
    if not lean.startswith(prefix):
        raise SystemExit("Algorithm.lean prefix differs from the pinned extract")
    print("source", ref)
    print("git blob", BLOB)
    print("source SHA256", SHA)
    print("lines", ", ".join(f"{i}-{j}" if i != j else str(i) for i, j in RANGES))
    print("extract SHA256", digest(extract))
    print("Algorithm.lean prefix verified byte for byte")


if __name__ == "__main__":
    main()
