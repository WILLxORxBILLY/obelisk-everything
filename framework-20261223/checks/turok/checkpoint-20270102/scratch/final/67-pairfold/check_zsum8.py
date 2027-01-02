"""Needs check_indep.py in the same folder (it reads its algebra from there).  Full check, rank eight: every choice of parents x, y (other) and z, w (other) whose four grades add up to nothing.
Same exact algebra as check_indep.py (imported).  Checks that M is 0110 or 1001, that the two orders have one signed action,
and that the order sign is -h (0110) or +h (1001).  Lift signs: random per case (the law holds for each choice)."""
import random, collections, sys
sys.argv = ['check_zsum8.py']
src = open('check_indep.py').read().split("T = {r: tables(C)")[0]; exec(src)
T8 = tables(FIX[8]); Bt, ph, N, r = T8; rnd = random.Random(8)
pairs = [(x, y) for x in range(1, N) for y in range(x + 1, N) if Bt[x][y]]
n = bad = 0; Ms = collections.Counter()
for (x, y) in pairs:
    for (z, w) in pairs:
        if x ^ y ^ z ^ w: continue
        s = [rnd.choice((1, -1)) for _ in range(4)]; m = measure(T8, x, y, z, w, s); n += 1; Ms[m['M']] += 1
        bad += not law(m) or m['M'] not in ('0110', '1001')
print('rank 8, parents adding up to nothing (unordered parent pairs, both orders of the pairs):', n, 'M patterns', dict(Ms), 'failures', bad)
