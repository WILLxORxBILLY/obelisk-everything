"""Rebuild and check every p = 7 collision that generates the semigroups of section 16
(found by b16_p7_fixedA.py and b16_p7_sym.py), save them, and recheck all means exactly."""
import json
from fractions import Fraction as Fr
from b16_p7_fixedA import partners, check

GEN = {(1, (1, 1, 2)): [39, 73, 74, 78, 80], (1, (1, 1, 3)): [59, 61, 75, 78, 80], (1, (1, 2, 2)): [62]}
out = []
for (a0, half), ms in GEN.items():
    A = sorted([0] * a0 + [s * 7 * u for u in half for s in (1, -1)])
    for m in ms:
        st, B = None, None
        for secs in (60, 300):
            st, B = partners(half, a0, m, 24, secs)
            if B: break
        ok = B is not None and len(B) == m and check(A, B)
        first_sep = next(j for j in range(7, 30) if Fr(sum(x ** j for x in A), 7) != Fr(sum(y ** j for y in B), m)) if ok else None
        print(f"A={A} m={m} ({m % 7} mod 7): {'collision, six means equal' if ok else st}; first mean that differs: {first_sep}", flush=True)
        if ok: out.append({"A": A, "B": B, "m": m, "first_differing_mean": first_sep})
json.dump(out, open("b16_p7_collisions.json", "w"), indent=0)
print("saved", len(out), "collisions")
