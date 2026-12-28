# Agent-written, 2026-12-23. Checks that the register comparison (F8) is "does order matter" for Core signed words.
# Run: python3 -I deep-pass-20261222/tools/math_check.py   (needs numpy for the last check)
# Own reimplementation (from reading Sign.swift and F8/text.md), not collection code.
import itertools, random
def crossing(c, e):                 # Exchange.crossing, transcribed
    def x(p, m): return (not p, m)
    def z(p, m): return (p, (not m) if p else m)
    after_ex = x(False, False) if e else (False, False)
    left = z(*after_ex) if c else after_ex
    after_sign = z(False, False) if c else (False, False)
    right = x(*after_sign) if e else after_sign
    return left[1] != right[1]
print('crossing == AND:', all(crossing(c,e) == (c and e) for c in (0,1) for e in (0,1)))
def choose(p, y, n): return n != crossing(p, y != n)          # Exchange.choose
print('choose == if-then-else:', all(choose(p,y,n) == (y if p else n) for p in (0,1) for y in (0,1) for n in (0,1)))
def dot(a, b):                       # Bits.dot: XOR over sites of crossing
    r = False
    for u, v in zip(a, b): r = r != crossing(u, v)
    return r
def times(w1, w2):                   # SignedWord.times
    (x1, z1, p1), (x2, z2, p2) = w1, w2
    return (tuple(a != b for a, b in zip(x1, x2)), tuple(a != b for a, b in zip(z1, z2)), (p1 + p2 + (2 if dot(z1, x2) else 0)) % 4)
def order_matters(w1, w2): return times(w1, w2)[2] != times(w2, w1)[2]
lab = {'is': ((1,), (0,), 0), "isn't": ((0,), (1,), 0), 'both': ((1,), (1,), 1), 'neither': ((0,), (0,), 0)}   # X, Z, Y (phase as in sites()), I
F8 = {('is','is'):0,('is',"isn't"):1,('is','both'):1,('is','neither'):0,("isn't",'is'):1,("isn't","isn't"):0,("isn't",'both'):1,("isn't",'neither'):0,
      ('both','is'):1,('both',"isn't"):1,('both','both'):0,('both','neither'):0,('neither','is'):0,('neither',"isn't"):0,('neither','both'):0,('neither','neither'):0}
print('F8 table == "order matters" in Core product:', all(int(order_matters(lab[a], lab[b])) == v for (a, b), v in F8.items()))
def B(u, v):                         # F8 formula on (x,z) coordinates, extended bilinearly over sites
    r = 0
    for i in range(len(u[0])): r ^= (u[0][i] & v[1][i]) ^ (u[1][i] & v[0][i])
    return r
random.seed(1); ok = True
for n in range(1, 7):
    for _ in range(2000):
        w = [ (tuple(random.randint(0,1) for _ in range(n)), tuple(random.randint(0,1) for _ in range(n)), random.randint(0,3)) for _ in range(2)]
        ok &= int(order_matters(*w)) == B(w[0], w[1])
print('multi-site words, 12000 random pairs: B == order matters:', ok)
# The turn T_a(x) = x + B(a,x) a, against conjugation by (I + i P_a)/sqrt2 on 2x2 matrices, modulo phase
import numpy as np
I2=np.eye(2); X=np.array([[0,1],[1,0]]); Z=np.array([[1,0],[0,-1]]); Y=1j*X@Z
P={(0,0):I2,(1,0):X,(0,1):Z,(1,1):Y}
def same_mod_phase(A,Bm):
    for ph in (1,-1,1j,-1j):
        if np.allclose(A, ph*Bm): return True
    return False
ok2=True
for a in [(1,0),(0,1),(1,1)]:
    C=(I2+1j*P[a])/np.sqrt(2)
    for x in P:
        img=C@P[x]@C.conj().T
        b=(a[0]&x[1])^(a[1]&x[0]); tx=((x[0]+b*a[0])%2,(x[1]+b*a[1])%2)
        ok2 &= same_mod_phase(img,P[tx])
print('turn T_a == conjugation by (I + i P_a)/sqrt2, modulo phase, all a, x:', ok2)
# Any otherness pattern D on items (symmetric, zero diagonal) is the "order matters" pattern of some signed words:
# word_i = X on site i, times Z on every site j < i with D[i][j] = 1.
random.seed(2); ok3 = True
for n in range(2, 9):
    for _ in range(300):
        D = [[0]*n for _ in range(n)]
        for i in range(n):
            for j in range(i):
                D[i][j] = D[j][i] = random.randint(0, 1)
        words = [(tuple(int(k == i) for k in range(n)), tuple(D[i][k] if k < i else 0 for k in range(n)), 0) for i in range(n)]
        ok3 &= all(int(order_matters(words[i], words[j])) == D[i][j] for i in range(n) for j in range(n))
print('every otherness pattern on up to 8 items (2,100 random) is an "order matters" pattern:', ok3)
# For two words that are other, both orders give the same bits and phases 2 apart (opposite signs);
# for two words that are not other, both orders give the same word.
random.seed(3); ok4 = True
for n in range(1, 7):
    for _ in range(2000):
        a = (tuple(random.randint(0,1) for _ in range(n)), tuple(random.randint(0,1) for _ in range(n)), random.randint(0,3))
        b = (tuple(random.randint(0,1) for _ in range(n)), tuple(random.randint(0,1) for _ in range(n)), random.randint(0,3))
        ab, ba = times(a, b), times(b, a)
        same_bits = ab[0] == ba[0] and ab[1] == ba[1]
        ok4 &= same_bits and ((ab[2] - ba[2]) % 4 == (2 if B(a, b) else 0))
print('both orders: same bits; signs opposite exactly when the two are other (12,000 random pairs):', ok4)
