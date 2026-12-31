"""Which Lean rows rest on the comparison-structure axioms (my own script; reads only files of this folder).
Reads section 1.19 of ALGORITHM.md (each row's theorem names) and lean/Deps.log (each theorem's direct uses of my
other theorems, computed by Lean from the proof terms; see lean_deps.py). Follows the uses to the bottom and reports,
for every row, whether any of its theorems reaches one of the 7 axioms of the comparison structure."""
import os, re, sys
HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
AXIOMS = {'Comparison.' + a for a in ('B_add_left', 'B_self', 'B_symm', 'add_assoc', 'add_comm', 'add_self', 'add_zero')}
deps = {}
for line in open(os.path.join(HERE, 'lean', 'Deps.log'), encoding='utf-8'):
    m = re.match(r'(\S+) <- \[(.*)\]$', line.strip())
    if m: deps[m.group(1)] = [x.strip() for x in m.group(2).split(',') if x.strip()]
t = open(os.path.join(ROOT, 'ALGORITHM.md'), encoding='utf-8').read()
sec = t[t.index('## 1.19'):t.index('## 1.20')]
rows = {}
for line in sec.splitlines():
    m = re.match(r'\| (\d+) \| (.*?) \|', line)
    if not m: continue
    names, prefix = [], ''
    for n in re.findall(r'`([^`]+)`', m.group(2)):
        if '.' in n: prefix = n.rsplit('.', 1)[0] + '.'; names.append(n)
        else: names.append(prefix + n)
    rows[int(m.group(1))] = names
def resolve(n):
    if n in deps: return n
    tail = n.rsplit('.', 1)[-1]
    cands = [k for k in deps if k == tail or k.endswith('.' + tail)]
    return cands[0] if len(cands) == 1 else None
memo = {}
def reaches(n, seen=None):
    if n in memo: return memo[n]
    seen = seen or set()
    if n in AXIOMS: return True
    seen.add(n)
    r = any(reaches(d, seen) for d in deps.get(n, []) if d not in seen)
    memo[n] = r; return r
ax, plain, unresolved = [], [], []
for r in sorted(rows):
    res = [resolve(n) for n in rows[r]]
    if any(x is None for x in res): unresolved.append((r, [n for n, x in zip(rows[r], res) if x is None]))
    (ax if any(reaches(x) for x in res if x) else plain).append(r)
def ranges(xs):
    out, i = [], 0
    while i < len(xs):
        j = i
        while j + 1 < len(xs) and xs[j + 1] == xs[j] + 1: j += 1
        out.append(str(xs[i]) if i == j else f"{xs[i]} to {xs[j]}" if j > i + 1 else f"{xs[i]}, {xs[j]}"); i = j + 1
    return ', '.join(out)
print(f"rows: {len(rows)}; theorems named in them: {sum(len(v) for v in rows.values())}")
print(f"resting on the comparison axioms ({len(ax)} rows): {ranges(ax)}")
print(f"resting on no axiom of the comparison structure ({len(plain)} rows): {ranges(plain)}")
print("names not found in Deps.log:", unresolved if unresolved else "none")
