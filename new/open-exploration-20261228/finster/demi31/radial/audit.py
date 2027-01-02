"""Independent defeat of every losing orbit, using Fraction and no graph libraries."""
import itertools as it
from fractions import Fraction as Q
assert __debug__
V=[x for x in range(32) if x.bit_count()%2==0]
images=[[sum(1<<j for j in range(5) if x&(1<<p[j])) for x in range(32)] for p in it.permutations(range(5))]
seen=set()
for line in open('orbits.csv').readlines()[1:]:
    seq,n,ws=line.split(';')
    B=list(map(int,seq.split()))
    k=len(B)
    orb={tuple(sorted(m[x]^y for x in B)) for m in images for y in V}
    assert not seen.intersection(orb) and len(orb)*k==16*int(n)
    seen.update(orb)
    if ws.strip()=='KKT':
        assert k in (7,8,10,11)
        continue
    w=list(map(int,ws.split()))
    assert len(w)==k and min(w)>0
    c=[0,0,0]
    for i,x in enumerate(B):
        for j,y in enumerate(B):
            c[(x^y).bit_count()//2]+=w[i]*w[j]
    top=Q({7:1913,8:1455,9:1455,10:1360,11:1116}.get(k,2500),1000)
    f=Q(k,16*sum(w)**2)
    for l,h,v in [(1,min(top,Q(5,4)),c[2]),(Q(5,4),top,0)]:
        if h<=l:continue
        A=7-f*(48*c[1]+32*v)
        D=f*(200*c[0]+120*c[1]+40*v)-14
        val=lambda x:(A*x+D)*x-40
        assert val(l)<0 and (val(h)<0 or (h==Q(5,2) and val(h)==0))
        if A<0 and l<-D/(2*A)<h:assert val(-D/(2*A))<0
assert seen=={b for k in range(1,12) for b in it.combinations(V,k)}
print('independent quadratic and full-orbit audit PASS',len(seen),'unrooted panels')
