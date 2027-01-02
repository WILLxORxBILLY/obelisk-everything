# J4 steps on many joined starts whose table has rank >= 4 (dependent and degenerate allowed): order of every G_y (sympy), derived group perfect / simple by the known list, 
from flip import *
from sympy.combinatorics import Permutation, PermutationGroup
import random, collections, time
R=random.Random(5); known={120:'S5',720:'S6=Sp(4,2)',5040:'S7',40320:'S8=O+(6,2)',51840:'O-(6,2)',1451520:'Sp(6,2)',362880:'S9',3628800:'S10',348364800:'O+(8,2)',394813440:'O-(8,2)',47377612800:'Sp(8,2)',6:'S3'}
out=collections.Counter(); t0=time.time(); starts=0; perf=collections.Counter(); par=collections.Counter()
while time.time()-t0<45:
    n=R.randint(4,7); E=[e for e in itertools.combinations(range(n),2) if R.random()<R.choice([.3,.5,.8])]
    s=Sys(n,E)
    if len(comps(n,E))>1 or rank(s.adj)<4: continue
    starts+=1
    for y in R.sample(range(1,2**n),3):
        T=Sys(n,E,[y]); orb=[y]; ix={y:0}
        for x in orb:
            for L in range(n+1):
                z=T.step((x,),L)[0]
                if z not in ix: ix[z]=len(orb); orb.append(z)
        gens=[Permutation([ix[T.step((x,),L)[0]] for x in orb]) for L in range(n+1)]
        G=PermutationGroup(gens); o=G.order(); out[(rank(s.adj),known.get(o,o))]+=1
        for i in range(n):
            oo=(gens[i]*gens[n]).order(); par[('other' if y>>i&1 else 'silent',oo)]+=1
        if len(orb)<=70:
            D=G.derived_subgroup(); perf[(known.get(o,o),o//D.order(),D.is_perfect)]+=1
print(starts,'starts; (rank of start table, group on y\'s orbit):',dict(out)); print('order of T_c T_y:',dict(par)); print('(group, index of even part, even part perfect):',dict(perf))
