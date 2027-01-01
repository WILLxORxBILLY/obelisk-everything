"""Build Common_12_Rounds.obl: the bare frame's first three round ends as one model (hard problem 2; audit sections 13, 14, 14a).
Bare frame: x, y with xy = -yx and squares -1 (the chain's pair); words are signed (sign, meaning bits), meaning x = 1, y = 2.
An act [a, b] needs its makers to have different meanings; it makes a thing with meaning K[a] xor K[b], word W[a] W[b], depth
1 + max of the makers' depths.  Round end d (section 14a, clock-free) = all things of depth at most d: 4, 12, 92 things.
The things are numbered in the first-come-first-served order of closure/two_lines.py (same heap key), which keeps the rounds.
Cases: the 92 things of round end 3.  Writes Common_12_Rounds.obl and replay.json.  One model; no reserved or retired names."""
import heapq, json
def mul(a, b):                                    # as in two_lines.py
    s = a[0] * b[0]
    if (a[1] & 2) and (b[1] & 1): s = -s          # y before x: yx = -xy
    for bit in (1, 2):
        if (a[1] & bit) and (b[1] & bit): s = -s  # squares -1
    return (s, a[1] ^ b[1])
def mul_plus(a, b):                               # the same with squares +1 (control)
    s = a[0] * b[0]
    if (a[1] & 2) and (b[1] & 1): s = -s
    return (s, a[1] ^ b[1])
K = [1, 2]; W = [(1, 1), (1, 2)]; D = [0, 0]; MK = [None, None]; heap = []
def push(j):
    for i in range(j):
        for a, b in ((i, j), (j, i)):
            if K[a] != K[b]: heapq.heappush(heap, (max(a, b), min(a, b), a != min(a, b), a, b))
push(1)
while len(K) < 92:
    _, _, _, a, b = heapq.heappop(heap)
    K.append(K[a] ^ K[b]); W.append(mul(W[a], W[b])); D.append(1 + max(D[a], D[b])); MK.append((a, b)); push(len(K) - 1)
n = len(K)
# round ends by depth (clock-free), against the FCFS prefix
for d, size in ((1, 4), (2, 12), (3, 92)):
    cls = [i for i in range(n) if D[i] <= d]; assert cls == list(range(size)), (d, size)
counts = {size: [sum(1 for i in range(size) if K[i] == m) for m in (1, 2, 3)] for size in (4, 12, 92)}
assert counts == {4: [1, 1, 2], 12: [5, 5, 2], 92: [21, 21, 50]}, counts            # step 58
# every act of depth <= 3 that the frame allows is among the 92: all ordered pairs with different meanings and depth <= 2 makers
made = set(m for m in MK if m)
assert made == {(a, b) for a in range(12) for b in range(12) if K[a] != K[b]}
# Rival run under H-all restricted to depth 3: last come, first served (the ready act with the newest maker goes next).
RK = [1, 2]; RW = [(1, 1), (1, 2)]; RD = [0, 0]; RM = [None, None]; done = set()
def ready():
    out = []
    for a in range(len(RK)):
        for b in range(len(RK)):
            if RK[a] != RK[b] and (a, b) not in done and max(RD[a], RD[b]) <= 2: out.append((a, b))
    return out
while True:
    rd = ready()
    if not rd: break
    a, b = max(rd, key=lambda p: (max(p), min(p), p[0] != min(p)))
    done.add((a, b)); RK.append(RK[a] ^ RK[b]); RW.append(mul(RW[a], RW[b])); RD.append(1 + max(RD[a], RD[b])); RM.append((a, b))
def tree_of(Mk, i, memo):
    if i not in memo: memo[i] = ('x',) if i == 0 else ('y',) if i == 1 else (tree_of(Mk, Mk[i][0], memo), tree_of(Mk, Mk[i][1], memo))
    return memo[i]
mf, mr = {}, {}
FT = [tree_of(MK, i, mf) for i in range(n)]; RT = {tree_of(RM, i, mr): i for i in range(len(RK))}
assert len(RK) == n and set(RT) == set(FT)                                  # same things (same_things), by maker trees
rows = []
for i in range(n):
    r = dict(start=int(D[i] == 0), rd1=int(D[i] <= 1), rd2=int(D[i] <= 2), mx=K[i] & 1, my=K[i] >> 1 & 1, sgn=int(W[i][0] < 0))
    if MK[i]:
        a, b = MK[i]
        r.update(fx=K[a] & 1, fy=K[a] >> 1 & 1, fs=int(W[a][0] < 0), sx=K[b] & 1, sy=K[b] >> 1 & 1, ss=int(W[b][0] < 0))
        tw = MK.index((b, a)); r['tw'] = int(K[tw] == K[i] and W[tw][0] == -W[i][0])
        r['plus'] = int(mul_plus(W[a], W[b])[0] < 0)
    else:
        r.update(fx=0, fy=0, fs=0, sx=0, sy=0, ss=0, tw=0, plus=0)
    for k in range(7): r[f'p{k}'] = i >> k & 1
    j = RT[FT[i]]; r['gsame'] = int(RK[j] == K[i] and RW[j] == W[i])
    for k in range(7): r[f'g{k}'] = j >> k & 1
    r['makers'] = list(MK[i]) if MK[i] else None; r['word'] = list(W[i]); r['depth'] = D[i]
    rows.append(r)
