"""For every table at stage 2: which parts tie, and does the balance hold?"""
import numpy as np, itertools
from orbits import KINDS
D=np.load('balance.npz'); A,B=D['E8pE8'],D['D16p']            # [kind1,kind2,kind3,P,Q,R], P=v1.v2, Q=v1.v3, R=v2.v3 (shifted by 4)
place={1,3}; word={0,2,4}; L=[2,2,4,4,4]                        # length^2 of each kind
def pr(K): return '(%s)'%', '.join(KINDS[k] for k in K)
print('grand total, every table (lengths and inner products): same in both spaces:',all((sum(A[K] for K in itertools.product(range(5),repeat=3) if tuple(L[k] for k in K)==Lt)==sum(B[K] for K in itertools.product(range(5),repeat=3) if tuple(L[k] for k in K)==Lt)).all() for Lt in itertools.product((2,4),repeat=3)))
bad=[K for K in itertools.product(range(5),repeat=3) if set(K)&place and (A[K]!=B[K]).any()]
print('parts with a place-only vector (a single 2, or two 2s): %d parts, parts that differ in some table: %d'%(sum(1 for K in itertools.product(range(5),repeat=3) if set(K)&place),len(bad)))
wordparts=[K for K in itertools.product(range(5),repeat=3) if set(K)<=word]
diff=[K for K in wordparts if (A[K]!=B[K]).any()]
print('parts made only of word vectors: %d, parts that differ in some table: %d'%(len(wordparts),len(diff)))
for K in diff: print('   differs: %-60s tables that differ: %d'%(pr(K),int((A[K]!=B[K]).sum())))
ok=True; nt=0
for Lt in itertools.product((2,4),repeat=3):
    Ks=[K for K in wordparts if tuple(L[k] for k in K)==Lt]
    sa=sum(A[K] for K in Ks); sb=sum(B[K] for K in Ks); ok&=bool((sa==sb).all()); nt+=int(((sa>0)|(sb>0)).sum())
print('sum of the word-only parts, in every one of %d tables: same in both spaces: %s'%(nt,ok))
# which kinds take part in the balance: the parts with no weight-4-with-a-2 vector, and the parts with one
no_mix=[K for K in diff if 4 not in K]; mix=[K for K in diff if 4 in K]
print('differing parts without a word that holds a 2: %d;  with one: %d'%(len(no_mix),len(mix)))
ok2=True
for Lt in itertools.product((2,4),repeat=3):
    Ks=[K for K in wordparts if tuple(L[k] for k in K)==Lt and 4 not in K]
    if Ks and not (sum(A[K] for K in Ks)==sum(B[K] for K in Ks)).all(): ok2=False
print('signed-only parts alone (no word with a 2) balance in every table: %s'%ok2)
