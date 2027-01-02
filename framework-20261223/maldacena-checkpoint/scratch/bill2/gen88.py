import random
F = "<repo>/framework-20261223/checks/BillFrontierScan.py"
src = open(F).read().split("# ---------------- A. the paid turns on one side")[0]
ns = {"__name__": "lib", "__file__": F}; exec(src, ns)
B, turn, NPTS = ns["B"], ns["turn"], ns["NPTS"]
def walk(steps, x):
    node = x
    for kind, s in steps: node = turn(s, node) if kind == "fix" else turn(node, s)
    return node
def basis_of(vs):
    basis = []
    for v in vs:
        r = v
        for b in basis: r = min(r, r ^ b)
        if r: basis.append(r)
    return basis
def anfdeg(n, f):
    a = list(f)
    for i in range(n):
        for r in range(1 << n):
            if (r >> i) & 1: a[r] ^= a[r ^ (1 << i)]
    return max((bin(r).count("1") for r in range(1 << n) if a[r]), default=-1)
rng = random.Random(88)
while True:
    s = [rng.randrange(1, NPTS) for _ in range(4)]
    steps = [("paid", s[0]), ("paid", s[1]), ("fix", s[2]), ("paid", s[3])]
    if len(basis_of(s)) != 4: continue
    proj = {}
    for x in range(NPTS):
        y = sum(B(b, x) << i for i, b in enumerate(s)); v = B(walk(steps, x), x)
        proj.setdefault(y, v); assert proj[y] == v
    f = [proj[y] for y in range(16)]
    if anfdeg(4, f) == 4: break
paid = [0, 1, 3]
def on_path(i, x):
    node = x
    for kind, t in steps[:i]: node = turn(t, node) if kind == "fix" else node ^ t
    return node
def fail_thing(i):
    node = steps[i][1]
    for kind, t in steps[i + 1:]: node = turn(t, node) if kind == "fix" else turn(node, t)
    return node
xs = {}
for x in range(NPTS): xs.setdefault(sum(B(b, x) << i for i, b in enumerate(s)), x)
Pj = lambda fn: [fn(xs[y]) for y in range(16)]
a = [Pj(lambda x, i=i: B(on_path(i, x), steps[i][1])) for i in paid]
L = [Pj(lambda x, i=i: B(fail_thing(i), x)) for i in paid]
Wn = Pj(lambda x: B(on_path(len(steps), x), x)); gs = []
for ai, Li in zip(reversed(a), reversed(L)):
    g = [ai[r] & (Wn[r] ^ Li[r]) for r in range(16)]; gs.append(g); Wn = [Li[r] ^ g[r] for r in range(16)]
assert Wn == f
g1, l1 = gs[-1], L[0]
cases = ["y" + "".join(str((r >> i) & 1) for i in range(4)) for r in range(16)]
groups = []; gv = {}
for r in range(16):
    k = (g1[r], l1[r])
    if k not in gv: gv[k] = len(groups); groups.append(f[r])
    assert groups[gv[k]] == f[r]
Lines = ['# Step 276. Billy, Jan 2: "Start bill questions" (hard problem 2: the factor 1 and a linear bound).',
         '# One side paid: the thing that carries x walks through four steps (it turns s1, turns s2, is turned by s3, turns s4); the other',
         '#   side is x itself; the two are compared. Two uses of x, four turns (three paid, one fixed). World of four pairs.',
         "# Cases: x's answers y1..y4 to s1..s4 (the reading depends on nothing else). The reading has degree 4, so it needs at least three",
         '#   products; the Horner chain uses three, one per paid step (half of the one fixed turn rounds down to none). Here: the last of',
         '#   them, g1, with the plain question l1 (the reading if the first paid step fails) settles the reading; neither does alone.',
         '# With one read, the number in a judgment is its value; with a list, the group of cases that read alike, numbered as they first come up.',
         'model OneSide {', '  case [' + ", ".join(cases) + ']', '}',
         f'read reading = {f}', f'read g1 = {g1}', f'read l1 = {l1}', '# the last product and one plain question settle it']
Lines += [f'prove force([g1, l1], {k}, reading, {v})' for k, v in enumerate(groups)]
Lines += ['# neither alone does', 'prove force(g1, 0, reading, "free")', 'prove force(l1, 0, reading, "free")']
open("<repo>/framework-20261223/checks/obl/88m_one_side_paid.obl", "w").write("\n".join(Lines) + "\n")
print("groups", groups, "degree", anfdeg(4, f), "fixed things", s)
