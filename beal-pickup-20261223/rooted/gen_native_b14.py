"""The B14 chain of sections 8 to 8d as native .obl.
 Readings_*.obl  (8d): of the non-constant readings of period at most 4, only 0011 meets F16 fibre by
                 fibre (every value of 'now' leaves 'next' free) and is covered by one added reading (F15).
 Orders.obl      the order of every word of one to three F18 turns, one representative per type (the
                 21 types of quarter_turn_types.py): proved w^k = identity on every port, and not at k/p.
 Witness_*.obl   each order-4 type (independent actors, connected comparisons) makes 0011.
Python chooses the representatives and writes them as other() of ports; every judgment is .obl."""
import os, sys
from itertools import product
from functools import reduce
OUT = os.path.dirname(os.path.abspath(__file__))
m = 3; ports = [f"{c}{i}" for i in range(1, m + 1) for c in "ef"]
D = [[0] * 6 for _ in range(6)]
for i in range(m): D[2*i][2*i+1] = D[2*i+1][2*i] = 1
def head(name): return f"model {name} {{\n  port [{','.join(ports)}]\n  compare = {D}\n}}\n".replace(", ", ",")
def expr(v):
    names = [ports[j] for j in range(6) if (v >> j) & 1]
    if not names: return "other(e1,e1)"
    e = names[-1]
    for n in reversed(names[:-1]): e = f"other({n},{e})"
    return e
def B(x, y): return sum(((x >> 2*i) & 1) * ((y >> (2*i+1)) & 1) ^ ((x >> (2*i+1)) & 1) * ((y >> 2*i) & 1) for i in range(m)) % 2
def T(a, x): return x ^ (a if B(a, x) else 0)
def g(word, x):
    for a in reversed(word): x = T(a, x)
    return x
def W(name):
    open(os.path.join(OUT, name[0]), "w").write("".join("// " + c + "\n" for c in name[1]) + name[2])

# 1. readings (8d)
for r in ["01", "001", "011", "0001", "0111", "0011"]:
    P = len(r); s = [int(c) for c in r]
    nxt = s[1:] + s[:1]; bef = s[-1:] + s[:-1]
    body = f"model Reading{r} {{ case [{','.join(f'p{i}' for i in range(P))}] }}\n"
    body += f"read now = {s}\nread next = {nxt}\nread before = {bef}\n".replace(" ", "").replace("read", "read ").replace("=", " = ")
    js = []
    for v in (0, 1):
        free = len({nxt[i] for i in range(P) if s[i] == v}) == 2
        js.append(f"{'prove' if free else 'refute'} force(now,{v},next,\"free\")")
    js.append("prove covers([now,before],next)" if len({(s[i], bef[i], nxt[i]) for i in range(P)}) == len({(s[i], bef[i]) for i in range(P)}) else "refute covers([now,before],next)")
    W((f"Reading_{r}.obl", [f"Section 8d. The periodic reading {r} (case p_i = position i of one period).",
       "F16 fibre by fibre: does each value of 'now' leave 'next' free? F15: do 'now' and 'before' cover 'next'?",
       "Only 0011 proves all three."], body + "\n".join(js) + "\n"))

# 2. orders of the 21 types
N = 64
def relations(word):
    k = len(word)
    return tuple(sorted(mask for mask in range(1, 1 << k) if not reduce(lambda u, i: u ^ (word[i] if (mask >> i) & 1 else 0), range(k), 0)))
types = {}
for k in (1, 2, 3):
    for word in product(range(1, N), repeat=k):
        key = (k, tuple(B(word[i], word[j]) for i in range(k) for j in range(i + 1, k)), relations(word))
        types.setdefault(key, word)
def order(word):
    k = 1
    while any(reduce(lambda x, _: g(word, x), range(k), 1 << e) != 1 << e for e in range(6)): k += 1
    return k
