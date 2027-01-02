"""Finite checks for step 26e, one to three cells. Items are bit masks (X part low, Z part high).
See related/Forced-twice.md. Plain Python; any failure stops the run."""
import itertools
from collections import Counter
pc=lambda x:bin(x).count('1')
def cell(n):
    X=lambda v:v&(2**n-1);Z=lambda v:v>>n
    return list(range(4**n)),(lambda v,w:(pc(X(v)&Z(w))+pc(Z(v)&X(w)))%2),X,Z
# 1. the turn by u+v swaps every other pair
for n in(1,2,3):
    V,B,X,Z=cell(n);T=lambda a,x:x^a if B(x,a) else x
    assert all(T(u^v,u)==v and T(u^v,v)==u for u in V for v in V if B(u,v))
print('1. the turn by u+v swaps every other pair u,v: 1,2,3 cells')
# 2. half of B: s(u,v)=sum change(p(u),q(v)) ; s(u,v)+s(v,u)=B
for n in(1,2,3):
    V,B,X,Z=cell(n);s=lambda u,v:pc(X(u)&Z(v))%2
    assert all((s(u,v)+s(v,u))%2==B(u,v) for u in V for v in V)
print('2. one change per cell on an ordered frame is half of B')
# 3. F20-F22: the state of one item under traces of turns, by comparisons only, and with the direction kept
def ph_(n):
    V,B,X,Z=cell(n)
    return V,B,lambda v,w:(pc(X(v)&Z(v))+pc(X(w)&Z(w))+2*pc(Z(v)&X(w))-pc(X(v^w)&Z(v|w)))%4
def states(n,keep):
    V,B,d=ph_(n);st=(1,0);seen={st};todo=[st]
    while todo:
        l,s=todo.pop()
        for a in V[1:]:
            t=(l^a,(s+(d(a,l)==1))%2 if keep else 0) if B(l,a) else (l,s)
            if t not in seen: seen.add(t);todo.append(t)
    return len(seen)
for n in(1,2):
    V,B,d=ph_(n)
    for a in V[1:]:
        for x in V[1:]:
            if B(a,x):
                run=[];l,s=x,0
                for _ in range(5): run.append(s);s=(s+(d(a,l)==1))%2;l^=a
                assert run in([0,0,1,1,0],[0,1,1,0,0])   # the sign counts the firings that go with the direction
    print(f'3. cells={n}: states of one item by comparisons only {states(n,0)}, with the direction kept {states(n,1)}; twice flips the kept bit for every other pair')
# 4. directions on other pairs that survive composition, all squares 1 (centre holds i): GF(2) solution count
def survive(n):
    V,B,X,Z=cell(n);P=[(a,b) for a in V[1:] for b in V[1:] if a<b];ix={p:i for i,p in enumerate(P)}
    # c(a,b) in Z4: other pairs 1+2o(a,b) with o(b,a)=1-o(a,b); silent 2t; c(a,a)=0; c(0,.)=0
    def c(a,b):
        if a==0 or b==0 or a==b: return 0,0
        m=1<<ix[min(a,b),max(a,b)]
        if B(a,b): return (1,m) if a<b else (3,m)
        return 0,m
    piv={}
    for a in V[1:]:
        for b in V[1:]:
            for d in V[1:]:
                k=0;m=0
                for sg,(u,v) in((1,(a,b)),(1,(a^b,d)),(-1,(b,d)),(-1,(a,b^d))):
                    kk,mm=c(u,v);k+=sg*kk;m^=mm
                k%=4
                if k%2: return None
                r=k//2
                while m:
                    h=m.bit_length()-1
                    if h not in piv: piv[h]=(m,r);break
                    m^=piv[h][0];r^=piv[h][1]
                else:
                    if r: return None
    other=sum(1 for p in P if B(*p))
    return other,len(P)-len(piv)
for n in(1,2):
    o,k=survive(n);assert k==4**n-1-2*n
    print(f'4. cells={n}: {o} other pairs, so 2^{o} ways to direct them. Product rules that survive composition: 2^{k}, the same number as sign renamings of the {4**n-1} words, so each is a renaming of any other')
# 5. each other triple is a cycle, and a sign picks one of {a,a+x} for each target x
V,B,X,Z=cell(2)
ph=lambda v,w:(pc(X(v)&Z(v))+pc(X(w)&Z(w))+2*pc(Z(v)&X(w))-pc(X(v^w)&Z(v^w)))%4
assert all(ph(a,b)==ph(b,a^b)==ph(a^b,a) and ph(a,b)==(-ph(b,a))%4 for a in V[1:] for b in V[1:] if B(a,b))
assert all((ph(a,x)==1)!=(ph(a^x,x)==1) for x in V[1:] for a in V[1:] if B(a,x))
print('5. every other triple a,b,a+b is directed as a cycle; at every target exactly one of a, a+x is picked')
# 6. one cell with only +-1: directions vs types
V,B,X,Z=cell(1);res=Counter();seen=set()
for bits in itertools.product((0,1),repeat=9):
    c=dict(zip(itertools.product((1,2,3),repeat=2),bits));g=lambda a,b:0 if a==0 or b==0 else c[a,b]
    if any((g(a,b)+g(b,a))%2!=B(a,b) for a in V for b in V): continue
    if any((g(a,b)+g(a^b,d)+g(b,d)+g(a,b^d))%2 for a in V for b in V for d in V): continue
    d=(g(1,2),g(2,3),g(3,1));cyc=len(set(d))==1;res[('cycle' if cyc else 'ranking',sum(g(a,a) for a in(1,2,3)))]+=1;seen.add(d)
print('6. one cell, centre +-1: (shape, number of words squaring to -1):',dict(res),'distinct directions',len(seen),'of 8')
# 7. are the surviving directions of the other pairs themselves 2^11? (renamings that change no other pair are linear)
def rank(rows):
    piv={}
    for r in rows:
        while r:
            h=r.bit_length()-1
            if h in piv: r^=piv[h]
            else: piv[h]=r;break
    return len(piv)
for n in(1,2,3):
    V,B,X,Z=cell(n)
    r=rank([(1<<a)^(1<<b)^(1<<(a^b)) for a in V[1:] for b in V[1:] if B(a,b)])
    e=2*n+(n>1);print(f'7. cells={n}: those rules direct the other pairs in 2^{r} ways');assert r==4**n-1-e
    if n>1:   # the one extra renaming: q+1, q a square rule with polar B; it flips silent products only
        s=lambda v:(pc(X(v)&Z(v))+1)%2 if v else 0
        assert all((s(a)+s(b)+s(a^b))%2==(1+B(a,b))%2 for a in V[1:] for b in V[1:] if a!=b)
print('ALL PASS')
