"""Build Common_14_Linked.obl: what one thing reads from its own past, on two linked pairs (hard problem 2; audit 14a; step 244).
Frame as in closure/past_share.py and closure/twins_in_past.py: comparison J = [2, 1, 8, 4] on four marks, start things
1, 2, 4, 8 and 5; an act [a, b] needs its makers other.  Signed words: generators g0..g3 with squares -1 and
g_i g_j = (-1)^B g_j g_i; the start thing 5 is given the word g0 g2 with sign + (a supplied choice; no twin pair depends on it).
Cases: the 3,568 things of round 3, each with reads about its own past (its parts, with itself).
Writes Common_14_Linked.obl and replay.json.  One model; no reserved or retired names."""
import json, collections
J = [2, 1, 8, 4]; ST = [1, 2, 4, 8, 5]
def lab(x):
    L = 0
    for k in range(4):
        if x >> k & 1: L ^= J[k]
    return L
def other(a, b): return bin(lab(a) & b).count('1') & 1
def wmul(a, b):                                  # signed words: (sign, mark bits), generators in rising order
    s = a[0] * b[0]
    for i in range(4):                           # move each generator of b left past the higher generators of a
        if b[1] >> i & 1:
            for j in range(i + 1, 4):
                if a[1] >> j & 1 and other(1 << j, 1 << i): s = -s
    for i in range(4):
        if a[1] >> i & 1 and b[1] >> i & 1: s = -s  # squares -1
    return (s, a[1] ^ b[1])
K = list(ST); W = [(1, m) for m in ST]; MK = [None] * 5; D = [0] * 5; ends = [0, 5]; idx = {}
for r in range(1, 4):
    n = len(K); new0 = ends[-2]
    for i in range(n):
        for j in range(n):
            if i != j and (i >= new0 or j >= new0) and other(K[i], K[j]):
                idx[(i, j)] = len(K); K.append(K[i] ^ K[j]); W.append(wmul(W[i], W[j])); MK.append((i, j)); D.append(r)
    ends.append(len(K))
assert ends == [0, 5, 13, 85, 3653], ends
W5 = [(-1 if m == 5 else 1, m) for m in ST]                       # the other sign for the start thing 5
for u in range(5, len(K)): W5.append(wmul(W5[MK[u][0]], W5[MK[u][1]]))
memo = {}
def past(i):
    if i not in memo: memo[i] = {i} if MK[i] is None else {i} | past(MK[i][0]) | past(MK[i][1])
    return memo[i]
def twin(u): return idx.get((MK[u][1], MK[u][0])) if MK[u] else None
rows = []; names = []
for T in [t for t in range(len(K)) if D[t] == 3]:
    P = past(T); pairs = {frozenset((u, twin(u))) for u in P if MK[u] and twin(u) in P}
    cnt = collections.Counter(K[u] for u in P)
    r = dict(T=T, size=len(P), nmean=len(cnt), tw2=int(bool(pairs)), two=int(len(pairs) >= 2),
             evenT=int(len(cnt) == 15 and len(set(cnt.values())) == 1))
    if pairs:
        u, v = tuple(next(iter(pairs)))
        r['pd1'] = int(max(D[u], D[v]) == 1); r['opp'] = int(K[u] == K[v] and W[u][0] == -W[v][0]); r['cross'] = other(K[MK[u][0]], K[MK[u][1]])
    else:
        r.update(pd1=0, opp=0, cross=0)
    pu, pv = (u, v) if pairs else (None, None)
    lone = [u for u in P if MK[u] and D[u] == 1 and twin(u) not in P]
    r['lone1'] = int(bool(lone))
    alts = [(u, v) for u in lone for v in P if v != u and K[v] == K[u]]
    r['lonealt'] = int(bool(alts)); r['loneopp'] = int(any(W[v][0] == -W[u][0] for u, v in alts))
    r['loneall'] = int(bool(alts) and all(W[v][0] == -W[u][0] for u, v in alts))
    if pairs: r['opp5'] = int(W5[pu][0] == -W5[pv][0])
    else: r['opp5'] = 0
    r['loneopp5'] = int(any(W5[v][0] == -W5[u][0] for u, v in alts))
    r['loneall5'] = int(bool(alts) and all(W5[v][0] == -W5[u][0] for u, v in alts))
    rows.append(r); names.append(f't{T}')
