"""Positive one-target rules. No history access online. All tuples in issue order."""
from mount import *
from collections import Counter,defaultdict,deque
from itertools import permutations,combinations
from functools import lru_cache
L=[(1<<i)|(c&((1<<i)-1))for i,c in enumerate(B)]
tri=[lin(L,x) for x in range(256)]
def g(x,s=0):return x,s
def neg(u):return u[0],u[1]^1
def inv(u):return u[0],u[1]^q(u[0])
def mul(u,v):return u[0]^v[0],u[1]^v[1]^bit(tri[u[0]],v[0])
def W(*vs):return reduce(mul,vs,(0,0))
def hit(u,v):return b(u[0],v[0])
def code(u):return u[0]+256*u[1]
def pair(a,b):
    assert hit(a,b)
    return mul(a,b)
def delta(a,b):
    assert a[0]==b[0]
    return a[1]^b[1]
book=json.load(open('data/mount.json'))
# Frozen actuators U,V,P,-P,Q,-Q, optionally both diagonals c,d (extra copies).
# Q=VC, -Q=CV.  The two moving children Y,Z begin at VU and PU.
def make(p,u,v,x):
    c=pair(p,u);y=pair(v,u);z=c
    return (u,v,p,pair(c,u),pair(v,c),pair(c,v),c,y),(x,y,z)
def prepare(d,m=0):
    origin=[g(r,m>>i&1)for i,r in enumerate(d['initial'])]
    a=origin.copy()
    for i,j in d['steps']:a[j]=pair(a[j],a[i])
    assert [u[0]for u in a]==d['installed']
    result=make(*(a[i]for i in d['order']))
    for i,j in reversed(d['steps']):a[j]=pair(a[j],inv(a[i]))
    assert a==origin
    return result
names=['U','V','P','−P','Q','−Q','C','D','Y','Z']
small=(0,1,2,3,4,5,8,9)
full=tuple(range(10))
def write(F,s,i,reverse=False):
    j=0 if i<8 else i-7
    a=F[i]if not j else s[0]
    if not hit(s[j],a):return None
    t=list(s);t[j]=mul(t[j],inv(a) if reverse else a)
    return tuple(t)
def trace(F,v,path):
    p=[v]
    for i in path:
        v=write(F,v,i);assert v is not None;p.append(v)
    return p
def word(t=0,a=1,b=0,k=0):
    return (t,8,2+2*t+a,8+k,9-k,4-2*t+b,9,1-t)
def opened(F,s):
    x,y,z=s
    for t in range(2):
        if (x[0],y[0],z[0])==(7,F[4-2*t][0],F[1-t][0]):
            return t,delta(F[4-2*t],y)^t,1^delta(F[1-t],z)
def verify(F,v,t,a,b,k):
    h=word(t,a,b,k)
    rows=trace(F,v,h)
    x,y,z=rows[-1]
    assert opened(F,(x,y,z))==(t,a,b)
    assert delta(v[0],x)==a^b and delta(W(v[0],F[6]),rows[3][0])==1^a
    assert (rows[1][0]==pair(v[0],F[t]))
    r=rows[-1]
    for i in reversed(h):r=write(F,r,i,True)
    assert r==v
    return rows
def check_all():
    examples={}
    for key,d in book.items():
        F,start=prepare(d);p,u,v,x=[g(i[0])for i in (F[2],F[0],F[1],start[0])]
        grades=[7,7^u[0],71,7^v[0]]
        assert len(span(grades))==16 and all(b(i,j) for i,j in combinations(grades,2))
        assert [q(i)for i in grades]==[1]*4
        assert {w[0]for w in F}=={i^j for i,j in combinations(grades,2)}
        # Carry root sign masks by the very same binary additions.
        masks=[1<<i for i in range(8)]
        for i,j in d['steps']:masks[j]^=masks[i]
        ms=[masks[i] for i in d['order']]
        assert len(span(ms))==16
        assert Counter(tuple(bit(m,i)for i in ms)for m in range(256))==Counter({s:16 for s in product(range(2),repeat=4)})
        for s in product(range(2),repeat=4):
            r,l=make(*[g(w[0],i)for i,w in zip(s,[p,u,v,x])])
            for args in product(range(2),repeat=4):verify(r,l,*args)
        examples[key]=dict(actors=F,start=start,grades=grades,shift=d['shifts'],load=len(d['steps']))
    print('60 mounts, all 16 local sign patterns × 16 tight histories and their inverses')
    return examples
def closure(F,start,menu):
    lab={start:0};L=[start];out=[];dist=[0]
    for s in L:
        row=[]
        for i in menu:
            t=write(F,s,i)
            if t is not None:
                assert write(F,t,i,True)==s
                if t not in lab:lab[t]=len(L);L.append(t);dist.append(1+dist[lab[s]])
                row.append([i,lab[t]])
        out.append(row)
    assert len(L)==3200 and len({tuple(i[0]for i in s)for s in L})==400
    return L,out,dist
def counts(F,start,menu):
    L,G,dist=closure(F,start,menu)
    goals={i:opened(F,s)for i,s in enumerate(L) if opened(F,s)}
    assert len(goals)==16
    goal=trace(F,start,word())[-1];ix=L.index(goal)
    rec=[];front=Counter({0:1});arm=[Counter({0:1})for _ in (0,1)]
    for j in range(17):
        rec.append([j,sum(front.values()),sum(front[i]for i in goals),front[ix],arm[0][ix],arm[1][ix]])
        def advance(f,k):
            out=Counter()
            for s,n in f.items():
                for a,t in G[s]:
                    if k is None or j or a==k:out[t]+=n
            return out
        front=advance(front,None);arm=[advance(v,k)for k,v in enumerate(arm)]
    assert rec[8][2:]==[16,2,2,0] and not any(v[2]for v in rec[:8])
    print(len(menu),'letters, eccentricity',max(dist),'cuts 8..12',rec[8:13])
    # reconstruct all minimum paths to the two signature grades
    z=set()
    def back(s,h):
        if s==0:z.add(h);return
        for a,t in G[s]:
            r=L.index(write(F,L[s],a,True))
            if dist[r]==dist[s]-1:back(r,(a,)+h)
    for i in goals:
        if dist[i]==8:back(i,())
    assert z=={word(*args)for args in product(range(2),repeat=4)}
    return dict(layers=rec,distance=[dist.count(i)for i in range(1+max(dist))],edges=sum(map(len,G)))
if __name__=='__main__':
    examples=check_all();F,start=prepare(book['E-63-94'])
    dump('routes',dict(mounts=examples,names=names,normal=counts(F,start,small),complete=counts(F,start,full),tri=tri))
