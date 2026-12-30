"""Finite independent graph, incidence, log determinant and execution checks."""
from itertools import product,permutations
from collections import Counter
import json,sys
from pathlib import Path
from fractions import Fraction as Q

def classify(n,E,B):
    live=set(B)
    while True:
        nxt=live|{i for i,j in E if j in live}
        if nxt==live:break
        live=nxt
    ranks={}
    for _ in range(n):
        for j in live:
            preds=[i for i,w in E if w==j]
            if all(i in ranks for i in preds):
                ranks[j]=max([ranks[i]+1 for i in preds]+[0])
    if len(ranks)<len(live):return 0
    return 1+max(ranks[i] for i in B)

def paths(n,E,B):
    lengths=[]
    def visit(i,path):
        if i in path:
            lengths.append(n+1)
            return
        lengths.append(len(path)+1)
        for k in range(n):
            if (k,i) in E:visit(k,path+[i])
    for i in B:visit(i,[])
    return 0 if max(lengths)>n else max(lengths)
tally=Counter()
for i in range(512):
    E={(v,w) for v in range(3) for w in range(3) if i>> (3*v+w)&1}
    for m in range(1,8):
        B=[j for j in range(3) if m>>j&1]
        d=classify(3,E,B)
        assert d==paths(3,E,B)
        tally[d]+=1
assert sum(tally.values())==3584
designs=[]
for a,b,c,sink in product([False,True],[False,True],[False,True],range(4)):
    launches=[(0,[1,2]),(1,[2,3]),(3,[0])]
    allowed=[pair for yes,pair in zip((a,b,c),launches) if yes]
    E={(i,j) for i,W in allowed for j in W}
    d=classify(4,E,[sink])
    assert d==paths(4,E,[sink])
    designs.append(dict(active=[a,b,c],bank=sink,d=d,edges=sorted(E)))
# Exhaust all short sequences of completed update blocks for the crossing example.
# Each event starts with a position made suitable by a legal reset.
events=[(0,(1,2)),(1,(2,3)),(3,())]
visits=0
for eventword in product(range(3),repeat=4):
    for data in product(range(2),repeat=5):
        for plan in product(range(2),repeat=4):
            x=[data[0]]*4
            known=None
            v=[0]*3
            hits=[0]*3
            for j,e in enumerate(eventword):
                i,W=events[e]
                pos=x[i]
                if known is not None:assert known[1]==x[known[0]]
                visit= (known is None and not W) or (known is not None and known[0] in W)
                if visit:
                    v[e]+=1
                    hits[e]+=plan[j]
                    known=(i,pos) if plan[j] else None
                for l in W:x[l]=data[j+1]
                if not W and all(s==data[j+1] for s in x):
                    assert (known[1] if known else data[j+1])==data[j+1]
                visits+=1
            assert hits[2]<=1+v[1] and hits[1]<=1+v[0] and hits[0]<=1
# Matchings versus all Hall inequalities
masks=[]
for mask in range(512):
    def edge(i,j):return (mask>>(i*3+j))&1
    match=any(all(edge(i,p[i]) for i in range(3)) for p in permutations(range(3)))
    hall=all(sum(any(edge(i,j) and ((s>>i)&1) for i in range(3)) for j in range(3))>=s.bit_count() for s in range(8))
    assert hall==match
    if match:masks.append(mask)
# A single contact with witness (u,v) and the paired product lift
contacts=[]
for a in range(2):
    for u,v in product(range(2),repeat=2):
        def step(x,y):return (x^u^v^a^1,y^1)
        assert len({step(x,y) for x,y in product(range(2),repeat=2)})==4
        X,Y=step(u,v)
        assert X^Y==a
        contacts.append([a,u,v,X,Y])
sizes=[]
for T in range(1,10):
    for a in range(2):
        for word in product(range(2),repeat=T):
            for y in [0,1]:
                out=(a^word[-1],)+word[:-1]
                assert out[1:]+(out[0]^a,)==word
    dest=set()
    for w in product(range(2),repeat=T):
        stats=[set(),set()]
        for bit in range(2):
            x=y=bit
            tape=(0,)*T
            for a in w:
                x,y=y^a^1,y^1
                tape=(a^tape[-1],)+tape[:-1]
                assert (tape[0]^y,y)==(x,y)
            stats[0].add(x)
            stats[1].add(y)
            dest.add((tape,y))
        assert list(map(len,stats))==[2,2]
    assert len(dest)==2**(T+1)
    sizes.append([T,2**T,len(dest),2**(T-1)])
# Full log volume inequality in rational determinants. Noncommuting increments.
def det(A):return A[0]*A[2]-A[1]**2
def add(A,B):return tuple(x+y for x,y in zip(A,B))
def ray(x,y):return (x*x,x*y,y*y)
dd=0
for v,w in product(product(range(-2,3),repeat=2),repeat=2):
    for e in (Q(1,4),Q(1,16),Q(1,512)):
        base=add((e,0,e),ray(1,1))
        A,B=ray(*v),ray(*w)
        assert det(add(base,A))*det(add(base,B))>=det(base)*det(add(add(base,A),B))
        dd+=1
out=dict(tally=dict(tally),designs=designs,visits=visits,Halls=len(masks),contacts=contacts,sizes=sizes,determinants=dd)
src=json.dumps(out,sort_keys=True,separators=(',',':'))+'\n'
p=Path('certificates/contact.json')
if '--write' in sys.argv:p.write_text(src)
assert src==p.read_text()
print('3584 dependency graphs',dict(tally),visits,'watch steps, 512 Hall tables,',len(masks),'matchable, 9 tape sizes,',dd,'volume comparisons')
