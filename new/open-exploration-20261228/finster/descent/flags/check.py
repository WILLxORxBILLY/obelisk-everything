"""Exact flag and opposite-slot controls, with examples of every sign order."""
from fractions import Fraction as Q
from itertools import combinations,product
import sys,csv
from pathlib import Path
if not __debug__:raise SystemExit("enable assertions")
assert 2*120**2 < 192**2 and 3*20**2 < 4*19**2
assert (8+Q(16,20))/40 < Q(1,4)
rows=[]
for pos in combinations(range(4),2):
    signs=[1 if i in pos else -1 for i in range(4)]
    word=''.join('p' if i==1 else 'n' for i in signs)
    changes=[i for i in range(3) if signs[i]!=signs[i+1]]
    assert changes
    def inc(t):return sum(1 for s in signs[:t] if s<0)+sum(1 for s in signs[t:] if s>0)
    cuts=[0]+[i+1 for i in changes]+[4]
    assert sum(abs(inc(i)-inc(j)) for i,j in zip(cuts,cuts[1:]))==4
for V in [(5,3,-3,-1),(7,-3,1,-1),(6,-3,2,-1),(8,-3,-2,1),(5,2,-2,-1),(4,3,-2,-1),(4,0,0,0)]:
    assert sum(V)==4
    v=sorted(V,key=lambda x:-abs(x))
    p=sorted([z for z in v if z>0]+[0,0],reverse=True)[:2]
    n=sorted([-z for z in v if z<0]+[0,0],reverse=True)[:2]
    alpha,gamma=p[1],n[0]
    d=Q(max(0,alpha-gamma),alpha+gamma) if alpha+gamma else Q(0)
    pairs=[(i,j) for i,j in combinations(range(4),2) if v[i]*v[j]<0]
    delta=min([1]+[1-Q(abs(v[j]),abs(v[i])) for i,j in pairs])
    cap=600*Q(192,delta)**12 if delta else ''
    rows.append([' '.join(map(str,v)),str(d),str(delta),str(cap)])
    for i,j in pairs:
        a,b=abs(v[i]),abs(v[j])
        for k in range(1,20):
            s=Q(k,20)
            tr=(a*a+b*b)*(1-s)-2*a*b*s
            assert (tr*tr>=4*a*a*b*b)==(s<=Q((a-b)**2,(a+b)**2))
out='eigenvalues,d,delta,flag_limit\n'+''.join(','.join(row)+'\n' for row in rows)
if sys.argv[1:]==['--write']:Path('gaps.csv').write_text(out)
assert Path('gaps.csv').read_text()==out
print("PASS all six sign orders, flag constants, seven spectra and opposite-block tests")
