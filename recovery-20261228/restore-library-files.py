#!/usr/bin/env python3
"""Verify and reconstruct original Library files in a new output directory."""
import argparse, hashlib, json
from pathlib import Path
p=argparse.ArgumentParser()
p.add_argument("output", type=Path)
args=p.parse_args()
base=Path(__file__).resolve().parent
dest=args.output.resolve()
if dest==base or base in dest.parents:
    raise SystemExit("Output must be outside the recovery bank")
dest.mkdir(parents=True, exist_ok=True)
rows=json.loads((base/"LIBRARY-BYTE-RECEIPTS.json").read_text())
for r in rows:
    name=r["name"]
    if Path(name).name!=name: raise ValueError(name)
    output=dest/name
    if output.exists(): raise FileExistsError(output)
    data=b"".join((base/x).read_bytes() for x in r["paths"])
    if len(data)!=r["size"] or hashlib.sha256(data).hexdigest()!=r["sha256"]: raise ValueError(name)
    output.write_bytes(data)
print(f"Verified and reconstructed {len(rows)} originals")
