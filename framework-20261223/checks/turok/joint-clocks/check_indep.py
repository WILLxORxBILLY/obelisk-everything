"""Independent replay of Common_20_Clocks (gen22.py), another method: each thing is read back from its written form in
replay.json ('[a,b]' brackets) by a parser with a stack; depth = the deepest bracket nesting, size = the number of letters,
kinds = the number of different balanced substrings that are things (letters and bracketed pairs), part = c's written form
occurs in d's as a whole bracket group (or as a letter).  The things are checked to be all those of depth <= 4 and size <= 6
made of x and y by acts of different meanings, built here again by growing written forms.  Every read is recomputed."""
import json, itertools
R = json.load(open('replay.json')); TH = R['things']
def groups(s):                        # every bracket group and every letter of s, as strings
    out, st = [], []
    for i, ch in enumerate(s):
        if ch == '[': st.append(i)
        elif ch == ']': j = st.pop(); out.append(s[j:i + 1])
        elif ch in 'xy': out.append(ch)
    return out
def depth(s):
    m = d = 0
    for ch in s:
        d += (ch == '[') - (ch == ']'); m = max(m, d)
    return m
size = lambda s: s.count('x') + s.count('y')
mean = lambda s: (s.count('x') % 2) | (s.count('y') % 2) << 1
forms = {'x', 'y'}
for d in range(1, 5):
    forms |= {f'[{a},{b}]' for a in forms for b in forms if mean(a) != mean(b) and max(depth(a), depth(b)) == d - 1}
want = {f for f in forms if size(f) <= 6}
bad = int(set(TH) != want or len(TH) != 220)
A, B = '[x,[x,[x,[x,y]]]]', '[[x,[x,y]],[y,[x,y]]]'
k = 0
for (i, c), (j, d) in itertools.permutations(list(enumerate(TH)), 2):
    gc, gd = set(groups(c)), set(groups(d))
    row = {'part': int(c in gd), 'dl': int(depth(c) < depth(d)), 'de': int(depth(c) == depth(d)), 'sl': int(size(c) < size(d)),
           'se': int(size(c) == size(d)), 'kl': int(len(gc) < len(gd)), 'ke': int(len(gc) == len(gd)), 'rel': int(c in gd or d in gc),
           'lowest': int(depth(d) <= size(d) - 1 and depth(d) <= len(gd) - 1), 'lw': int((c, d) == (A, B))}
    bad += R['cases'][k] != f'c{i}_{j}' or row != R['rows'][k]; k += 1
print(k, 'cases (of', len(R['cases']), '); mismatches:', bad)
