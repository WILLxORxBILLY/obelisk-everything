"""Blueprint 20 (5bcfdd53): its bill reconciled from its own per-request prices, and its entropy appendix rechecked from
the pinned phase inputs (my code, Jan 1 2027). Usage: python3 -I b20_checks.py. Reads REPORT-20.md, COST.md,
entropy/README.md and entropy/phases.csv with git; runs no peer code."""
import sys; sys.dont_write_bytecode = True
import os, re, csv, io, json, itertools, subprocess, functools
from fractions import Fraction as Fr
HERE = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.dirname(os.path.dirname(HERE)); C20 = '5bcfdd53d1f7b4521da4d7f73e17d8ff9bcbcbcc'
blob = lambda p: subprocess.run(['git', 'cat-file', 'blob', f'{C20}:{p}'], cwd=ROOT, capture_output=True, text=True, check=True).stdout
ok_all = True
def report(name, cond, extra=""):
    global ok_all
    ok_all &= bool(cond); print(f"{'PASS' if cond else 'FAIL'}  {name}{(': ' + extra) if extra else ''}")
rep, cost, ent = blob('new/blueprint-lease/REPORT-20.md'), blob('new/blueprint-lease/COST.md'), blob('new/blueprint-lease/entropy/README.md')
num = lambda s: int(s.replace(',', ''))
# ---------- A. the bill ----------
setup = {6: (144, 1126), 8: (176, 1440)}; sessions = {6: 8, 8: 6}; requests = {6: 1575, 8: 186}; r_ = {6: 6, 8: 8}
per = {'Sealed dual': ((0, 137), (0, 161)), 'Sealed ingress': ((30, 206), (24, 218)), 'Fresh scalar': ((42, 574), (40, 740)),
       'Live parallel or staggered': ((79, 667), (89, 847)), 'Live serial': ((83, 685), (89, 847)), 'Strict': ((91, 769), (121, 989))}
report("source: COST.md prints setup 144 / 1126 and 176 / 1440, the per-request table, and 1,575 + 186 requests over eight six- and six eight-dimensional starts",
       '| Setup turns / assignments | 144 / 1126 | 176 / 1440 |' in cost and '1,575 + 186 actual requests' in cost and 'eight six-dimensional starts, six eight-dimensional starts' in cost)
tot_turns = {p: sessions[6] * setup[6][0] + sessions[8] * setup[8][0] + requests[6] * v[0][0] + requests[8] * v[1][0] for p, v in per.items()}
frontier = {}
for p in per:
    m = re.search(r'\| ' + re.escape(p) + r' \| ([\d,]+) \|', cost); frontier[p] = num(m.group(1))
report("the matched frontier's turn column is exactly setup per session plus the per-request turns: sealed dual 2,208, sealed ingress 53,922, fresh scalar 75,798, live 143,187, live serial 149,487, strict 168,039",
       tot_turns == frontier, str(tot_turns))
tot_assign = {p: sessions[6] * setup[6][1] + sessions[8] * setup[8][1] + requests[6] * v[0][1] + requests[8] * v[1][1] for p, v in per.items()}
t1 = {'Sealed dual': 'One seal per session, dual operands', 'Sealed ingress': 'One seal, actual three input round trips', 'Fresh scalar': 'Fresh tagged operands for each scalar',
      'Live parallel or staggered': 'Fresh operands and complete staggered echo', 'Strict': 'Also restore the historical pulse sequence'}
table1 = {}
for p, label in t1.items():
    m = re.search(r'\| ' + re.escape(label) + r' \| ([\d,]+) \| \**([\d,]+)\** \| \**([\d,]+)\** \|', rep); table1[p] = tuple(num(g) for g in m.groups())
diffs = {p: table1[p][2] - tot_assign[p] for p in t1}
report("REPORT-20's first table: turns equal the frontier's; native assignments equal setup plus per-request assignments plus the same 28 in every row (2 per session: my reading)",
       all(table1[p][1] == tot_turns[p] for p in t1) and set(diffs.values()) == {28}, str(diffs))
