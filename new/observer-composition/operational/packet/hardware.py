"""Small exact checks of reversible gate parity and independently pulled back binary spans."""
from pathlib import Path
from itertools import combinations
import json

def odd(p):
    n=len(p)
    assert sorted(p)==list(range(n))
    seen=set()
    for i in range(len(p)):
        if i in seen:continue
        n-=1
        while i not in seen:
            seen.add(i)
            i=p[i]
    return n%2

def symgroup(k):
    m=(1<<k)-1
    x=list(range(m))
    a=[(-i)%m for i in x]
    b=[(1-i)%m for i in x]
    assert [b[a[i]] for i in x]==[(i+1)%m for i in x]
    assert not any(i==a[i]==b[i] for i in x)
    for j in x:
        for s in [-1,1]:
            g=[(j+s*i)%m for i in x]
            assert odd(g)==int(s<0)
            if s<0:
                v,=[i for i in x if g[i]==i]
                ext=g+[v]
                ext[v]=m
                assert not odd(ext)
            else:assert not odd(g+[m])

def closed_rank(s,menu):
    mask=sum(v<<i for i,v in enumerate(s))
    basis={}
    todo=[mask]
    while todo:
        a=todo.pop()
        while a and a.bit_length() in basis:
            a^=basis[a.bit_length()]
        if a:
            basis[a.bit_length()]=a
            for p in menu:
                todo.append(sum(((a>>x)&1)<<i for i,x in enumerate(p)))
    return len(basis)

def commutator(k):
    # Borrow a spare bit for an AND of more than two controls.
    def toggle(t,C,b):
        if len(C)<=2:
            yield (t,*C)
        else:
            for _ in range(2):
                yield from toggle(b,C[1:],t)
                yield (t,b,C[0])
    def double(t,b):
        C=[x for x in range(k) if x not in (t,b)]
        for x in C: yield (x,)
        yield from toggle(t,C,b)
        for x in C:yield (x,)
    def execute(g):
        a=list(range(1<<k))
        for t,*C in g:
            assert len(C)<=2 and len(set([t]+C))==1+len(C)
            m=sum(1<<x for x in C)
            a=[x^(1<<t) if x&m==m else x for x in a]
        return a
    p=execute(double(0,1))
    q=execute(double(2,3))
    c=[q[p[q[p[x]]]] for x in range(len(p))]
    assert {i for i,v in enumerate(c) if i!=v}=={0,1,4} and not odd(c)
    for t in range(k):
        for n in range(3):
            for controls in combinations([j for j in range(k) if j!=t],n):
                assert not odd(execute([(t,*controls)]))

if __name__=='__main__':
    d=json.loads(Path('data.json').read_text())
    s=list(map(int,d['trace']))
    a=[(i+1)%512 for i in range(512)]
    P=d['pulsePrescribed']
    F=d['pulseOptimized']
    assert odd(a) and not odd(P) and not odd(F)
    ranks=[closed_rank(s,[a]+extra) for extra in ([],[P],[F])]
    assert ranks==[265,511,265]
    print('Binary pullback ranks for advance, prescribed pulse menu and optimized pulse menu',ranks)
    for k in range(4,11):
        symgroup(k)
        commutator(k)
    print('k=4..10 all elementary gates, synthesized three-cycles and all dihedral words modulo semantic action passed.')


def global_check():
    # Tag 12 is 0 on all 8 active addresses. Borrow 9 and restore it.
    # Wire 11 serves as the inner borrow and is never a target of the original block.
    circ=[tuple(map(int,l.split())) for l in Path('gates.txt').read_text().splitlines()]
    ext=[(12,)]
    for t,*C in circ:
        if len(C)<2: ext.append((t,12,*C))
        else: ext.extend([(11,*C),(t,12,11)]*2)
    ext.append((12,))
    assert len(ext)==5506 and sum(len(g)==3 for g in ext)==5503
    L=1<<13
    W=[sum(((x>>j)&1)<<x for x in range(L)) for j in range(13)]
    mask=(1<<L)-1
    start=W[:]
    def evaluate(gates):
        for t,*C in gates:
            assert len(C)<=2 and len({t,*C})==1+len(C)
            v=mask
            for c in C:v&=W[c]
            W[t]^=v
    evaluate(ext)
    s=list(map(int,Path('winner.txt').read_text().strip()))
    Q=[sum(s[(i+j)%512]<<j for j in range(9)) for i in range(512)]
    h={x:Q[(i+1)%512] for i,x in enumerate(Q)}
    for x in range(L):
        y=sum(((w>>x)&1)<<j for j,w in enumerate(W))
        assert y==(x if x>=4096 else (x&~511)|h[x&511])
    evaluate(reversed(ext))
    assert W==start
    print('Full packet 13-wire controlled circuit, 5506 gates verified both ways on all 8192 physical words.')

if __name__=='__main__':
    global_check()