body = head("Orders") + "unit = other(e1,other(e1,e1))\n"
body += f"case P = [{','.join(ports)}]\n" + "".join(f"read p_{q} = compare({q},P)\n" for q in ports) + "read one = [1,1,1,1,1,1]\n"
js = []; table = []
for n, (key, word) in enumerate(sorted(types.items()), 1):
    t = f"t{n:02d}"; k = order(word)
    for i, a in enumerate(word, 1): body += f"{t}a{i} = {expr(a)}\n"
    def step(z): return reduce(lambda acc, i: f"turn({t}a{i},{acc})", reversed(range(1, len(word) + 1)), z)
    for e in ports:
        prev = e
        for j in range(1, k + 1):
            body += f"{t}_{e}_{j} = {step(prev)}\n"; prev = f"{t}_{e}_{j}"
    for j in sorted({k} | {k // p for p in (2, 3) if k % p == 0}):
        body += f"case {t}_W{j} = [{','.join(f'{t}_{e}_{j}' for e in ports)}]\n"
        for q in ports: body += f"read {t}_{q}_{j} = compare({q},{t}_W{j})\n"
        if j == k:
            js += [f"prove force(one,1,other(p_{q},{t}_{q}_{j}),0)" for q in ports]
        else:
            # some probe differs: find one in Python, check it in .obl
            diff = next((q, e) for e in range(6) for q in range(6)
                        if B(1 << q, reduce(lambda x, _: g(word, x), range(j), 1 << e)) != B(1 << q, 1 << e))
            js.append(f"refute force(one,1,other(p_{ports[diff[0]]},{t}_{ports[diff[0]]}_{j}),0)")
    conn = key[0] == 3 and not key[2] and sum(key[1]) >= 2
    table.append(f"{t}: {key[0]} turn(s), positive comparisons {list(key[1])} (pairs 12,13,23), relations {list(key[2]) or 'none'}, order {k}{'  <- connected, independent' if conn else ''}")
W(("Orders.obl", ["The order of every word of one to three F18 turns, one representative per type (comparisons",
   "and linear relations of the actors; Witt). For each type t: w^k is the identity on every port (proved),",
   "and w^(k/p) is not (refuted on one probe). An orbit's period divides the word's order, and 0011 has",
   "period 4, so only order-4 types can make it.", *table], body + "\n".join(js) + "\n"))

# 3. witnesses for the order-4 types
for key, word in sorted(types.items()):
    if order(word) != 4: continue
    x, l = next((x, l) for x in range(1, N) for l in range(1, N)
                if [B(l, z) for z in [x, g(word, x), g(word, g(word, x)), g(word, g(word, g(word, x)))]] == [0, 0, 1, 1])
    name = "Witness_" + "".join(map(str, key[1]))
    body = head(name) + "".join(f"a{i} = {expr(a)}\n" for i, a in enumerate(word, 1))
    body += f"x0 = {expr(x)}\nl = {expr(l)}\n" + "".join(f"x{k} = turn(a1,turn(a2,turn(a3,x{k-1})))\n" for k in range(1, 5))
    body += ("case now_c = [x0,x1,x2,x3]\ncase next_c = [x1,x2,x3,x4]\ncase before_c = [x3,x0,x1,x2]\n"
             "read now = compare(l,now_c)\nread next = compare(l,next_c)\nread before = compare(l,before_c)\n"
             "read pattern = [0,0,1,1]\nread one = [1,1,1,1]\n")
    js = ["prove force(one,1,other(now,pattern),0)", "prove force(now,0,next,\"free\")", "prove force(now,1,next,\"free\")",
          "prove covers([now,before],next)"]
    W((f"{name}.obl", [f"Three independent actors with positive comparisons {list(key[1])} (pairs 12,13,23): connected.",
       "Repeated, the word makes the reading 0011 from x0, read by l; it meets 8d's three judgments."],
       body + "\n".join(js) + "\n"))
print("written")