visits = {p: sessions[6] * r_[6] + sessions[8] * r_[8] + (requests[6] * r_[6] + requests[8] * r_[8] if p not in ('Sealed dual', 'Sealed ingress') else 0) for p in t1}
report("root visits: 96 = 8 x 6 + 6 x 8 captures for the sealed rows, 11,034 = 96 + 1,575 x 6 + 186 x 8 for the fresh rows",
       all(table1[p][0] == visits[p] for p in t1), str(visits))
report("per-request turns: three ingress round trips cost 6k (30 and 24, with k = 5 and 4 lift actors); a fresh tagged scalar costs 2r + 6k (42 and 40); a staggered live echo costs 2r + 6r + 6k + 1 (79 and 89); serial six trades the correction turn for five extraction turns (83)",
       (6 * 5, 6 * 4) == (30, 24) and (2 * 6 + 30, 2 * 8 + 24) == (42, 40) and (2 * 6 + 36 + 30 + 1, 2 * 8 + 48 + 24 + 1) == (79, 89) and 79 - 1 + 5 == 83
       and '$2r+6r+6k+1$' in cost and '| Prepared lift actors / axis XORs | 5 / 13 | 4 / 10 |' in cost)

# ---------- A2. the per-request prices, counted in the 32 emitted native programs ----------
def prog_stats(t):
    stm, buf = [], ''
    for l in t.split('\n'):
        l = l.split('#')[0].rstrip()
        if not l.strip(): continue
        buf += (' ' if buf else '') + l.strip()
        if buf.count('(') + buf.count('[') + buf.count('{') == buf.count(')') + buf.count(']') + buf.count('}'): stm.append(buf); buf = ''
    return t.count('turn(') + t.count('braid('), sum(1 for x in stm if re.match(r'^(read\s+|line\s+|case\s+|word\s+)?\w+\s*=', x)), t.count('compare(')
prices = {'Sealeddualdata': ((0, 137), (0, 161)), 'Sealedstaggerdata': ((30, 206), (24, 218)), 'Sealedparalleldata': ((30, 206), (24, 218)), 'Sealedserialdata': ((30, 206), (24, 218)),
          'Freshdualdata': ((42, 574), (40, 740)), 'Livestaggerdata': ((79, 667), (89, 847)), 'Liveparalleldata': ((79, 667), (89, 847)), 'Liveserialdata': ((83, 685), (89, 847)),
          'Strictstaggerdata': ((91, 769), (121, 989)), 'Sealedstaggerreuse': ((151, 602), (179, 672)), 'Sealedparallelreuse': ((151, 602), (179, 672)), 'Sealedserialreuse': ((153, 670), (179, 672)),
          'Livestaggerreuse': ((163, 970), (195, 1194)), 'Liveparallelreuse': ((163, 970), (195, 1194)), 'Liveserialreuse': ((165, 1038), (195, 1194)), 'Origin': ((26, None), (34, None))}
rows_ok = []; mism = []
for name, pr in prices.items():
    for rk, (pt, pa) in zip((6, 8), pr):
        tt, aa, cc = prog_stats(blob(f'new/blueprint-lease/native/E{rk}{name}.obl'))
        ok_t = tt == setup[rk][0] + pt; ok_a = pa is None or aa == setup[rk][1] + pa + 2
        rows_ok.append(ok_t and ok_a)
        if not (ok_t and ok_a): mism.append((name, rk, tt, aa))
dual_cmp = [prog_stats(blob(f'new/blueprint-lease/native/E{rk}Sealeddualdata.obl'))[2] for rk in (6, 8)]
report("the emitted programs: in all 32 request programs (16 kinds at ranks six and eight) the turn count (a two-slot braid counts one turn, as COST.md says) equals the setup (144 or 176) plus COST.md's per-request price, and the assignment count equals setup plus per-request assignments plus 2, the same 2 per session as in the totals; Origin adds 4r + 2 turns; the dual program's comparisons are setup (561, 692) plus 3r",
       all(rows_ok) and len(rows_ok) == 32 and dual_cmp == [561 + 18, 692 + 24] and 'One explicit `produce` costs one' in cost and 'A two-slot `braid` contributes one turn' in cost, str(mism) if mism else "")

