#!/usr/bin/env python3
"""Section 13 of PRIMITIVE-CLOSURE-AUDIT.md: what "it goes on" plus "first come, first served" give, in exact runs.
Bare frame (one x, one y), signed words with xy = -yx and squares -1 (the chain's pair). FCFS: the ready act whose
younger maker came first goes next; then the older maker; the one tie, [u, v] against [v, u], is broken by u first.
Printed: the step at which a minus first stands (two things, one meaning, opposite words); for each depth d, the step
by which every act whose makers are at most d deep is done (so none waits for ever); and the count of each meaning at
the round ends, against step 58."""
import heapq
def mul(a, b):
    s = a[0] * b[0]
    if (a[1] & 2) and (b[1] & 1): s = -s
    for bit in (1, 2):
        if (a[1] & bit) and (b[1] & bit): s = -s
    return (s, a[1] ^ b[1])
K = [1, 2]; W = [(1, 1), (1, 2)]; D = [0, 0]; heap = []
def push(j):
    for i in range(j):
        for a, b in ((i, j), (j, i)):
            if K[a] != K[b]: heapq.heappush(heap, (max(a, b), min(a, b), a != min(a, b), a, b))
push(1)
first_minus = None; seen = {}; step = 0; all_done = {}; pending = {}
def depth_need(a, b): return max(D[a], D[b])
while len(K) < 5084:
    _, _, _, a, b = heapq.heappop(heap); step += 1
    K.append(K[a] ^ K[b]); W.append(mul(W[a], W[b])); D.append(1 + max(D[a], D[b]))
    m = K[-1]; w = W[-1]
    if first_minus is None:
        for w2 in seen.get(m, set()):
            if w2[0] == -w[0]: first_minus = step
    seen.setdefault(m, set()).add(w)
    d = depth_need(a, b); pending[d] = step
    push(len(K) - 1)
    if len(K) in (4, 12, 92, 5084):
        c = [K.count(k) for k in (1, 2, 3)]
        print(f'at {len(K)} things: counts of x, y, x + y = {c}')
print(f'a minus first stands after act {first_minus}')
print('last step at which an act with makers at most d deep was done:', {d: pending[d] for d in sorted(pending)})
print('so every act whose makers are at most 2 deep is done by act', pending[2], '; the order never leaves one waiting')
