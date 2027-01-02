"""Are the 114 hidden pairs among sums of known codes all the twins' swap (e8 + e8 <-> d16, maybe several times)?"""
import itertools, collections
import blocks as bl
swap=0; other=[]
for length in sorted(bl.sums):
    groups={}
    for key,parts in bl.sums[length].items():
        A,P2,cl=bl.union([bl.B[nm] for nm in key]); groups.setdefault((A,P2),[]).append((key,parts,cl))
    for (A,P2),mem in groups.items():
        for (k1,p1,c1),(k2,p2,c2) in itertools.combinations(mem,2):
            if c1==c2: continue
            d1=collections.Counter(k1)-collections.Counter(k2); d2=collections.Counter(k2)-collections.Counter(k1)
            m=d1.get('e8',0)//2 if d1.get('e8',0) else d2.get('e8',0)//2
            ok=(set(d1)|set(d2))<={'e8','d16'} and ((d1=={'e8':2*m} and d2=={'d16':m}) or (d2=={'e8':2*m} and d1=={'d16':m}))
            if ok: swap+=1
            else: other.append(('+'.join(k1),'+'.join(k2)))
print('hidden pairs among sums of known codes: %d are the twins swap (e8+e8 for d16, one or more times), %d are not'%(swap,len(other)))
for x in other[:5]: print('   ',x)
# the one direction the sign sum hides, against the twins' difference
import sympy as sp
c1=bl.union([bl.B['e8'],bl.B['e8']])[2]; c2=bl.union([bl.B['d16']])[2]
d=sp.Matrix([c1.get(k,0)-c2.get(k,0) for k in bl.allk]); v=bl.ker[0]
ratio={d[i]/v[i] for i in range(len(v)) if v[i]!=0}; zero_ok=all(d[i]==0 for i in range(len(v)) if v[i]==0)
print('the one hidden direction equals the twins difference (e8+e8 minus d16) up to a factor: %s, factor %s'%(len(ratio)==1 and zero_ok,list(ratio)[0]))