names = ['x', 'y'] + [f't{i}' for i in range(2, n)]
READS = ['start', 'rd1', 'rd2', 'mx', 'my', 'sgn', 'fx', 'fy', 'fs', 'sx', 'sy', 'ss', 'tw', 'plus', 'gsame'] + [f'p{k}' for k in range(7)] + [f'g{k}' for k in range(7)]
P = ', '.join(f'p{k}' for k in range(7)); G = ', '.join(f'g{k}' for k in range(7))
LAW = 'other(other(other(fs, ss), change(fy, sx)), other(change(fx, sx), change(fy, sy)))'      # sign law with squares -1
LAWP = 'other(other(fs, ss), change(fy, sx))'                                                   # the same without the squares
MADE = 'other(one, start)'
def NOT(e): return f'other(one, {e})'
def LT4(q): return f'change(change(change(change({NOT(q+"6")}, {NOT(q+"5")}), {NOT(q+"4")}), {NOT(q+"3")}), {NOT(q+"2")})'      # number < 4
def LT12(q): return f'change(change(change({NOT(q+"6")}, {NOT(q+"5")}), {NOT(q+"4")}), {NOT("change(" + q + "3, " + q + "2)")})'   # number < 12
XY = 'change(mx, my)'
J = ['# Part 1.  The native minus.  At the first round end the two things of meaning x + y have both signs: [x, y] and [y, x].',
     f'prove force(change(rd1, {XY}), 1, sgn, "free")',
     'prove force(start, 1, sgn, 0)',
     '# Every made thing has its twin (the same makers in the other order) in the round end, with the same meaning and the opposite sign.',
     f'prove force({MADE}, 1, tw, 1)',
     '# The sign of a made thing is its makers\' signs, one minus for y before x, and one minus for each shared letter (squares -1).',
     f'prove force({MADE}, 1, other(sgn, {LAW}), 0)',
     '# Without the squares the law fails, and the words of squares +1 are other words: the squares are in the signs.',
     f'refute force({MADE}, 1, other(sgn, {LAWP}), 0)',
     f'refute force({MADE}, 1, other(sgn, plus), 0)',
     '# Part 2.  The round ends.  The round ends are depth classes; the first-come-first-served numbering keeps them:',
     '#   a thing is in round end 1 just when its act number is below 4, and in round end 2 just when it is below 12 (so step 58\'s counts at 4, 12, 92).',
     f'prove force(one, 1, other(rd1, {LT4("p")}), 0)',
     f'prove force(one, 1, other(rd2, {LT12("p")}), 0)',
     '# Another order under the same H-all (last come, first served, acts of depth at most 3) makes the same things with the same words',
     '#   (same_things), but its first 4 and first 12 things are not round ends 1 and 2: it does not keep the rounds.  Round ends are a reading, not moments.',
     'prove force(one, 1, gsame, 1)',
     f'refute force(one, 1, other(rd2, {LT12("g")}), 0)',
     f'refute force(one, 1, other(rd1, {LT4("g")}), 0)',
     '# Part 3.  What the round-end record fixes, against the per-act record.',
     '#   Round-end record of a thing: its round end and its signed word.  Per-act record: its makers\' signed words, in order.',
     '#   The per-act record fixes the word: its sign, and its meaning (the sum of the makers\' meanings).',
     f'prove covers([start, fx, fy, fs, sx, sy, ss], sgn)',
     f'prove force({MADE}, 1, other(mx, other(fx, sx)), 0)',
     f'prove force({MADE}, 1, other(my, other(fy, sy)), 0)',
     '#   The round-end record does not fix the makers, nor which maker came first.',
     f'refute covers([start, rd1, rd2, mx, my, sgn], fx)',
     f'refute covers([start, rd1, rd2, mx, my, sgn], fs)',
     '#   Neither record fixes the order inside a round: not even both together fix the act number.',
     f'refute covers([start, rd1, rd2, mx, my, sgn, fx, fy, fs, sx, sy, ss], p0)',
     '#   The sign of one thing is not fixed by its round end and meaning: the minus has to be read from the word or the makers.',
     f'refute covers([start, rd1, rd2, mx, my], sgn)']
hdr = ['# The bare frame\'s first three round ends as one source (hard problem 2).  Agent-written, 2027-01-01.  Generated by gen14.py.',
       '# Eight words only.  One model.  Bare frame: x, y with xy = -yx and squares -1.  An act [a, b] needs makers of different meanings.',
       '# A reading under H-all (supplied: every allowed act is done, both orders of each two); rounds are not forced (audit 14a, 14b).',
       '# Round end d = all things of depth at most d (audit 14a, clock-free): 4, 12, 92 things.  Cases: the 92 things, numbered in the',
       '#   first-come-first-served order of closure/two_lines.py.  Step 58\'s counts of x, y, x + y: (1, 1, 2), (5, 5, 2), (21, 21, 50) (gen14.py asserts them).',
       '# Reads: start; rd1, rd2 = in round end 1, 2; mx, my = meaning bits; sgn = the word has sign -1; fx fy fs / sx sy ss = meaning bits and',
       '#   sign of the first / second maker; tw = the twin [b, a] is in the set with the same meaning and the opposite sign;',
       '#   plus = the sign the word would have with squares +1; p0..p6 = the act number (the per-act order record);',
       '#   gsame = made with the same word by the rival order (last come, first served, acts of depth <= 3); g0..g6 = its act number there.']
def line(k): return f'read {k} = [' + ','.join(str(r[k]) for r in rows) + ']'
txt = '\n'.join(hdr + ['model Rounds { case [' + ', '.join(names) + '] }', 'read one = [' + ','.join('1' for _ in rows) + ']'] + [line(k) for k in READS] + J) + '\n'
open('Common_12_Rounds.obl', 'w').write(txt)
json.dump({'cases': names, 'rows': rows, 'counts': counts}, open('replay.json', 'w'), indent=0)
print(n, 'cases', sum(1 for j in J if not j.startswith('#')), 'judgments; counts', counts)
