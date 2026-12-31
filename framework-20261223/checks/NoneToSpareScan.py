"""Is the list of step 204 as short as it can be? Step 208, by trying. Agent-written, Dec 31, 2026 (Maldacena session).
Four ways allowed: answers 0 (silent) to 4. All worlds of one and of two things (5 and 625). The list is taken with all its clauses, and then with each one left out.
Counted are the worlds left in which something is other to something, and how many of these are not of the kind that step 204 ends with: nothing other to itself, the same both ways, one way at each thing, and a sum there for each pair.
For the clauses that need three things the worlds of NoneToSpare.lean are looked at."""
import itertools
CL = ("left", "right", "not nothing", "not the first", "not the second", "a thing with itself too", "one way is enough", "no names")
def goes(f, g, h, names):
    seen = {}
    for s, r, z in zip(f, g, h):
        if names:                       # a rule without names, four ways allowed
            if s == r == 0:
                if z: return False
                continue
            key = 'second' if s == 0 else 'first' if r == 0 else 'same' if s == r else 'two'; said = 0 if z == 0 else 1 if z == s else 2 if z == r else None
            if said is None: return False
        else: key, said = (s, r), z
        if seen.setdefault(key, said) != said: return False
    return True
def meets(R, drop):
    n = len(R); K = list(zip(*R)); names = "no names" != drop
    for u in range(n):
        for v in range(n):
            if not R[u][v] or (u == v and drop == "a thing with itself too") or (not R[v][u] and drop == "one way is enough"): continue
            if not any((drop == "left" or goes(R[u], R[v], R[c], names)) and (drop == "right" or goes(K[u], K[v], K[c], names)) and (drop == "not nothing" or (R[c][u], R[c][v]) != (0, 0))
                       and (drop == "not the first" or (R[c][u], R[c][v]) != (R[u][u], R[u][v])) and (drop == "not the second" or (R[c][u], R[c][v]) != (R[v][u], R[v][v])) for c in range(n)): return False
    return True
def kind(R):
    n = range(len(R)); add = lambda s, r: s or r if not (s and r) else 0
    return all(R[a][a] == 0 for a in n) and all(R[a][b] == R[b][a] for a in n for b in n) and all(not R[u][w] or not R[v][w] or R[u][w] == R[v][w] for u in n for v in n for w in n) and \
        all(any(all(R[c][w] == add(R[u][w], R[v][w]) for w in n) for c in n) for u in n for v in n if R[u][v])
three = {"left": [[4,0,4],[3,0,3],[1,0,1]], "right": [[0,1,2],[1,0,2],[1,1,0]], "no names": [[0,1,2],[1,0,0],[3,0,0]]}
worlds = [[list(v[i*n:i*n+n]) for i in range(n)] for n in (1, 2) for v in itertools.product(range(5), repeat=n*n)]; ok = True
for drop in (None,) + CL:
    l = [R for R in worlds if any(map(any, R)) and meets(R, drop)]; bad = [R for R in l if not kind(R)]; t = three.get(drop); good = t and meets(t, drop) and not kind(t) and not meets(t, None)
    print(f"{'nothing' if drop is None else drop} left out: {len(l)} worlds, {len(bad)} of another kind" + (f", first {bad[0]}" if bad else "") + (f"; of three things {t}: {good}" if t else ""))
    ok &= not bad if drop is None else bool(bad or good)
s = [[0,1,1],[1,0,1],[1,1,0]]; print("the world of one pair and what it makes meets the whole list:", meets(s, None) and kind(s)); ok &= meets(s, None) and kind(s)
print("as proved" if ok else "NOT as proved")
