"""Report 14. Print actual circuits for the two- and four-point comparisons."""
from pathlib import Path
from fractions import Fraction as Q
import sys,json,hashlib
from itertools import product
root=Path(__file__).resolve().parent
sys.path.insert(0,str(root.parent/"replace"))
from examples import Bank,bits,gamma,parse,sizes

def emit(B,en,data):
    N=B.n
    A=sum(len(x)==2 for x in B.ops)
    T=len(B.ops)-A
    w=(N+A+T+1).bit_length()
    raw=''.join(gamma(x+1) for x in (N,A,T,1))+''.join(str(len(t)-1)+''.join(
        bits(i,w) for i in t) for t in B.ops)+bits(en,w)+bits(data,w)
    assert parse(raw,False)==(N,B.ops,[en,data])
    assert len(raw)==sizes(N,A,T)['H']
    return dict(N=N,A=A,T=T,H=len(raw),sha256=hashlib.sha256(raw.encode()).hexdigest())

def dot(B,x,y):
    z=B.n
    for a,b in zip(x,y):z=B.xor(z,B.gate(a,b))
    return z

def f(B,r,i,w):
    a,b=w[:2]
    if i==0:return B.either(a,b)
    x,y,u,v=[w[2+j*r:2+j*r+r] for j in range(4)]
    P=B.xor(a,dot(B,x,y))
    T=B.xor(b,dot(B,u,v))
    g=B.gate(*w[-4:-2])
    g=B.gate(g,B.gate(*w[-2:]))
    return B.either(B.either(P,T),g)

def source(r):
    B=Bank(4*r+7)
    w=list(range(1,B.n))
    en=B.either(B.gate(B.gate(0),f(B,r,0,w)),B.gate(0,f(B,r,1,w)))
    return emit(B,en,B.n+1)

def couple(B,r,L,w):
    if L==4:
        return [(v,v) for i,j in product(range(2),repeat=2)
                for v in [[B.gate(w[0]) if i else w[0],B.gate(w[1]) if j else w[1],*w[2:]]]]
    assert L==2 and len(w)==4*r+7
    a,b=w[:2]
    xy=w[2:2+2*r]
    u=w[2+2*r:1+3*r]
    v=w[1+3*r:1+4*r]
    t=B.xor(b,dot(B,u[:-1],v))
    rest=[e for e in w if e not in (u[-1],b,v[-2])]
    return [([B.gate(u[-1]) if i else u[-1],B.xor(b,v[-2]) if i else b,*rest],
             [B.gate(a) if i else a,B.xor(t,v[-1]) if i else t,*xy,*u,B.n+i,*v,*w[-6:-2]]) for i in range(2)]

def query(r,L,R):
    # Same coupling reused for reverse test. Row 0 has no wins on this instance.
    k=4*r+6+(L==2)
    B=Bank(k*R)
    g=B.gate
    ok=[B.n]*2
    for i in range(R):
        out=[[],[]]
        for pair in couple(B,r,L,list(range(k*i,k*(i+1)))):
            for j,x in enumerate(pair):out[j].append(f(B,r,j,x))
        def unary(lst):
            d=[B.n+1]+[B.n]*L
            for t in lst:d=[d[0]]+[B.either(d[j+1],g(d[j],t)) for j in range(L)]
            return d[1:]
        d=list(map(unary,out))
        for j in range(2):
            for a,b in zip(d[j],d[1-j]):ok[j]=B.either(ok[j],g(a,g(b)))
    return emit(B,B.either(*ok),g(ok[1],g(ok[0])))

def ev(B,v):
    v=list(v)+[0,1]
    for t in B.ops:v.append(1-v[t[0]] if len(t)==1 else v[t[0]]&v[t[1]])
    return v
def run():
    # small exhaustive truth tables on actual matching and row circuits
    from collections import Counter
    checks=[]
    for L in (2,4):
        B=Bank(14+(L==2))
        C=couple(B,2,L,list(range(B.n)))
        F=[[f(B,2,j,p[j]) for j in range(2)] for p in C]
        cnt=[Counter(),Counter()]
        gaps=Counter()
        for w in product(range(2),repeat=B.n):
            v=ev(B,w)
            for j in range(2):
                cnt[j].update(tuple(v[e] for e in p[j]) for p in C)
            gaps[sum(v[b]-v[a] for a,b in F)]+=1
        assert all(len(z)==2**14 and set(z.values())=={4} for z in cnt)
        assert gaps=={0:2**B.n*(64-L)//64,1:2**B.n*L//64}
        checks.append(dict(L=L,h=14,tapes=2**B.n,multiplicity=4,gaps=dict(gaps)))
    # All ranks r >= 2, compressed independent variables for exact construction.
    rows=[]
    for a,b,u,v,g in product(range(2),repeat=5):
        # a = free first parity, b = free second tag
        X=[[(u^i),(b^i*v)] for i in range(2)]
        Y=[[a^i,b^u*v] for i in range(2)]
        sx=sum(any(p) for p in X)
        sy=sum(any(p) or g for p in Y)
        assert sy-sx==int(g and b==u*v)
        rows.append(dict(a=a,b=b,u=u,v=v,G=g,X=X,Y=Y,sx=sx,sy=sy,weight=1 if g else 15))
    costs=[]
    for r in [6,7,8,10,16,24,32,64,128]:
        item=dict(r=r,h=4*r+6,source=source(r),delta=str(Q(1,4*(4*r+7))),two=r-2,four=0)
        bound=Q(1,64)-Q(15,32*2**r)
        assert bound>=Q(1,128)>Q(item['delta'])/4
        item['wrongGTorEQ']=str(bound)
        costs.append(item)
    printed=[]
    for L in (2,4):
        p=Q(L,64)
        R=1
        while (1-p)**R>Q(1,2):R+=1
        # identity with either i.i.d. positions or common tag sweep on two a-tags
        # fixing b on both sides and keeping dot products gives a false win
        printed.append(dict(L=L,R=R,win=str(p),blank=str((1-p)**R),**query(6,L,R)))
    assert Q(15,64)*(1-Q(1,64))>Q(costs[0]['delta'])/4 # b=1, Q=0, guard off
    doc=dict(rows=rows,costs=costs,printed=printed,checks=checks)
    s=json.dumps(doc,indent=2)+'\n'
    path=root/'matching.json'
    if '--write' in sys.argv:path.write_text(s)
    assert path.read_text()==s
    for z in checks+printed:print(z)
    print('r=6',costs[0])
    print('PASS two and four, both aggregate marginals, rank series, flags, encoding')
if __name__=='__main__':run()
