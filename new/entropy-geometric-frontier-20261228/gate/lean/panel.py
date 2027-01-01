"""Verify that the Lean literal addresses and turns are those published on Jan 1."""
from pathlib import Path
from hashlib import sha256
import json
import sys

data=Path(sys.argv[1]).read_bytes()
assert sha256(data).hexdigest()=="56bc1e2a6efaa83af07219fa5873c89551ed60f3d8e8961457fd6206f71c0f87"
c=json.loads(data)["simultaneous"]
assert len(c)==10
rows=[]
for t in c:
    bank={'E':'false','U':'true'}[t['tag']]
    rows.append(f"  ⟨{bank}, {t['h']}, {list(map(tuple,t['ops']))}, {t['final']}⟩")
print("def layouts : List Layout := [\n"+",\n".join(rows)+"]")
