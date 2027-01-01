"""Separate brute controls of the binary interval and permutation-class compilers."""
from pathlib import Path
import random,sys,itertools as I,os,json
from collections import Counter
root=Path(__file__).resolve().parents[1];sys.path.insert(0,str(root/'compiler'))
from domain import *
from twins import Twins
R=random.Random(324)
def clique(n):return [[int(i!=j) for i in range(n)] for j in range(n)]
def literal(P,Q,G,cuts=(),marker=None):
    # Direct word DFS, independent of both compilers.
    n=len(P);terms={};ways=Counter()
    def visit(c,e,h,p):
        ways[tuple(c),e,p]+=1
        k=sum(c)
        if cuts==None and not e:visit(c,e+1,h+(-1,),p)
        if cuts!=None and e<len(cuts) and k==cuts[e]:
            if marker is None or marker[0]==sum(x*b for x,b in zip(c,marker[1]))%2:
                visit(c,e+1,h+(-1-e,),p)
            return
        if c==list(Q) and (cuts!=None or e):
            terms[h]=p;return
        for i in range(n):
            if c[i]>=Q[i] or (P[i]^sum(x*g for x,g in zip(c,G[i])))%2==0:continue
            d=c.copy();d[i]+=1
            visit(d,e,h+(i,),p^(sum(c[j]*G[i][j] for j in range(i+1,n))%2))
    visit([0]*n,0,(),0)
    return terms,ways
def info(T):
    F=set();pref=set()
    for w in T:
        for i in range(len(w)+1):
            pref.add(w[:i]);F.update(w[i:k] for k in range(i,len(w)+1))
    return F,pref
def randomfrags(n,cuts):
    letters=list(range(n))+[-1-i for i in range(1 if cuts is None else len(cuts))]
    return {tuple(R.choices(letters,k=R.randint(0,7))) for _ in range(10)}
x=y=0
for n in range(1,6):
    for _ in range(95):
        Q=R.choices(range(4),k=n)
        if sum(Q)>8:continue
        P=R.choices([0,1],k=n)
        cuts=None if R.randrange(5)==0 else sorted(R.choices(range(sum(Q)+1),k=R.randrange(4)))
        L=Language(P,Q,cuts);W,_=literal(P,Q,clique(n),cuts)
        F,pref=info(W)
        members={}
        for h in pref:
            members.setdefault((tuple(h.count(i) for i in range(n)),sum(i<0 for i in h)),h)
        for u in F|randomfrags(n,cuts):
            z=L.scan(u)
            w=L.witness(z)
            assert (w is not None)==(u in F),(P,Q,cuts,u,w)
            if w:
                c,e=w
                assert members[c,e]+u in pref
            x+=1
        y+=1
print('Complete, arbitrary quotas 0..3, fixed including repeated cuts or free marker',y,'banks,',x,'witness decisions')
# No product growth in bit lengths. Force every admissible k by using a single marker.
cases=0
for n in range(1,8):
    for _ in range(70):
        Q=R.choices(range(5),k=n);P=R.choices([0,1],k=n)
        if sum(Q)>16:continue
        H=set()
        def valid(c):
            k=sum(c)
            return (sum((2*p-1)*(z%2) for p,z in zip(P,c))==k%2 and
                (not k or any(z and p for z,p in zip(c,P))) and
                (c==tuple(Q) or any(z<q and (p^(z%2)^(k%2)) for p,z,q in zip(P,c,Q))))
        if valid(tuple(Q)):
            H={sum(c) for c in product(*(range(q+1) for q in Q)) if valid(c)}
        for k in range(sum(Q)+1):
            L=Language(P,Q,[k])
            w=L.witness(L.letter(-1))
            assert bool(w)==(k in H),(P,Q,k,w)
            if w:assert valid(w[0])
            cases+=1
print('All cuts vs independent stream criterion',cases)
for n in [1,8,128,2048]:
    q=1<<200;L=Language([1]*n,[q]*n,[n*q//2])
    z=L.scan([-1,0,0])
    assert sum(L.witness(z)[0])==n*q//2
print('Complete binary quota, up to 2048 actors, each quota 2^200, a mid-cut witness')


def audit(P,Q,G,cut,mark,full=False):
    model=Twins(P,Q,G,cut,mark)
    n=len(P);C=() if cut is None else (cut,)
    T,ways=literal(P,Q,G,C,mark)
    for c in product(*(range(q+1) for q in Q)):
        for e in range(len(C)+1):
            assert model.count(c,e)==tuple(ways[c,e,i] for i in range(2)),(P,Q,G,cut,mark,c,e)
    F,V=info(T)
    for u in (F if full else set(sorted(F)[:12]))|randomfrags(n,C):
        z=model.summary(u)
        if full or len(u)<3:
            d=len(u)//2;v=model.join(model.summary(u[:d]),model.summary(u[d:]))
            assert v==(z if u in F else None)
        assert bool(model.witness(z))==(u in F),(P,Q,G,cut,mark,u)
    keys={}
    for h in sorted(V,key=lambda w:(len(w),w)):
        if not h:k=model.encode((0,)*n,0,0,0)
        else:k=model.push(keys[h[:-1]],h[-1])
        assert k is not None
        assert model.pop(k)==((h[-1],keys[h[:-1]]) if h else None)
        keys[h]=k
    assert len(V)==len(set(keys.values()))
    for o,t in Counter(k[0] for k in keys.values()).items():
        assert model.mass(o)==t
    return model,keys
jobs=counts=0
for n in range(1,5):
    for _ in range(32):
        Q=R.choices(range(3),k=n);P=R.choices([0,1],k=n)
        if sum(Q)>6:continue
        G=[[0]*n for j in range(n)]
        for i,j in I.combinations(range(n),2):G[i][j]=G[j][i]=R.randrange(2)
        m=R.choice([None]+list(range(sum(Q)+1)))
        A,B=audit(P,Q,G,m,(R.randrange(2),R.choices(range(2),k=n)))
        jobs+=1;counts+=len(B)
print('Arbitrary comparison and affine marker tests',jobs,'banks',counts,'all reachable ranks')
# Frequently permuted actors, including different parities, noncontiguous twin classes.
for P,Q in [([1,0,1,0],[2]*4),([1,0,1],[3,2,3]),([1,1,1],[1,1,1])]:
    m,v=audit(P,Q,clique(len(P)),sum(Q)//2,(0,[1]*len(P)),True)
    if len(P)==4:
        rows=json.loads((root/'evidence/addresses.json').read_text())
        assert {''.join('ABCDE'[i] for i in w):k[1] for w,k in v.items()}=={h:z[1] for h,z in rows.items()}
        print('Twins, all 231 addresses equal generated Rust. Final counts',m.count(Q,1),'types',m.types)
# Multiple genuine non-complete permutation classes
for P in ([1,1,1,1],[0,1,0,1]):
    audit(P,[1,2,1,2],[[int(i%2!=j%2) for i in range(4)] for j in range(4)],3,(1,[1,0,1,0]),True)
print('Interleaved signed transport, histogram masses, selective marker and inverse passed')

