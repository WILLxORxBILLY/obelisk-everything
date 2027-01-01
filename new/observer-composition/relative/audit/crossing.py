"""All static orientation choices, sign sensitivities, paired-path and crossing audits."""
from pathlib import Path
from itertools import product
import json,sys
assert __debug__
rows=[22,41,73,134,97,146,148,104]
def parity(k):return k.bit_count()&1
def coc(x,y):
    return sum(parity(y&((v%2**j)|(1<<j))) for j,v in enumerate(rows) if x>>j&1)&1
def B(x,y):return coc(x,y)^coc(y,x)
def square(x):return coc(x,x)
def act(a,x,h):
    return x^(a*B(a,x)),B(a,x)*(coc(a,x)^h)
def times(a,x):
    u,t=a;v,w=x
    return u^v,t^w^coc(u,v)
def method(a,g,h):
    x,w=g;y,r=act(a,x,h)
    return y,w^r
def double(b,v):return v[0],v[1]^B(b,v[0])
def cross(a,b):
    assert square(a)==square(b)==B(a,b)==1
    # Signed crossing twice for both choices of orientation.
    for h in range(2):
        for x in range(256):
            v=(x,0)
            assert method(a,method(a,v,h),h)==double(a,v)
            assert method(a,method(a,v,h),1-h)==v
            w=double(b,method(a,double(b,v),h))
            for beta in (0,1):assert (w==method(a,v,h^beta))==(beta==1 or not B(a,x))
        # Multiplicativity on a group-generating set against every word.
        for y in [1<<j for j in range(8)]:
            for x in range(256):
                assert method(a,times((x,0),(y,0)),h)==times(method(a,(x,0),h),method(a,(y,0),h))

def check(model):
    g=model['grades'];r,k,m,p=(g[v]for v in 'RKMP')
    cross(r,m);cross(k,p)
    target=5 if model['name']=='EchoE' else 6
    total=0
    for tr in model['traces']:
        states=[entry['grades']for entry in tr['log']]
        prog=tr['program'];L=len(prog)
        full=prog+[(i,j,1-f)for i,j,f in reversed(prog)]
        actors=sorted({state[i]for state,(i,j,f)in zip(states,full)})
        assert all(square(a)for a in actors)
        keys={a:h for h,a in enumerate(actors)}
        def test(i,j,f,state):
            a,b=state[i],state[j]
            assert B(a,b)
            return i,j,f^coc(a,b),keys[a]
        ops=[test(i,j,f,state)for (i,j,f),state in zip(full,states)]
        # Pack all 256 starting sign sections into bit positions.
        one=(1<<256)-1
        init=[sum(1<<s for s in range(256)if s>>j&1)for j in range(8)]
        for beta in product([0,1],repeat=len(keys)):
            want=tr['fault']^(tr['probe']&beta[keys[r]]&beta[keys[k]])
            for alpha in product([0,1],repeat=len(keys)):
                v=init.copy()
                for t,(i,j,offset,a) in enumerate(ops,1):
                    v[j]^=one*(offset^alpha[a])
                    if beta[a]:v[j]^=v[i]
                    if t==L:
                        assert all(s==(u^(one*(j==target and want)))for j,(s,u)in enumerate(zip(v,init)))
                assert v==init
                total+=256
        if tr['fault']==0:
            assert sum(1+2*f for i,j,f in prog)==2*L
        # Independent per-call left/right faults. Linear propagation on all odd actors.
        v=[0]*8
        for t,(i,j,_)in enumerate(prog):v[j]^=v[i]^(1<<t)
        assert v[target]==255<<(2 if target==5 else 4)
    print(model['name'],total,'signed returns and inverses, complete handedness masks, crossing and orientation tests')
    return total
assert sum(map(check,json.loads(Path('echo.json').read_text())))==1310720
