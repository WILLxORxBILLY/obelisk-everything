"""Cyclic selectors. All values counted here are pre-command.
No random sampling. A slot for i is the prior number of i's in the list.
"""
import sys
from collections import Counter, defaultdict
from fractions import Fraction as Q
if not __debug__:raise RuntimeError("Use assertions")
F,C,R=286,8,512
H=448

def dot(x,y=H):return (x&y).bit_count()%2
def layer(m):                       # m visits per visible name
    assert 8*m>=F
    left=[m]*F
    for j in range(8*m):
        yield F+j%8
        i=j%F
        n=left[i]-(8*m-1-j)//F     # leave one tick per remaining block
        assert n>0
        left[i]-=n
        yield from [i]*n
    assert not any(left)

def graph(menu):
    adj=defaultdict(list)
    for f,c,s in menu:
        assert 0<=f<F<=c<F+C and 0<=s<R
        adj[f].append((c,s))
        adj[c].append((f,s))
    span={0}
    offset={0:0}
    todo=[0]
    while todo:
        i=todo.pop()
        for j,s in adj[i]:
            h=offset[i]^s
            if j in offset:
                h^=offset[j]
                if h not in span:span|={k^h for k in span}
            else:
                offset[j]=h
                todo.append(j)
    assert len(offset)==F+C and len(span)==R

def tick(m,ranks,projected):
    a=list(layer(m))
    verify(a,ranks,projected)
    return a

def verify(a,ranks,projected):
    m=len(a)//294
    assert Counter(a)==Counter({i:m for i in range(294)})
    assert a[0]==F and a[-1]<F
    assert len(ranks) in (projected,2*projected)
    lap=ranks[projected%len(ranks)]^ranks[0]
    assert (lap>0)==(len(ranks)>projected)
    delta=[r^ranks[(i+1)%len(ranks)] for i,r in enumerate(ranks)]
    assert delta==delta[:projected]*(len(ranks)//projected)
    acts=Counter()
    holds=Counter()
    for x,y in zip(a,a[1:]):
        if x==y:
            assert x<F
            holds[x]+=1
        else:
            f,v=sorted((x,y))
            assert f<F<=v
            acts[f,v,0]+=1
    menu=set(acts)|{(a[-1],F,d) for d in delta}
    # Complete the manual menu even for controls with disconnected autonomous motion.
    legal=menu|{(a[-1],F,0)}|{(a[-1],F,1<<j) for j in range(9)}
    graph(legal)
    assert all(any(f!=i for f,v,d in menu) for i in holds)
    assert sum(acts.values())+sum(holds.values())+1==len(a)
    raw=Counter(ranks)
    assert len(raw)==512
    k=m*projected
    print('K',k,'lap XOR',lap,'return',len(a)*len(ranks),'flat',m*len(ranks),
          'per profile',sorted(Counter(m*t for t in raw.values()).items()))
    n=m*len(ranks)
    assert all(sum(m*t for r,t in raw.items() if dot(r)==z)*2==n for z in (0,1))
    d,U=Q(269-17,294),Q(8,294)
    r2=d*d+U
    assert Q(16,3)*U==r2*r2/4 and r2==Q(16,21)

def bits(ranks,mask):return bytes(dot(r,mask) for r in ranks)
def complement(w):
    return bytes(1-x for x in w) in w+w
def measures(w):
    p=(w+w).index(w,1)
    return p,(p&-p).bit_length()-1

def parity(ranks):
    levels=Counter()
    for mask in range(1,R):
        w=bits(ranks,mask)
        p,b=measures(w)
        if complement(w):
            assert b>0 and w[p//2:p]==bytes(1-t for t in w[:p//2])
            levels[b]+=1
    return sorted(levels.items())

def contact(a,ranklist):
    # Check the exact contact argument including repeated flat blocks.
    edges=Counter()
    for j,u in enumerate(ranklist):
        for k,x in enumerate(a):
            y=a[(k+1)%len(a)]
            if x!=y:
                f,v=sorted((x,y))
                r=u if k+1<len(a) else ranklist[(j+1)%len(ranklist)]
                edges[f,v,r]+=1
    count=Counter((f,v) for f,v,r in edges)
    assert set(count.values())=={512}
    assert {n for n in edges.values()}=={1}
    degree=Counter(f for f,v in count)
    assert set(degree.values())=={2,4} and len(degree)==F
    print('flat incidence sums per rank',sorted(Counter(degree.values()).items()))

def missing():
    # Every mask that punctures any of seven profiles passes. The
    # eighth profile (7) has the same high eight bits at every tick.
    from itertools import pairwise
    a=list(layer(36))
    good=[((t%256)<<1)|((t//256)%2) for t in range(1536)]
    bad=[((t%256)<<1)|int((t//256)%3==2) for t in range(1536)]
    assert set(Counter(good).values())=={3} and set(Counter(bad).values())=={2,4}
    assert all(dot(good[t])==dot(bad[t])!=dot(bad[(t+128)%1536]) for t in range(1536))
    assert all(good[t]==good[t%512] for t in range(1536))
    # Between successive curves keep the preceding rank on all flats.
    # All nonzero changes therefore occur on exits to curves.
    assert all(x<F or y<F for x,y in pairwise(a+[a[0]]))
    for i,j in pairwise(a+[a[0]]):
        if j>=F:assert i<F
    assert all(0<=x^y<512 for x,y in zip(good,bad))
    print('omit profile 7, K',36*1536,'return',len(a)*1536,
          'first seven',36*3,'last',sorted(Counter(36*c for c in Counter(bad).values()).items()))

def main():
    print('Python',sys.version.split()[0])
    ordinary=list(range(512))
    a=tick(36,ordinary,256)
    assert measures(bytes(a0>=F for a0 in a))[0]==len(a)
    contact(a,ordinary)
    assert parity(ordinary)==[(j,2**(j-1)) for j in range(1,10)]
    print('parity levels',parity(ordinary),'h',measures(bits(ordinary,H)))
    # On a fixed v, each rank marks just one subcycle, in exactly the
    # same positions. Check all 512 notch masks on the subcycle index.
    point=bytes([1]+[0]*511)
    for u in range(512):
        assert bytes(t==u for t in ordinary) in point+point
    for b in range(10):
        for j in range(2**b):
            assert len({u for u in ordinary[j::2**b]})==2**(9-b)
    # Suppress the lowest bit of the rank display. Each of the other
    # eight bits takes its place in the timing scale.
    bad=[((t%256)<<1)|int(t>=512) for t in range(768)]
    tick(36,bad,768)
    assert all(complement(bits(bad,j))==(j%2==0) for j in range(1,512))
    assert all(dot(bad[t])!=dot(bad[(t+128)%768]) for t in range(768))
    print('blind control, bias of bit zero',Q(sum((-1)**(u%2) for u in bad),768),
          'levels',parity(bad))
    # With the visible record alone or the unphased point tests, a
    # permutation of the order works as well. It can break a parity.
    swapped=ordinary.copy()
    swapped[:2]=[1,0]
    tick(36,swapped,512)
    assert not complement(bits(swapped,1))
    print('swap 0,1, bit 0',measures(bits(swapped,1)),'complement',False)
    missing()
    print('PASS')

if __name__=='__main__':main()