# ---------- A3. the historical Dwire and Blueprint 19 totals, rebuilt from the pinned per-job costs ----------
bt_tot = json.loads(blob('new/blueprint-transport/evidence/totals.json')); bt_cost = json.loads(blob('new/blueprint-transport/evidence/costs.json'))
def bt_find(n, kind, variant, schedule, direct):
    rr = [c_ for c_ in bt_cost if c_['n'] == n and c_['kind'] == kind and c_['variant'] == variant and c_['schedule'] == schedule and bool(c_['direct']) == direct]
    return rr[0] if len(rr) == 1 else None
def bt_total(parts):
    o = {}
    for mult, c_ in parts:
        for f in ('turns', 'assigned', 'bytes', 'statements', 'output', 'lifts', 'produce'): o[f] = o.get(f, 0) + mult * (c_[f] or 0)
        for k, v in c_['ops'].items(): o['op.' + k] = o.get('op.' + k, 0) + mult * v
        o['placed'] = o.get('placed', 0) + mult * c_['ports']; o['compareTableBits'] = o.get('compareTableBits', 0) + mult * c_['ports'] ** 2
    return o
rebuilt = {}
for key, tv in bt_tot.items():
    six, eight = key.split()[0].split('+'); reuse_ = key.endswith('reuse'); ok_key = []
    for sch in ('stagger', 'parallel', 'serial'):
        for d6, d8 in itertools.product((False, True), repeat=2):
            g = lambda n, kind, var, dd: bt_find(n, kind, var, 'baseline' if var == 'old' else ('stagger' if kind == 'setup' or n == 8 else sch), False if var == 'old' else dd)
            parts = [(8, g(6, 'setup', six, d6)), (6, g(8, 'setup', eight, d8)), (1575, g(6, 'data', six, d6)), (186, g(8, 'data', eight, d8))]
            if reuse_: parts += [(8, g(6, 'reuse', six, d6)), (6, g(8, 'reuse', eight, d8))]
            if any(c_ is None for _, c_ in parts): continue
            tot = bt_total(parts); common = [f for f in tot if f in tv]
            if len(common) >= 14 and all(tot[f] == tv[f] for f in common): ok_key.append((sch, d6, d8))
    rebuilt[key] = ok_key
dw, b19 = bt_tot['old+old'], bt_tot['five+eight']
report("the historical totals: all ten entries of Blueprint 19's matched totals (pinned at 5bcfdd53) are rebuilt exactly, field by field, from its per-job costs (8 and 6 setups, 1,575 and 186 requests, one reuse per session in the reuse entries); Dwire is 'old+old' and Blueprint 19 is 'five+eight' with direct variants, and their turns, statements, comparisons, products, XORs, covers and assigned bits are the frontier's rows",
       all(rebuilt[k] for k in bt_tot) and all(d6 and d8 for (_, d6, d8) in rebuilt['five+eight'])
       and (dw['turns'], dw['statements'], dw['op.compare'], dw['op.read'], dw['op.change'], dw['op.other'], dw['op.covers'], dw['assigned']) == (91920, 541395, 187650, 102027, 33404, 102427, 22178, 2541182)
       and (b19['turns'], b19['statements'], b19['op.compare'], b19['op.change'], b19['op.other'], b19['op.covers'], b19['assigned']) == (146387, 574384, 281317, 38783, 78551, 27571, 2538691)
       and '| Dwire | 91920 | 187650 | 102027 | 33404 | 102427 | 22178 | 2541182 |' in cost and '| Blueprint 19 | 146387 | 281317 | 0 | 38783 | 78551 | 27571 | 2538691 |' in cost
       and '| Historical Dwire | 11,034 | 91,920 | 541,395 |' in rep and '| Blueprint 19 initialized lifts | 11,034 | 146,387 | 574,384 |' in rep)

alw = {'E6': (31, 12288), 'U6': (1111, 12288), 'E8': (93, 12288), 'U8': (93, 12288), 'stochastic': (433, 0)}
report("section 7: allowances 12,319 / 13,399 / 12,381 / 12,381 / 433 sum to the 50,913 scalar calls; 12,288 = 8 orbits x 512 phases x 3; five captures write 6+6+8+8+6 = 34 originals; the bank turns are 144+144+176+176+144 = 784",
       sum(a + b for a, b in alw.values()) == 50913 and 8 * 512 * 3 == 12288 and 6 + 6 + 8 + 8 + 6 == 34 and 144 * 3 + 176 * 2 == 784
       and all(k in rep for k in ('50,913 scalar calls', 'five verified captures, 34 original writes', '784 bank turns')))
