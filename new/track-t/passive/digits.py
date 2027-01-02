"""The two distinct residue tests at n=35, with exact rational host slopes."""
from itertools import product
from fractions import Fraction as F
from wedge import slow,H,np,here
import json

n=35
S,G,X,sites=slow(n,6,fixture=True)
h=H.Cone3D(n)
ix={x:i for i,x in enumerate(sites)}
E=np.eye(2*n,dtype='int64')[:,::2]
I=np.eye(2*n,dtype='int64')[:,1::2]
assert all(ix['E',i,i]==2*i and ix['I',i,i]==2*i+1 for i in range(n))
U=np.stack([I[:,25:].sum(axis=1),E[:,4]+E[:,5]],axis=1)
assert not np.any(S@U%2)
P=np.hstack([E[:,1::2],I[:,1::2],E[:,[-1]]])
for _ in range(16):
    Y=S@U%32
    d=np.diff(Y,axis=0)
    U=(U-P@np.vstack([d[::2],d[1::2],Y[-1:]]))%32
assert not np.any(S@U%32)
W=np.vstack([U,X@U%32])
def read(z):
    y=[F(0)]*n
    for (_,i,j),v in zip(sites,z):
        y[i]+=v;y[j]+=v
    return y
def red(z):
    return z.numerator*pow(z.denominator,-1,32)%32
receipts=[]
rows=[]
for a,b in product(range(2),repeat=2):
    x=list(map(int,32+W@np.array([a,b])))
    start=read([2*n*h.vol[t]*v for t,v in zip(sites,x)])
    assert not any(map(red,start))
    vel=[F(0)]*len(x)
    for (u,v),c in h.links.items():
        z=2*n*c*(x[ix[v]]-x[ix[u]])
        vel[ix[u]]+=z;vel[ix[v]]-=z
    y=read(vel)
    assert list(map(red,y))==list(S@G%32@U%32@np.array([a,b])%32)
    q=y[10]+y[24];r=y[3]+y[31]
    assert red(q)%8==0 and red(r)%16==0
    rows.append((red(q)//8%2,red(r)//16,a,b))
    receipts.append(dict(case=f's{a}{b}',slopes=[str(q),str(r)]))
assert rows==[(a,b,a,b) for a,b in product(range(2),repeat=2)]
text=['model SlowDigits { case [s00,s01,s10,s11] }']
for name,v in zip(['eighth','sixteenth','inner','outer'],zip(*rows)):
    text.append('read '+name+' = ['+','.join(map(str,v))+']')
text+=['prove covers([eighth],inner)','refute covers([eighth],outer)',
       'refute covers([sixteenth],inner)','prove covers([sixteenth],outer)',
       'prove covers([eighth,sixteenth],inner)','prove covers([eighth,sixteenth],outer)',
       'prove force([eighth],0,outer,"free")','prove derive([eighth,sixteenth],other(inner,outer))']
(here/'digits.obl').write_text('\n'.join(text)+'\n')
(here/'digits_data.json').write_text(json.dumps(dict(n=n,baseline=32,sites=sites,
   directions=W.tolist(),receipts=receipts),separators=(',',':'))+'\n')
print(receipts)
