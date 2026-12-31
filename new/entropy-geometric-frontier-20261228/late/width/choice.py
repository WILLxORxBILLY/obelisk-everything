"""Integer proof for the delayed singleton service at minimum matched loss."""
from pathlib import Path
import json
from fractions import Fraction as Q
if not __debug__: raise RuntimeError('enable assertions')
D=json.loads(Path(__file__).resolve().parents[2].joinpath('reuse/angles.json').read_text())
M=int(D['scale'])
def cos(i):
    l,h=map(int,D['nodes'][i][:2])
    return 1-Q(h,3*M),1-Q(l,3*M)
def reduce(i):
    if i<128:return ((i,1),)
    if i==128:return ()
    return ((256-i,-1),)
seen=set()
for i in range(128):
    for j in range(i,128):
        c=tuple(sorted(reduce(i+j)+reduce(j-i)))
        assert c not in seen and i+j<256
        seen.add(c)
assert len(seen)==8256
print('All 8256 nonzero unordered cosine products have distinct signatures.')
results={}; cutoff=Q(3,25)
for i in range(128):
    a,A=cos(i)
    for j in range(i+1,128):
        b,B=cos(j)
        p,P=b/(A+b),B/(a+B)
        t,T=p*(1+3*a),P*(1+3*A)
        f,F=p*(1-A),P*(1-a)
        if max(1-T,f)>cutoff or t>1:continue
        if t>9*F or 4*(1-2*f)*(1-t+F)<(t-F)**2:continue
        assert t>3*F and T<9*f and 4*(1-2*F)*(1-T+f)>(T-f)**2
        assert T<1 and max(1-t,F)<cutoff
        results[i,j]=(max(1-T,f),max(1-t,F))
l,h=results[72,105]
assert Q(114271815415726,10**15)<l<=h<Q(114271815415727,10**15)
assert all(low>h+Q(1,2000) for k,(low,high) in results.items() if k!=(72,105))
print(len(results),'feasible points below 3/25. Unique minimum (72,105).')
print('114271815415726 < error times 10^15 < 114271815415727.')
