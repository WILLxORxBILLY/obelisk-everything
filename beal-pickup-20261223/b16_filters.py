"""Necessary conditions on the short list alone (section 20), from the law of 2e at roots of unity.
D(X) = 7*f_B(X) - m*f_A(X) is divisible by (X-1)^7.  At a root z, (1 - z)^7 divides D(z) in Z[z].
B is free but has m entries, so f_B(z) ranges over a finite set; A's value f_A(z) is fixed.
If no admissible f_B(z) makes D(z) divisible, A has no partner of length m.  Exact integer tests:
  z = -1:  f(-1) = E (evens - odds);  need 2^7 | 7*E_b - m*E_a,  E_b = m mod 2, |E_b| <= m.
  z = i :  f(i) = x + iy (x = n0 - n2, y = n1 - n3 over residues mod 4);  (1-i)^7 | 7 f_B - m f_A.
           (1-i)^7 = 8(1-i)·unit, so: both parts divisible by 8 and their sum by 16.
  z = w (cube root of 1): f(w) = (n0 - n2) + (n1 - n2) w;  (1-w)^7 = 27(1-w)·unit:
           both parts divisible by 27 and (part0 + part1) divisible by 81 ... computed exactly below.
"""
def ok_minus1(Ea, m):
    return any((7 * Eb - m * Ea) % 128 == 0 for Eb in range(-m, m + 1, 2))

def ok_i(xa, ya, m):
    # f_B(i) = x + i y with |x| + |y| <= m and x + y = m mod 2
    for x in range(-m, m + 1):
        for y in range(-(m - abs(x)), m - abs(x) + 1):
            if (x + y - m) % 2: continue
            X, Y = 7 * x - m * xa, 7 * y - m * ya
            # divisible by (1-i)^7 in Z[i]: divide by (1-i) seven times
            ok = True
            for _ in range(7):
                # (X + iY)/(1 - i) = ((X - Y) + i(X + Y))/2
                if (X - Y) % 2: ok = False; break
                X, Y = (X - Y) // 2, (X + Y) // 2
            if ok: return True
    return False

def ok_w(a0, a1, m):
    # f(w) = n0 + n1 w + n2 w^2 = (n0 - n2) + (n1 - n2) w.  Division by (1 - w) in Z[w]:
    # (P + Q w)/(1 - w) = ((P + Q) + (P + 2Q) w)/3 ... using 1/(1-w) = (1 - w^2)/3 = (2 + w)/3.
    for n0 in range(m + 1):
        for n1 in range(m + 1 - n0):
            n2 = m - n0 - n1
            P, Q = 7 * (n0 - n2) - m * a0, 7 * (n1 - n2) - m * a1
            ok = True
            for _ in range(7):
                # (P + Q w)(2 + w) = 2P + (P + 2Q) w + Q w^2 = (2P - Q) + (P + Q) w   (w^2 = -1 - w)
                P2, Q2 = 2 * P - Q, P + Q
                if P2 % 3 or Q2 % 3: ok = False; break
                P, Q = P2 // 3, Q2 // 3
            if ok: return True
    return False

def passes(A, m):
    Ea = sum(1 if a % 2 == 0 else -1 for a in A)
    r4 = [sum(1 for a in A if a % 4 == k) for k in range(4)]
    r3 = [sum(1 for a in A if a % 3 == k) for k in range(3)]
    return ok_minus1(Ea, m) and ok_i(r4[0] - r4[2], r4[1] - r4[3], m) and ok_w(r3[0] - r3[2], r3[1] - r3[2], m)

if __name__ == "__main__":
    import itertools, math, json
    from functools import lru_cache
    # sanity: every collision found so far must pass
    cols = [(c["A"], len(c["B"])) for c in json.load(open("b16_p7_collisions.json"))]
    cols += [(c["A"], len(c["B"])) for c in json.load(open("b16_p7_general.json"))["cases"] if c["status"] == "found"]
    print("known collisions passing all three filters:", sum(passes(A, m) for A, m in cols), "of", len(cols))
    opens = [23, 24, 26, 27, 30, 31, 32, 33, 34, 38, 40, 41, 45, 47, 52, 54, 64]
    for K in range(3, 9):
        shapes = set()
        for u in itertools.combinations_with_replacement(range(K + 1), 7):
            if u[0] != 0 or u[-1] != K or len(set(u)) < 4 or math.gcd(*u) != 1: continue
            shapes.add(min(u, tuple(sorted(K - x for x in u))))
        row = {m: sum(passes([7 * x for x in u], m) for u in shapes) for m in opens}
        print(f"K={K}: {len(shapes)} short lists; passing the filters at each open length: {row}", flush=True)
