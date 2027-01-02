"""All 3,600 cross pairs of the 120 sampled codes: does one g1 fit the (4,4,8) equations?  And what are the 3 numbers that the
(4,4,8) counts of a code depend on?  Test: are they an affine function of (A8, t) plus one more count?"""
import json
from fractions import Fraction as F
import level2 as L
P1,P2=L.P1,L.P2
vec={q:[L.vec(z) for z in L.codes[q]] for q in (P1,P2)}
info={q:[(r['A8'],r['t']) for r in L.rows if r['pattern']==q] for q in (P1,P2)}
fit=[]; 
for i,a in enumerate(vec[P2]):
    for j,b in enumerate(vec[P1]):
        ok,g=L.fits([x-y for x,y in zip(a,b)])
        if ok: fit.append((info[P2][i],info[P1][j],g))
print('cross pairs: %d; pairs where one g1 fits the (4,4,8) equations: %d'%(len(vec[P1])*len(vec[P2]),len(fit)))
for x in fit[:5]: print('   (A8, t) %s vs %s, g1 = %s'%x)
# what fixes the (4,4,8) counts?  rank of [A8, t, 1] and with the counts, per pattern
def rank(vs): return L.rank(vs)
for q in (P1,P2):
    X=[[a8,t,1] for a8,t in info[q]]; Y=vec[q]
    r1=rank(X); r2=rank([x+y for x,y in zip(X,Y)]); r3=rank([[1]+y for y in Y])
    print('%-15s rank of (A8, t, 1): %d; of (counts, 1): %d; of (A8, t, counts, 1): %d -> counts fixed by A8 and t: %s'%(q,r1,r3,r2,r2==r1))
# how many conditions does the next level put on a pair?  dimension of (variation span) / (shifted J)
print('conditions on a pair at (4,4,8): rank of the variations %d minus 1 for g1 = %d'%(rank([[x-y for x,y in zip(v,vec[q][0])] for q in (P1,P2) for v in vec[q][1:]]+[L.Js]), rank([[x-y for x,y in zip(v,vec[q][0])] for q in (P1,P2) for v in vec[q][1:]]+[L.Js])-1))
