# Beal morning supplement, G00224 (05-sprint30-completion/Beal-morning-supplement.md, lines 440 to 484):
# k consecutive readings, reversible shift x -> (x_2..x_k, x_1 + g(x_2..x_k)); complete cycles and half-period reversal
def db_stats(k):
    N = 1 << k; m = k - 1; complete = 0; reversal = 0; gs = []
    for g in range(1 << (1 << m)):
        def step(s):
            oldest = s & 1; rest = s >> 1
            return rest | ((oldest ^ (g >> rest & 1)) << m)
        s, L = 0, 0
        while True:
            s = step(s); L += 1
            if s == 0: break
        if L != N: continue
        complete += 1; gs.append(g)
        s = 0
        for _ in range(N // 2): s = step(s)
        rev_ok = True
        x = 0
        for _ in range(N):
            y = x
            for _ in range(N // 2): y = step(y)
            if y != (x ^ (N - 1)): rev_ok = False; break
            x = step(x)
        reversal += rev_ok
    return complete, reversal, gs
stats = {k: db_stats(k) for k in (2, 3, 4, 5)}
report("Beal 9:58 AM supplement, lines 440 to 446: complete binary-window cycles number 1, 2, 16, 2,048 for k = 2 to 5, and exact half-period reversal holds only at k = 2",
       [stats[k][0] for k in (2, 3, 4, 5)] == [1, 2, 16, 2048] and [stats[k][1] for k in (2, 3, 4, 5)] == [1, 0, 0, 0])
odd = all(bin(g).count('1') % 2 == 1 for k in (3, 4, 5) for g in stats[k][2])
# a complete cycle whose feedback is AND of all k-1 inputs plus an affine part costs at most k-2 ANDs; odd weight forces
# full degree k-1, so at least k-2 (the degree bound). Look for such a feedback at each k.
def has_and_plus_affine(k):
    m = k - 1; full_and = 1 << ((1 << m) - 1)          # truth table of x_1...x_m: only the all-ones input
    affines = set()
    for mask in range(1 << m):
        for c in (0, 1):
            tt = 0
            for u in range(1 << m):
                if (bin(u & mask).count('1') + c) % 2: tt |= 1 << u
            affines.add(tt)
    return any((full_and ^ a) in set(stats[k][2]) for a in affines)
report("lines 470 to 484: every complete-cycle feedback has odd weight (so full degree k - 1 and at least k - 2 paid ANDs), and for k = 3, 4, 5 one feedback is AND of all inputs plus an affine part, so C_min(k) = k - 2 there",
       odd and all(has_and_plus_affine(k) for k in (3, 4, 5)))