report("section 7: forward traversal of the length-512 orbit costs 512 x 527 = 269,824 turns per address; literal backward chronology 511 advances and 511 inverses, 538,594; separate ten-advance-and-return experiments 5,396,480",
       512 * 527 == 269824 and 2 * 511 * 527 == 538594 and 512 * 10 * 2 * 527 == 5396480 and all(k in rep for k in ('269824', '538,594', '5,396,480')))
# ---------- B. the entropy appendix ----------
rows = list(csv.DictReader(io.StringIO(blob('new/blueprint-lease/entropy/phases.csv'))))
X = [int(r_['x6']) for r_ in rows]; N = len(X)
h = lambda x: bin(51 & x).count('1') % 2; s = [(-1) ** h(x) for x in X]
tag = lambda x: (x & 1 ^ x >> 1 & 1) | (x >> 2 & 1) << 1 | (x >> 3 & 1) << 2 | ((x >> 4 & 1) ^ (x >> 5 & 1)) << 3
r19 = subprocess.run(['git', 'cat-file', 'blob', '4c81047f170bcc0ee74dfa3381156a393cdfd3c2:new/fork-beal/after/joint/common/inputs.json'], cwd=ROOT, capture_output=True, text=True, check=True).stdout
report("the 512 phase inputs of Blueprint 20's entropy appendix are Report 19's; the tag t = (X0+X1, X2, X3, X4+X5) is F.X with F = (1,1,2,4,8,8); every tag has four X",
       N == 512 and X == json.loads(r19)['X'] and all(int(r_['tag']) == tag(int(r_['x6'])) for r_ in rows) and all(sum(1 for x in range(64) if tag(x) == t) == 4 for t in range(16)))
vec = lambda k: [tuple(sum(s[(i + l) % N] for i in range(N) if tag(X[i]) == t) for l in range(k)) for t in range(16)]
bal_counts, mins = [], []
for k in range(1, 7):
    v = vec(k)
    bal = [S for S in range(1, 1 << 16) if all(sum(v[t][l] for t in range(16) if S >> t & 1) == 0 for l in range(k))]
    bal_counts.append(len(bal))
    # minimum over partitions of the 16 tags into balanced cells of the largest cell size
    balset = set(bal); best = [None]
    def search(rem, mx):
        if best[0] is not None and mx >= best[0]: return
        if rem == 0: best[0] = mx; return
        low = rem & -rem
        for S in bal:
            if S & low and S & rem == S: search(rem ^ S, max(mx, bin(S).count('1')))
    search((1 << 16) - 1, 0); mins.append(4 * best[0])
report("entropy appendix: nonempty balanced tag subsets for 1..5 tests are 1057, 77, 3, 3, 1 (and 1 beyond); the minimum private alternatives (4 per tag in the largest cell) are 16, 16, 48, 48, 64, i.e. 4, 4, 6, 6, 6 fixed bits",
       bal_counts[:5] == [1057, 77, 3, 3, 1] and bal_counts[5] == 1 and mins[:5] == [16, 16, 48, 48, 64], f"{bal_counts}; {mins}")
v2 = vec(2); bal2 = [S for S in range(1, 1 << 16) if all(sum(v2[t][l] for t in range(16) if S >> t & 1) == 0 for l in range(2))]
parts = set()
def allparts(rem, acc):
    if rem == 0: parts.add(tuple(sorted(acc))); return
    low = rem & -rem
    for S in bal2:
        if S & low and S & rem == S and bin(S).count('1') <= 4: allparts(rem ^ S, acc + [S])
allparts((1 << 16) - 1, [])
cells = [[0, 2, 7, 12], [3, 5, 9, 15], [6, 8, 10, 13], [1, 4, 11, 14]]
want = tuple(sorted(sum(1 << t for t in c) for c in cells))
v3 = vec(3)
table = [(sum(1 for x in X if tag(x) in c), tuple(sum(v3[t][l] for t in c) for l in range(3))) for c in cells]
report("entropy appendix: at two tests the partition into balanced cells of at most four tags is unique, the stated one; its cells hold 122, 120, 134, 136 phases with signed excess (0,0,26), (0,0,-4), (0,0,-18), (0,0,-4) at lags 0, 1, 2",
       parts == {want} and table == [(122, (0, 0, 26)), (120, (0, 0, -4)), (134, (0, 0, -18)), (136, (0, 0, -4))], str(table))
