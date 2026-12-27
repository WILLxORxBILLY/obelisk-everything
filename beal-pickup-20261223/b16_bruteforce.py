"""Independent check of the lattice method by plain enumeration (no solver).  For a symmetric short
list A = 7*{0, +-u} and length m, list every multiset of pairs +-v (1 <= v <= V, V the sixth-moment
bound) with  sum v^2 = 7 m U1,  sum v^4 = 343 m U2,  sum v^6 = 16807 m U3  (U_j = sum of u^(2j)),
and at most m/2 pairs (the rest of B is zeros).  Depth-first, largest v first, pruned by the targets."""
import sys, json
from b16_lattice import solve

def enumerate_partners(half, m, V):
    U = [sum(u ** (2 * j) for u in half) for j in (1, 2, 3)]
    T = [7 * m * U[0], 343 * m * U[1], 16807 * m * U[2]]
    out = []
    def dfs(v, s1, s2, s3, pairs, acc):
        if s1 == T[0] and s2 == T[1] and s3 == T[2]:
            out.append(list(acc)); return
        if v == 0 or pairs == m // 2: return
        r6 = T[2] - s3
        # remaining sixth-power budget must be reachable with values <= v: need r6 <= (m//2 - pairs) * v^6
        if r6 > (m // 2 - pairs) * v ** 6: return
        k = 0
        while True:
            n1, n2, n3 = s1 + k * v * v, s2 + k * v ** 4, s3 + k * v ** 6
            if n1 > T[0] or n2 > T[1] or n3 > T[2] or pairs + k > m // 2: break
            dfs(v - 1, n1, n2, n3, pairs + k, acc + [v] * k)
            k += 1
    dfs(V, 0, 0, 0, 0, [])
    return out

if __name__ == "__main__":
    results = []
    for a0, half, m in [(1, [1, 1, 2], 26), (1, [1, 1, 2], 32), (1, [1, 1, 2], 33), (1, [1, 1, 2], 39),
                        (1, [1, 2, 2], 32), (1, [1, 2, 2], 40), (1, [1, 1, 3], 45), (1, [1, 1, 3], 59)]:
        A = sorted([0] * a0 + [s * 7 * u for u in half for s in (1, -1)])
        V = int((m / 7 * sum(x ** 6 for x in A)) ** (1 / 6)) + 1
        sols = enumerate_partners(half, m, V)
        sols_nz = [s for s in sols if any(v % 7 for v in s)]
        st, B = solve(7, m, V, a0, half, 60)
        lat = "found" if B else st
        enum = "found" if sols_nz else "INFEASIBLE"
        print(f"A={A} m={m} V={V}: enumeration {len(sols_nz)} partner(s) -> {enum}; lattice -> {lat}; "
              f"{'agree' if enum == lat else 'DISAGREE'}", flush=True)
        results.append({"A": A, "m": m, "enumeration": len(sols_nz), "lattice": lat})
    json.dump(results, open("b16_bruteforce.json", "w"))
