"""One signed controller for all six actual panels at once. Python 3, GF(2)."""
import itertools,json,sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/'15'))
from force import faces,dot,rank,bits,parity,b,edge,actual
assert __debug__
E=json.loads(Path('../15/data.json').read_text())['eight']
L=[[0]+E['P']+W for W in [E['pre']]+E['sets']]
def edges(X):return itertools.combinations(X,2)
def assignments():
    for i,X in enumerate(L):
        for a,b0 in edges(sorted(X)):
            for k in X:
                if k not in (a,b0):yield i,edge(a^k,b0^k),(a,b0,k)
I={}
for _,e,_ in assignments():I.setdefault(e,len(I))
def solve(rows):
    p={}
    for r,v in rows:
        while r and (k:=r.bit_length()-1) in p:
            a,c=p[k];r^=a;v^=c
        if r:p[k]=r,v
        elif v:raise ValueError('inconsistent')
    z=0
    for k,(r,v)in sorted(p.items()):
        if dot(z,r)^v:z|=1<<k
    return z
def square(X):
    for (a,b0),(c,d) in faces(len(X)):
        yield [X[a]^X[c],X[b0]^X[c],X[b0]^X[d],X[a]^X[d]]
def triangles(X):
    for a,b0,c in itertools.combinations(X,3):
        s=next(x for x in X if x not in (a,b0,c))
        yield [s^a,s^b0,s^c],s,[a,b0,c]
def around(f):return zip(f,f[1:]+f[:1])
def row(f):return sum(1<<I[edge(a,b0)]for a,b0 in around(f))
def exchange(X):
    i,j,k=X[:3]
    return [i^j,j^k,i^k]
def line(X,z):
    # Recover the sheet attached to the lower local letter.
    V={X[0]^X[1]:0}
    for a,b0 in edges(X):
        u=a^b0
        assert u in V
        for c in X:
            if c not in (a,b0):
                for t,r in [(a,b0),(b0,a)]:
                    v=t^c
                    g=V[u]^(z>>I[edge(u,v)]&1)^int((X.index(r)<X.index(t))!=(X.index(c)<X.index(t)))
                    if v in V:assert V[v]==g
                    V[v]=g
    return V
def lift(z,f,p):
    seq=[]
    for a,b0 in around(f):
        e=I[edge(a,b0)]
        t=p^(z>>e&1)
        seq.append((2*e+(p if a<b0 else t),a>b0))
        p=t
    return seq
def mask(w):return sum(1<<e for e,k in w)
# Three exceptional triangles of new letters. They alter the projected periods.
FLAGS=[[1,184,217],[95,238,230],[209,238,104]]
marked={edge(a,c)for x in FLAGS for a,c in edges(x)}
def compiler():
    A=[(row(f),0)for X in L for f in square(X)]
    # Keep the published elimination order explicitly.
    J=[item for X in L for item in ([(row(f),0)for f,_,_ in triangles(X)]+[(row(exchange(X)),1)])]
    z=solve(A+J)
    Q=[lift(z,f,p) for X in L for f in square(X)for p in [0,1]]
    U=[(mask(w),0,0)for w in Q]
    for X in L:
        V=line(X,z)
        for f,s,T in triangles(X):
            h=parity(int(edge(a,c)in marked)for a,c in edges(T))
            for p in [0,1]:
                label=p^V[f[0]]^int(X.index(T[0])>X.index(s))
                U.append((mask(lift(z,f,p)),label|h,(1-label)|h))
    x=solve((r,v)for r,v,_ in U)
    y=solve((r,v)for r,_,v in U)
    R=[]
    for w in Q:
        a=u=v=0
        for e,rev in w:
            c=x>>e&1;d=y>>e&1
            a^=d&(u^(c if rev else 0));u^=c;v^=d
        assert u==v==0
        R.append((mask(w),a^1))
    k=solve(R)
    T=[]
    for (a,c),i in I.items():
        T.append([a,c,z>>i&1]+[[m>>(2*i+p)&1 for m in (x,y,k)]for p in range(2)])
    return T,[rank(r for r,*_ in M)for M in [A,A+J,U,R]]
def step(T,a,c,P,loss=False):
    p,u,s=P
    lo,hi,z,*tags=T[I[edge(a,c)]]
    assert [lo,hi]==sorted([a,c])
    t=p^z
    x,y,k=tags[p if a<c else t]
    return (t,u^x,s^(0 if loss else k)^(y&(u^(x if a>c else 0))))
def verify(T):
    details=[];seen=set();covered=set()
    for j,X in enumerate(L):
        n=0;fail=0
        for f in square(X):
            seen.add(row(f))
            i,o=f[0]^f[1],f[0]^f[3]
            assert b(8,i,o)==0 and b(8,i,f[0])==b(8,o,f[0])==1
            for p,u,s in itertools.product(range(2),repeat=3):
                state=bare=(p,u,s)
                for a,c in around(f):
                    covered.add(I[edge(a,c)])
                    new=step(T,a,c,state)
                    assert step(T,c,a,new)==state
                    state=new;bare=step(T,a,c,bare,True)
                assert state==(p,u,s^1)
                fail+=int(state!=bare);n+=1
        details.append([j,n,fail])
    assert len(covered)==len(T)==810
    return details,len(seen)
def rail_obstruction():
    # Equate the moving coordinate on each incidence. Retain a contradiction.
    names={};P={};examples=[];facts=[]
    for i,(u,v),(a,c,k)in assignments():
        for p in (u,v):
            w=p^k
            r=sum(1<<names.setdefault(t,len(names))for t in [('edge',u,v,p),('rail',i,p)])
            t=int(w<k);h=1<<len(facts);facts.append([i,p,u,v,w,k,t])
            while r and (j:=r.bit_length()-1)in P:
                x,y,z=P[j];r^=x;t^=y;h^=z
            if r:P[j]=r,t,h
            elif t:examples.append(h)
    witness=[facts[i] for i in bits(min(examples,key=int.bit_count))]
    assert len(witness)==6
    return witness
if __name__=='__main__':
    assert actual(8)==E
    T,pivots=compiler()
    panels,total=verify(T)
    print(json.dumps(dict(pivots=pivots,grades=len(set(v for e in I for v in e)),unique=total,panels=panels,witness=rail_obstruction(),marks=FLAGS,letters=L,table=T),separators=(',',':')))
