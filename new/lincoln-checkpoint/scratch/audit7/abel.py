# Step 3 of J4 needs NON-ABELIAN simple groups. One pair passes steps 1, 2, 4 word for word, and the conclusion is false.
from eng import *
from sympy.combinatorics import Permutation, PermutationGroup
import math
def grp(n,E,Y):                       # each y's copy lives only on what it can become
    off=0; ix={}
    for k,y in enumerate(Y):
        o=Sys(n,E,[y]); orb=[y]
        for x in orb:
            for L in range(n+1):
                z=o.step((x,),L)[0]
                if z not in orb: orb.append(z)
        for x in orb: ix[(k,x)]=len(ix)
    return PermutationGroup([Permutation([ix[(k,Sys(n,E,[Y[k]]).step((x,),L)[0])] for (k,x) in ix]) for L in range(n+1)])
for title,n,E,Ys in (('one pair',2,[(0,1)],[1,2,3]),('two silent items',2,[],[1,2,3]),('chain of 4',4,[(0,1),(1,2),(2,3)],[1,2,4,8,15])):
    one=[grp(n,E,[y]).derived_subgroup().order() for y in Ys]
    two=all(grp(n,E,[y,z]).derived_subgroup().order()==a*b for i,(y,a) in enumerate(zip(Ys,one)) for z,b in list(zip(Ys,one))[i+1:])
    print(title,'| even part per y',one,'| every two y independent',two,'| all together',grp(n,E,Ys).derived_subgroup().order(),'of',math.prod(one))
# nothing but "do nothing" commutes with the whole even part (needed to pass from linked even parts to T_c -> T_c)
for n,E,y in ((4,[(0,1),(1,2),(2,3)],1),(4,[(0,1),(1,2),(2,3)],2),(4,[(0,1),(1,2),(2,3)],15)):
    s=Sys(n,E,[y]); orb=[y]; ix={y:0}
    for x in orb:
        for L in range(n+1):
            z=s.step((x,),L)[0]
            if z not in ix: ix[z]=len(orb); orb.append(z)
    G=PermutationGroup([Permutation([ix[s.step((x,),L)[0]] for x in orb]) for L in range(n+1)]); print('y',y,'group',G.order(),'commuting with even part:',G.centralizer(G.derived_subgroup()).order())
