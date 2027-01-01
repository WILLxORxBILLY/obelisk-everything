"""No calibrated counts. Track both outward-path disclosures."""
from itertools import product
from fractions import Fraction as F
from pathlib import Path
import json
assert __debug__
p=json.load(open("phase.json"))['laws']['raw']['routes']
def gt(a,b): # a+b sqrt(2)>0
    if b<0:return a>0 and a*a>2*b*b
    return a>=0 and a+b>0 or a<0 and a*a<2*b*b
def act(n,b,z,u):
    return gt(2*n+2*z*b-8*u-4,-2*b-z*n)
def run(length):
    counts=[[0,0,0,0]for _ in range(4)]
    first=[];res=[]
    for i in range(length*512):
        x=p[i%512];sign=(-1)**x.bit_count()
        r=x%4;z=sign*(1-2*(r>>1))
        t=counts[r];t[0]+=1;t[1]+=z
        j=2+(z<0)
        edit=act(t[0],t[1],z,t[j])
        t[j]+=edit
        if i<512:first.append(x^(3*edit))
        if i%512==511:
            L=(i+1)//512
            scores=[];new=[[0,0]for _ in range(4)]
            for u,(n,b,e,f) in enumerate(counts):
                assert (n,b)==(L*128,L*8)
                for y,total,bias in [(u,n-e-f,b-e+f),(3^u,e+f,f-e)]:
                    assert abs(bias)<=total
                    scores.append((total,bias));new[y][0]+=total;new[y][1]+=bias
            def U(data):return str(1-sum(F(b*b,t*(i+1))for t,b in data if t))
            res.append([L,sum(t[2]+t[3]for t in counts),U(new),U(scores),scores])
    return first,res
a,r=run(512)
print('learned',r[0],r[-1])
def controls(masks,k):
    N=[0]*k;B=D=0
    forced=[0]*(1<<k);hist=[]
    for j,mask in enumerate(masks,1):
        i=min((N[i],i) for i in range(k)if mask>>i&1)[1]
        N[i]+=1;B=max(B,max(abs(k*x-j)for x in N))
        for a in range(1<<k):
            forced[a]=max(0,forced[a]+k*int(mask&~a==0)-a.bit_count())
        D=max(D,max(forced))
        assert B<=(k-1)*(2*k+D)
        hist.append([mask,i,*N,D])
    return hist
for k in [2,3]:
    for m in product(range(1,1<<k),repeat=5):controls(m,k)
menus=[y for i in range(9) for y in [3]*(2**i)+[1]*(2**i)]
tests={'blocks':controls(menus,2),'balanced':controls([3]*len(menus),2),'rare':controls([3 if i&1 else 1 for i in range(len(menus))],2)}
Path("local.json").write_text(json.dumps(dict(first=a,runs=r,tests=tests),separators=(',',':'))+'\n')
print('all menu streams length five',3**5+7**5,'checked')
