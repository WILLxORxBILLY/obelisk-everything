"""Independent local action test and exact integer lower controls."""
from itertools import product
from collections import Counter
import json
def ev(w,b):
    # Evaluate (A-B),(B-C),(C-(-1)^b A), omit sqrt(2).
    d={0:1}
    for i in w:
        t=Counter()
        for j,s in [(i,1),((i+1)%3,1 if b and i==2 else -1)]:
            for x,z in d.items():
                t[x^1<<j]+=z*s*(-1)**((x>>(j+1)).bit_count())
        d={x:y for x,y in t.items() if y}
    return d
def proof():
    result=[]
    for n in range(0,9,2):
        passed=0
        for w in product(range(3),repeat=n):
            if any(w.count(i)%2 for i in range(3)):continue
            a,b=[ev(w,i) for i in range(2)]
            assert a!={0:-(2**(n//2))}
            passed+=set(a)==set(b)=={0} and a!=b
        result.append(passed)
    assert result==[0,0,0,0,12]
    for b in range(2):assert ev([0,1,0,2]*2,b)=={0:16*(-1)**b}
    # c_i=A_i B_i up to a fixed phase. Hit transport through C_i and C_i T_i.
    cases=[]
    for t in range(1,11):
        for delta in [0,1]:
            # Independent central sign choices except one product constraint.
            rows=[r for r in product(range(2),repeat=t) if sum(r)%2==delta]
            for j in range(t):
                assert len(set(r[:j]+r[j+1:] for r in rows))==2**(t-1)
            assert all(sum(r)%2==delta for r in rows)
        cases.append([t,4*t-2,8*t,len(rows)])
    return dict(detect=result,triangles=cases)
def bound(d):
    return max(8*((d+2)//4),20 if d>=6 else 12 if d==4 else 0)
def inventory():
    out=[]
    for d in range(2,43,2):
        n=d//2
        # b components use a triangle, the others only pairs.
        best=max(2*m+2*b for b in range(n+1) for c in range(n-b+1)
                 for m in range(3*b+2*c,n+b+2,2) if b+c>0)
        assert best==8*((n+1)//2)
        out.append([d,bound(d),best])
    return out
if __name__=='__main__':
    print(json.dumps(dict(proof=proof(),rows=inventory()),indent=1))
