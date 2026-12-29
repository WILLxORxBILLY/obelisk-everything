"""Exact small-instance decision procedure on a compiled return graph.
Edges may bundle several ticks. No numerical LP, bound on K, or prior.
Enumerating simple cycles and positive relations is for small graphs only.
"""
from fractions import Fraction as Q
from collections import Counter, defaultdict, deque
from itertools import combinations
from math import lcm
import sys

if not __debug__:raise RuntimeError('Enable assertions')
ROOT=0

def add(x,y):return tuple(a+b for a,b in zip(x,y,strict=True))

def circuits(G):
    # vertices are integers. Enumerate simple directed circuits once.
    out=defaultdict(list)
    for k,(i,j,b,w) in G.items():out[i].append((k,j))
    def visit(a,v,seen,p):
        for e,u in out[v]:
            if u==a:yield p+(e,)
            elif u>a and u not in seen:yield from visit(a,u,seen|{u},p+(e,))
    for a in sorted(out):yield from visit(a,a,{a},())

def relation(cols):
    # Equal to a positive null vector only if the kernel is a line.
    n=len(cols)
    rows=[list(map(Q,row)) for row in zip(*cols,strict=True)]
    piv=[]
    for j in range(n):
        p=len(piv)
        r=next((k for k in range(p,len(rows)) if rows[k][j]),None)
        if r is None:continue
        rows[r],rows[p]=rows[p],rows[r]
        rows[p]=[x/rows[p][j] for x in rows[p]]
        for k in range(len(rows)):
            if k!=p:
                rows[k]=[x-rows[k][j]*y for x,y in zip(rows[k],rows[p])]
        piv.append(j)
    if len(piv)!=n-1:return
    f=next(i for i in range(n) if i not in piv)
    x=[Q(1)]*n
    for i,p in enumerate(piv):x[p]=-rows[i][f]
    if min(x)<=0:return
    d=lcm(*(z.denominator for z in x))
    return [int(d*z) for z in x]

def paths(G,back=False):
    # root to vertex, or vertex to root in the original graph
    t={ROOT:()}; queue=deque([ROOT])
    while queue:
        v=queue.popleft()
        for k,(a,b,*_) in G.items():
            if back:a,b=b,a
            if a==v and b not in t:
                t[b]=((k,)+t[a] if back else t[a]+(k,))
                queue.append(b)
    return t

def value(G,path,i):
    seq=[G[e][i] for e in path]
    return tuple(map(sum,zip(*seq,strict=True))) if seq else (0,)*len(next(iter(G.values()))[i])

def live(G):
    while G:
        front,back=paths(G),paths(G,True)
        G={e:r for e,r in G.items() if r[0] in front and r[1] in back}
        if not G:break
        cs=list(circuits(G))
        cols=[value(G,c,2) for c in cs]
        flow=Counter()
        for n in range(1,min(len(cs),len(cols[0])+1)+1):
            for ids in combinations(range(len(cs)),n):
                x=relation([cols[i] for i in ids])
                if x:
                    for j,a in zip(ids,x):
                        for k in cs[j]:flow[k]+=a
        if set(flow)==set(G):return G,flow
        G={k:r for k,r in G.items() if flow[k]}
    return {},Counter()

def validate(G,flow):
    bal=Counter(); col=(0,)*len(next(iter(G.values()))[2])
    for e,(i,j,b,_) in G.items():
        assert flow[e]>0
        bal[i]+=flow[e]; bal[j]-=flow[e]
        col=add(col,tuple(a*flow[e] for a in b))
    assert not any(bal.values()) and not any(col)

def decide(graph):
    G,flow=live(graph)
    if not G:return ('infeasible',0)
    validate(G,flow)
    pre,post=paths(G),paths(G,True)
    F={v:value(G,p,3) for v,p in pre.items()}
    for e,(i,j,b,d) in G.items():
        if add(F[i],d)==F[j]:continue
        for p in (pre[j]+post[j],pre[i]+(e,)+post[j]):
            if not any(value(G,p,3)):continue
            assert len(p)<=2*len(pre)-1
            # Preserve root connectivity and reserve one bad word.
            rem=Counter({k:(len(p)+1)*a for k,a in flow.items()})
            rem.subtract(p)
            assert min(rem.values())>0
            validate(G,rem+Counter(p))
            return ('biased',len(G),p,value(G,p,3))
        raise AssertionError
    return ('forced',len(G))

# Two flat names, one curved name with ranks 0 and 1.
# Each word indicates a projected cycle with zero lap displacement.
def label(w):
    a,b,x,y=(w.count(i) for i in 'AB01')
    return (a-x-y,b-x-y),(a-2*x,b-2*x,y-x)

def line(i,j,w):return (i,j,*label(w))
def suite():
    print('Python',sys.version.split()[0])
    exact={'E':line(0,0,'0AA0BB1AA1BB')}
    light={'L':line(0,0,'0A0BBB1A1BBB')}
    heavy={'H':line(0,0,'0AAA0B1AAA1B')}
    variable={'start':line(0,1,'0A'),'finish':line(1,0,'A0BB1AA1BB'),
              'waitA':line(1,1,'A')}
    # Optional idle insertions on flats and a loop from the second A block.
    roomy={'start':line(0,1,'0A'),'middle':line(1,2,'A0B'),
           'late':line(2,3,'B1'),'finish':line(3,0,'AA1BB'),
           'waitA':line(1,1,'A'),'waitB':line(2,2,'B'),'loop':line(3,3,'A1A1')}
    for G,verdict in [(light,'infeasible'),(exact,'forced'),(exact|light,'forced'),
            (light|heavy,'biased'),(variable,'forced'),(roomy,'biased')]:
        r=decide(G)
        print(tuple(G),r)
        assert r[0]==verdict
    assert decide(variable)[1]==2 and decide(exact|light)[1]==1
    # Compare all menus in a bounded example to an independent search
    # through controllers with at most seven copies of each candidate.
    words=['0'+'A'*a+'0'+'B'*b+'1A1B' for a in range(1,6) for b in range(1,6)]
    from itertools import product
    nt=0
    for pairs in combinations(words,2):
        out=decide({i:line(0,0,w) for i,w in enumerate(pairs)})
        ok=bad=False
        for k,l in product(range(8),repeat=2):
            if k+l==0:continue
            if any(label(pairs[0]*k+pairs[1]*l)[0]):continue
            ok=True
            bad |= any(n and any(label(w)[1]) for n,w in zip((k,l),pairs))
        assert out[0]==('biased' if bad else 'forced' if ok else 'infeasible')
        nt+=1
    print('two-word menus cross-checked',nt)
    print('PASS')
if __name__=='__main__':suite()
