# 3-adic cyclotomic law at p = 7: 7*F_B - m*F_A in 27(1 - w) Z[w], counts by class mod 3, A u B not all in one class.
def comps(n, k=3):
    if k == 1: yield (n,); return
    for i in range(n + 1):
        for rest in comps(n - i, k - 1): yield (i,) + rest
def ok_pattern(a, b, m):
    U = 7 * (b[0] - b[2]) - m * (a[0] - a[2]); V = 7 * (b[1] - b[2]) - m * (a[1] - a[2])
    return U % 27 == 0 and V % 27 == 0 and ((U + V) // 27) % 3 == 0
def law_allows(m):
    pats = []
    for a in comps(7):
        for b in comps(m):
            occ = {r for r in range(3) if a[r] or b[r]}
            if len(occ) < 2: continue
            if ok_pattern(a, b, m): pats.append((a, b))
    return pats
known_collisions = [31, 37, 38, 39, 41, 45, 52, 54, 59, 61, 71]
forced_known = [1,2,3,4,5,6,8,9,10,11,12,13,15,16,17,18,19,20,22,25,27,29,32,36,43,50,57,64]
excl = [m for m in range(1, 140) if m % 7 and not law_allows(m)]
print("lengths excluded by the w-law (m < 140, 7 does not divide m):", excl)
print("excludes a known collision length:", [m for m in excl if m in known_collisions or (m >= 72)])
for m in (23, 24, 26, 30, 33, 34, 40, 47):
    print(m, "allowed patterns:", len(law_allows(m)))
