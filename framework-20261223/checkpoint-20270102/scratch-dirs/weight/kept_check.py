# My own check of the Ellis session's attack: orbits of readers (by meaning) under the turns that leave a kept set K alone,
# that is turns by things silent to every member of K (step 64: "When some items are kept, only the turns that leave them
# alone still fire").
import sys; sys.path.insert(0, '.')
from weight_scan import Start, linked_starts
def orbits_kept(S, K):
    R = S.made(); span = set()
    # actors: readers silent to all of K (turns by made things; by Pusey's check the same orbits as by start items when K is empty)
    actors = [a for a in R if all(S.B(a, k) == 0 for k in K)]
    left = set(R); count = 0
    while left:
        v = left.pop(); count += 1; st = [v]; seen = {v}
        while st:
            u = st.pop()
            for a in actors:
                w = u ^ a if S.B(u, a) else u
                if w not in seen: seen.add(w); st.append(w); left.discard(w)
    return count
def full_silent_set(S):
    # a largest set of readers silent to each other, greedy from start item 0 (enough for a lower bound)
    R = sorted(S.made()); K = []
    for v in R:
        if all(S.B(v, k) == 0 for k in K): K.append(v)
    return K
named = {"bare pair": Start(2, [(0, 1)]), "row of 6": Start(6, [(i, i + 1) for i in range(5)]),
         "E6": Start(6, [(0, 1), (1, 2), (2, 3), (3, 4), (2, 5)]),
         "E8": Start(8, [(0, 1), (1, 2), (2, 3), (3, 4), (4, 5), (5, 6), (2, 7)])}
for name, S in named.items():
    f0 = orbits_kept(S, []) - 1; f1 = orbits_kept(S, [1]) - 1; K = full_silent_set(S); fk = orbits_kept(S, K) - 1
    print(f"{name:10s} free weights: nothing kept {f0}; start item 0 kept {f1}; a full silent set of {len(K)} kept {fk}")
tot = 0; none_left = 0
for S in linked_starts(6):
    f = orbits_kept(S, [1]) - 1; tot += f; none_left += (f == 0)
print(f"142 linked starts, start item 0 kept: free weights {tot} in all; starts with none left: {none_left}")
tmin = tmax = 0; tstart_min = 0
for S in linked_starts(6):
    R = sorted(S.made())
    vals = [orbits_kept(S, [c]) - 1 for c in R]
    tmin += min(vals); tmax += max(vals)
    tstart_min += min(orbits_kept(S, [1 << i]) - 1 for i in range(S.n))
print(f"142 linked starts, one thing kept: least over the kept thing {tmin}, most {tmax}; least over start items only {tstart_min}")
