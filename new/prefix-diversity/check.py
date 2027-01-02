from itertools import product
import json
import os
from pathlib import Path
import subprocess
import tempfile

log = Path("counts.txt").read_text().splitlines()
cases = {10: {2:[31,48,63], 3:[31,48,63,480], 4:[31,292,480]},
         9: {2:[12,15,24,25,28,31], 3:[12,15,24,25,28,31,240,243],
             4:[12,15,146,240,243]}}
pairs = []
for d, expected in cases.items():
    rows = {j: [] for j in range(1,d+1)}
    for line in log:
        if line.startswith(f"survivor {d} "):
            _, _, j, p = line.split()
            rows[int(j)].append(int(p))
    for j, ps in rows.items():
        assert f"row {d} {j} {len(ps)}" in log
        for a,b in product(ps,repeat=2):
            pairs.append((j,a << (10-d),b << (10-d)))
    assert {j: ps for j, ps in rows.items() if ps} == expected
assert all(f"base {j} 0" in log for j in range(1,13))
assert all(f"late {d} 0" in log for d in range(7,11))
assert "late 6 1" in log
assert len(pairs) == 159
def digit(p, i):
    return (p >> (10-i)) & 1
def run(path):
    return subprocess.run([os.environ["B"], "run", path], capture_output=True, text=True)
for name in "EU":
    header = Path("../oriented-contact/"+name+"8.obl").read_text().splitlines()[0]
    lines = [header.replace("Square", "Diversity")]
    lines.append("read one = "+str([1]*len(pairs)))
    lines.append("read prev0 = other(one,one)")
    for i in range(1,4):
        for label, side in [("a",1),("b",2)]:
            xs = [digit(v[side],i) if i<v[0] else 0 for v in pairs]
            lines.append(f"read {label}{i} = {xs}")
        lines.append(f"read delta{i} = other(a{i},b{i})")
        lines.append(f"read prev{i} = other(other(prev{i-1},delta{i}),change(prev{i-1},delta{i}))")
    for label, side in [("x",1),("y",2)]:
        xs = [digit(v[side],v[0]) for v in pairs]
        lines.append(f"read {label} = {xs}")
    lines += ["read fork = other(x,y)", "read same = other(one,prev3)",
              "read sibling = change(same,fork)", "prove force(one,1,sibling,0)"]
    src = "\n".join(lines)+"\n"
    path = Path(name+".obl")
    if os.getenv("REBUILD_OBL") == "1":
        path.write_text(src)
    assert path.read_text() == src
    r = run(path)
    assert not r.returncode and json.loads(r.stdout)["payload"]["result"]["all_satisfied"],r.stderr
    with tempfile.TemporaryDirectory() as tmp:
        for change in [src.replace("other(x,y)","other(x,other(one,y))"),
                       src.replace("other(one,prev3)","other(one,prev0)")]:
            bad = Path(tmp)/"bad.obl"
            bad.write_text(change)
            r = run(bad)
            assert r.returncode and "did not match" in (r.stdout+r.stderr).lower()
    print(name, len(pairs), "ordered pairs, no siblings, two mutations rejected")