sizes = sorted(set(r['size'] for r in rows)); assert sizes[0] >= 5 and sizes[-1] <= 11
for r in rows:
    for k in range(4): r[f's{k}'] = (r['size'] - 5) >> k & 1
    for k in range(4): r[f'n{k}'] = r['nmean'] >> k & 1
READS = ['tw2', 'two', 'pd1', 'opp', 'cross', 'evenT', 'lone1', 'lonealt', 'loneopp', 'loneall', 'opp5', 'loneopp5', 'loneall5'] + [f's{k}' for k in range(3)] + [f'n{k}' for k in range(4)]
S = ', '.join(f's{k}' for k in range(3)); NM = ', '.join(f'n{k}' for k in range(4))
J_ = ['# Part 1.  The measure: no past of a round-3 thing is even over the 15 meanings (audit 14a); pasts have 5 to 11 things.',
      'prove force(one, 1, evenT, 0)',
      '# Part 2.  The pick: a past holds at most one twin pair, and it is always a pair of round 1; most pasts hold none.',
      'prove force(one, 1, two, 0)',
      'prove force(tw2, 1, pd1, 1)',
      'refute force(one, 1, tw2, 1)',
      '# Part 3.  The sign: where the twin pair is held, its words are opposite and its makers are other (step 244, parents_carry).',
      'prove force(tw2, 1, opp, 1)',
      'prove force(tw2, 1, other(opp, cross), 0)',
      '# Where a round-1 thing is held without its twin, other held things of its meaning sometimes carry the opposite word and',
      '#   sometimes only the same one: no held comparison reads the order sign.',
      'refute force(change(lone1, lonealt), 1, loneall, 1)',
      'refute force(change(lone1, lonealt), 1, loneopp, 0)',
      '# Part 3b.  The supplied sign of the start thing 5 does not matter: with 5 = -g0 g2 every sign read is the same.',
      'prove force(one, 1, other(opp, opp5), 0)',
      'prove force(one, 1, other(loneopp, loneopp5), 0)',
      'prove force(one, 1, other(loneall, loneall5), 0)',
      '# Part 4.  One source: the pick does not fix the size or the number of meanings of the past, and neither fixes the pick.',
      f'refute covers([tw2], s0)',
      f'refute covers([{S}], tw2)',
      f'refute covers([{NM}], tw2)',
      f'refute covers([{S}, {NM}], tw2)']
hdr = ['# What one thing reads from its own past, on two linked pairs (hard problem 2).  Agent-written, 2027-01-01.  Generated by gen16.py.',
       '# Eight words only.  One model.  Frame of closure/past_share.py: comparison J = [2, 1, 8, 4], start things 1, 2, 4, 8, 5; an act [a, b]',
       '#   needs its makers other.  Words: g0..g3, squares -1; the start thing 5 is g0 g2 (supplied).  Cases t<T>: the 3,568 things of round 3.',
       '# Reads about T\'s past (its parts, with itself): tw2 = it holds a twin pair ([a, b] and [b, a]); two = it holds two or more; pd1 = the',
       '#   held pair is of round 1; opp = the pair\'s words are opposite; cross = the pair\'s makers are other; evenT = all 15 meanings, equally;',
       '#   lone1 = it holds a round-1 thing without its twin; lonealt = it also holds another thing of that meaning; loneopp = one of those',
       '#   has the opposite word; loneall = all of those have the opposite word; s0..s2 = size - 5; n0..n3 = number of meanings;',
       '#   opp5, loneopp5, loneall5 = opp, loneopp, loneall with the start thing 5 given the other sign, -g0 g2.']
def line(k): return f'read {k} = [' + ','.join(str(r[k]) for r in rows) + ']'
txt = '\n'.join(hdr + ['model Linked { case [' + ', '.join(names) + '] }', 'read one = [' + ','.join('1' for _ in rows) + ']'] + [line(k) for k in READS] + J_) + '\n'
open('Common_14_Linked.obl', 'w').write(txt)
json.dump({'cases': names, 'rows': rows, 'makers': MK, 'meaning': K, 'words': W}, open('replay.json', 'w'), indent=0)
c = collections.Counter((r['tw2'], r['lone1'], r['lonealt'], r['loneopp'], r['loneall']) for r in rows)
print(len(rows), 'cases', sum(1 for j in J_ if not j.startswith('#')), 'judgments; sizes', sizes, '; (tw2, lone1, lonealt, loneopp, loneall):', dict(c))
