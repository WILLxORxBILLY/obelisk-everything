"""Proof of the last parity (case (ii) of bucket f = 8).  Finite facts checked here:
 (1) per class with exactly three d4 blocks split (any three, any splits), d10 and d8 of kind E: c(g, g) = 8 mod 16 exactly
     when both d8 parts are E0 and (d10, |free|) is (E0, 2) or (E1, 0); otherwise 0 mod 16;
 (2) the passing such classes with both d8 E0 have (d10, |free|) in {(E0,2), (E0,6), (E1,0), (E1,4)}, and adding the all-ones
     class g1 (d10 E0 <-> E1, free set -> complement) pairs (E0,2) with (E1,4) and (E1,0) with (E0,6): one class of each pair
     has c = 8 mod 16, so N = |S3| / 2;
 (3) no class with d10 of kind E, both d8 E0, exactly one d4 block split passes the weight tests together with its partner
     g + g1; so Z_m = Z for every block m;
 (4) the counting identity |S3| = 4|L'| - 3A + 2B - C (mod 4 argument) checked on random subgroups is not needed: it is
     inclusion-exclusion; here it is checked on the real codes instead (lprime.py)."""
import itertools, collections
from bucket8 import c, adm, add
G1=(1,0,0,(0,0,0,0),63)
ok1=True; types=set(); n1=0
for e10,ka,kb,s in itertools.product((0,1),(0,1),(0,1),range(64)):
    for blocks in itertools.combinations(range(4),3):
        for sp in itertools.product((1,2,3),repeat=3):
            d4=[0,0,0,0]
            for b,p in zip(blocks,sp): d4[b]=p
            g=(e10,ka,kb,tuple(d4),s)
            if not adm(g): continue
            n1+=1; w=bin(s).count('1')
            want=8 if (ka==0 and kb==0 and (e10,w) in ((0,2),(1,0))) else 0
            if c(g,g)%16!=want: ok1=False
            if ka==0 and kb==0: types.add((e10,w))
print('(1) classes with three d4 blocks split: %d; c(g,g) mod 16 follows the rule: %s'%(n1,ok1))
print('(2) (d10, |free|) types with both d8 E0: %s'%sorted(types))
pair=lambda t:(1-t[0],6-t[1])
print('    pairs under g1: %s; each pair has exactly one type with c = 8: %s'%(sorted({tuple(sorted([t,pair(t)])) for t in types}),
      all(((t in ((0,2),(1,0)))!=(pair(t) in ((0,2),(1,0)))) for t in types)))
bad=0; n3=0
for e10,s in itertools.product((0,1),range(64)):
    for m in range(4):
        for p in (1,2,3):
            d4=[0,0,0,0]; d4[m]=p; g=(e10,0,0,tuple(d4),s)
            if adm(g):
                n3+=1
                if adm(add(g,G1)): bad+=1
print('(3) classes splitting exactly one d4 block (d10 E, d8 E0) that pass: %d; of these, with a passing partner g + g1: %d'%(n3,bad))
