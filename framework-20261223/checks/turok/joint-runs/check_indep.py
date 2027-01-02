"""Independent replay of Common_22_Runs (gen24.py), another method: no run is listed.  The 10 acts are rebuilt from written
forms; full runs are counted by dynamic programming over the sets of acts already done (an act may be done when its makers
are there).  "c is there whenever d is, in every run" holds when adding the rule "d waits for c" leaves the count unchanged;
"never" when adding "c waits for d" leaves it unchanged (for start items: their place is before every act).
Every read is recomputed and compared."""
import json, itertools
from functools import lru_cache
R = json.load(open('replay.json')); TH = R['things']
mean = lambda s: (s.count('x') % 2) | (s.count('y') % 2) << 1
def depth(s):
    m = d = 0
    for ch in s: d += (ch == '[') - (ch == ']'); m = max(m, d)
    return m
def split(s):                                      # '[a,b]' -> (a, b)
    d = 0
    for i, ch in enumerate(s[1:-1], 1):
        d += (ch == '[') - (ch == ']')
        if ch == ',' and d == 0: return s[1:i], s[i + 1:-1]
forms = ['x', 'y']
for dd in (1, 2):
    forms += [f'[{a},{b}]' for a in list(forms) for b in list(forms) if mean(a) != mean(b) and max(depth(a), depth(b)) == dd - 1]
bad = int(forms != TH)
acts = [f for f in forms if f not in ('x', 'y')]
def count(extra):                                  # extra: list of (first, then) rules between acts
    @lru_cache(None)
    def go(done):
        if done == (1 << len(acts)) - 1: return 1
        there = {'x', 'y'} | {acts[i] for i in range(len(acts)) if done >> i & 1}; tot = 0
        for i, a in enumerate(acts):
            if done >> i & 1: continue
            m1, m2 = split(a)
            if m1 in there and m2 in there and all(f in there for f, t in extra if t == a): tot += go(done | 1 << i)
        return tot
    return go(0)
N = count(()); bad += N != R['runs']
def parts(s): return {s} if s in ('x', 'y') else {s} | parts(split(s)[0]) | parts(split(s)[1])
k = 0
for (i, c), (j, d) in itertools.permutations(list(enumerate(TH)), 2):
    sc, sd = c in ('x', 'y'), d in ('x', 'y')
    if sc: always = True
    elif sd: always = False
    else: always = count(((c, d),)) == N
    if sd: never = False if sc else True
    elif sc: never = False
    else: never = count(((d, c),)) == N
    row = {'startc': int(sc), 'startd': int(sd), 'part': int(c in parts(d) and c != d), 'rel': int(c in parts(d) or d in parts(c)),
           'always': int(always), 'never': int(never), 'dl': int(depth(c) < depth(d)), 'rsm': int((c, d) == ('[x,y]', '[x,[y,x]]'))}
    bad += R['cases'][k] != f'p{i}_{j}' or row != R['rows'][k]; k += 1
print(k, 'cases (of', len(R['cases']), ');', N, 'runs; mismatches:', bad)
