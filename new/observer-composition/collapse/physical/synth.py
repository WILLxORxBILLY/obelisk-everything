"""Constructed symplectic loaders, physical words and occupied-state witnesses."""
from pathlib import Path
from itertools import combinations, product
from functools import reduce
from operator import xor
import json

def B(x,y):
    return ((((x&0x5555)<<1)|((x&0xaaaa)>>1))&y).bit_count()&1
def axes(n):return [1<<i for i in range(n)]
def mul(cols,x):return reduce(xor,(v for i,v in enumerate(cols) if x>>i&1),0)
def span(xs):
    r={0}
    for x in xs:
        if x not in r:r.update([y^x for y in r])
    return r
def basis(xs):
    b=[]
    for x in xs:
        if x not in span(b):b.append(x)
    return b
def turn(x,a):return x^a if B(x,a) else x
def run(x,word):return reduce(turn,word,x)
def syndrome(x,W):return sum(B(x,a)<<i for i,a in enumerate(W))
def extension(n,L,R):
    """Align independent frames with the same Gram matrix, in order."""
    assert len(L)==len(R)==len(basis(L))==len(basis(R))
    word=[]
    for j,t in enumerate(R):
        s=run(L[j],word)
        if s==t:continue
        if B(s,t): word.append(s^t)
        else:
            u=next(u for u in range(1<<n) if B(s,u) and B(t,u) and
                    all(not B(s^u,z) for z in R[:j]))
            word.extend([s^u,u^t])
    assert [run(l,word) for l in L]==R
    return word
def realize(C,d):
    """Assign vectors with this alternating Gram matrix and no imposed independence."""
    n=len(C)
    c=[0]*n
    for j in range(d//2):
        edge=next(((u,v) for u,v in combinations(range(n),2)
                   if (C[u]>>v&1)^B(c[u],c[v])),None)
        if not edge:break
        u,v=edge
        bits=[((C[u]>>i&1)^B(c[u],ci), (C[v]>>i&1)^B(c[v],ci)) for i,ci in enumerate(c)]
        for i,(p,q) in enumerate(bits):c[i]^=(p+2*q)<<(2*j)
    assert gram(c)==C
    return c
def gram(X):return [syndrome(x,X) for x in X]
def forms(w):
    edges=list(combinations(range(w),2))
    for m in range(1<<len(edges)):
        C=[0]*w
        for i,(u,v) in enumerate(edges):
            if m>>i&1:C[u]|=1<<v;C[v]|=1<<u
        yield C
def make_independent(C,k):
    L=realize(C,k)
    def search(j,prefix):
        if j==len(L):return prefix
        for v in range(1,1<<k):
            if v in span(prefix) or any(B(v,x)!=B(L[j],L[i]) for i,x in enumerate(prefix)):continue
            t=search(j+1,prefix+[v])
            if t is not None:return t
    J=search(0,[])
    assert gram(J)==C
    return J
def close(U,A,guard):
    W=basis(U+(A if guard else []))
    while True:
        V=basis(W+[a for a in A if syndrome(a,W)])
        if V==W:return W
        W=V
def costs(n,W,A):
    w=len(W)
    P=[syndrome(x,W) for x in axes(n)]
    coeff={mul(W,i):i for i in range(1<<w)}
    for C in forms(w):
        if any(mul(C,syndrome(a,W)) not in [0,coeff[a]] for a in A):continue
        k=2*w-len(basis(C))
        residual=[sum((B(x,y)^((mul(C,s)&t).bit_count()&1))<<j
                      for j,(t,y) in enumerate(zip(P,axes(n)))) for s,x in zip(P,axes(n))]
        m=k+len(basis(residual))-n
        assert m>=0 and not (k%2 or m%2)
        yield k,m,C,residual
def machine(n,W,A,desc):
    k,m,C,R=desc
    J=make_independent(C,k)
    discarded=realize(R,n+m-k)
    images=[mul(J,syndrome(x,W))^(d<<k) for x,d in zip(axes(n),discarded)]
    load=extension(n+m,axes(n),images)
    mask=(1<<k)-1
    words={}
    for a in A:
        target=[mul(J,syndrome(turn(next(x for x in range(1<<n) if syndrome(x,W)==i),a),W))
                for i in axes(len(W))]
        words[a]=extension(k,J,target)
    for x in range(1<<(n+m)):
        assert run(run(x,load),load[::-1])==x
        if x>=1<<n:continue
        val=run(x,load)&mask
        assert val==mul(J,syndrome(x,W))
        for a,g in words.items():
            y=run(val,g)
            assert y==mul(J,syndrome(turn(x,a),W))
            assert run(y,g[::-1])==val
    decoder=[next(z for z in range(1<<k) if syndrome(z,J)==a) for a in axes(len(W))]
    return dict(k=k,m=m,encoding=J,decoder=decoder,load=load,commands=words,
                image=images,discard=discarded,form=C)
def literal(n,W,A):
    V=range(1<<n)
    occ={}
    for q in range(1<<len(W)):
        x=next(x for x in V if syndrome(x,W)==q)
        todo=[x]; reached={x}
        for z in todo:
            for a in A:
                y=turn(z,a)
                if y not in reached:todo.append(y);reached.add(y)
        occ[q]=sorted(z^x for z in reached if syndrome(z,W)==q)
    width=len(W)+len(basis(sorted(a for a in span(A) if not syndrome(a,W))))
    N=sum(map(len,occ.values()))
    assert (N==1<<len(W))==(width==len(W))
    return dict(width=width,states=N,loops=occ)
def experiment(n,U,A,guard=False):
    W=close(U,A,guard)
    actual=[a for a in A if syndrome(a,W)]
    r=len(W)-len(basis(gram(W)))
    pt=literal(n,W,actual)
    free=min(costs(n,W,actual))
    assert (free[0]==len(W))==(len(W)%2==0 and pt['width']==len(W))
    if free[0]==len(W):assert free[1]==r
    return dict(n=n,U=U,A=A,guards=guard,W=W,radical=r,
                literal=pt,allNames=literal(n,W,A) if guard else None,
                machine=machine(n,W,A,free))
if __name__=='__main__':
    cases=[experiment(*args) for args in [
        (4,[2],[1,5]),(4,[2,4],[1]),(4,[1],[8],True),
        (4,[2],[5,2]),(6,[2,4,16],[1,2]),(6,[2,16],[1,5])]]
    print([(c['W'],c['literal']['states'],c['machine']['k'],c['machine']['m']) for c in cases])
    Path('data.json').write_text(json.dumps(cases,indent=2)+'\n')