def code(x):
    t = tag(x); a, b, c, d = t & 1, t >> 1 & 1, t >> 2 & 1, t >> 3 & 1
    C = (a ^ c ^ (c & (a ^ b ^ d))); B = a ^ c ^ d ^ (b & C)
    return C + 2 * B, (b, c, x & 1, x >> 4 & 1)
def decode(label, priv):
    C, B = label & 1, label >> 1; b, c, x0, x4 = priv
    W = B ^ (b & C); U = C ^ (c & (W ^ c ^ b)); a = U ^ c; d = W ^ U
    x1 = a ^ x0; x5 = d ^ x4
    return x0 | x1 << 1 | b << 2 | c << 3 | x4 << 4 | x5 << 5
lab_of_tag = {}
for x in range(64): lab_of_tag.setdefault(tag(x), set()).add(code(x)[0])
report("entropy appendix: the release C = a+c+c(a+b+d), B = a+c+d+bC labels exactly the stated cells; with b, c, X0, X4 kept privately the stated decoder returns every X, so the code permutes all 64 states",
       all(len(v) == 1 for v in lab_of_tag.values()) and sorted(sorted(t for t in range(16) if lab_of_tag[t] == {L}) for L in range(4)) == sorted(cells)
       and all(decode(*code(x)) == x for x in range(64)) and len({code(x) for x in range(64)}) == 64)
tvar = [sum(1 << t for t in range(16) if t >> i & 1) for i in range(4)]     # the four tag bits as truth columns over the 16 tags
aff4 = [functools.reduce(lambda u, v: u ^ v, [tvar[i] for i in range(4) if m >> i & 1], ((1 << 16) - 1) if m >> 4 & 1 else 0) for m in range(32)]
survive = 0
for l1 in aff4:
    for l2 in aff4:
        g = l1 & l2
        for e1, e2 in itertools.product((0, 1), repeat=2):
            for c1 in aff4:
                for c2 in aff4:
                    f1 = c1 ^ (g if e1 else 0); f2 = c2 ^ (g if e2 else 0)
                    lab = [(f1 >> t & 1) | (f2 >> t & 1) << 1 for t in range(16)]
                    if all(sum(v2[t][l] for t in range(16) if lab[t] == L) == 0 for L in range(4) for l in range(2)) and len(set(lab)) == 4: survive += 1
report("entropy appendix: no two-bit release with all four labels, computed from the tag with at most one AND gate, is balanced at both lags; the stated release uses two, so two AND gates are necessary",
       survive == 0)
fair = lambda rd: all(sum(s[i] for i in range(N) if bin(rd & X[i]).count('1') % 2 == v) == 0 for v in (0, 1))
joint = lambda r1, r2: all(sum(s[i] for i in range(N) if (bin(r1 & X[i]).count('1') % 2, bin(r2 & X[i]).count('1') % 2) == key) == 0 for key in itertools.product((0, 1), repeat=2))
report("expiry: readers 15 and 60 are each fair now but not jointly, since their XOR is reader 51, the four-slide bit",
       fair(15) and fair(60) and not joint(15, 60) and 15 ^ 60 == 51)
acc = [i for i in range(N) if tag(X[i]) == 0]
area = 1 - Fr(28 ** 2, 512 * 28) - Fr(28 ** 2, 512 * 484)
report("refusal: clearing the tag passes exactly on tag zero, 28 phases, all positive; the 484 refusals split 228 and 256; the normalized surviving area 1 - 28^2/(512 x 28) - 28^2/(512 x 484) is 114/121",
       len(acc) == 28 and all(s[i] == 1 for i in acc) and (sum(1 for i in range(N) if i not in acc and s[i] == 1), sum(1 for i in range(N) if i not in acc and s[i] == -1)) == (228, 256)
       and area == Fr(114, 121) and '114/121' in ent)
print("PASS" if ok_all else "FAIL")
