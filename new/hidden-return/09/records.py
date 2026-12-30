"""Finite separators for synchronized rays. Tokens are signed integers.
Involutions have positive names in the set invs and are normalized on reversal.
All series calculations below use integers, including the truncated inverse."""
from collections import Counter,defaultdict
from itertools import permutations,product
from math import lcm
from machine import save

def red(w):
    p=[]
    for x in w:
        if p and p[-1]==-x:p.pop()
        else:p.append(x)
    return tuple(p)
def inv(w):return tuple(-x for x in w[::-1])
def power(w,n):return red(w*n if n>=0 else inv(w)*(-n))
def traced(w,invs,p=0):
    path=[]
    for x in w:
        if abs(x) in invs:
            path.append((1-2*p)*2*abs(x));p^=1
        else:path.append((1 if x>0 else -1)*(2*abs(x)+p))
    return red(path),p

def lift(ray,invs):
    u,v,w=ray
    a,p=traced(u,invs)
    b,q=traced(v,invs,p)
    assert p==q
    c,e=traced(w,invs,p)
    return red(a+c),red(inv(c)+b+c),e
def series(w,d):
    p={():1}
    for g in w:
        t=Counter(p)
        for a,n in p.items():
            for k in range(1,d-len(a)+1):
                t[a+(abs(g),)*k]+=n*(-1 if g<0 else 1)**k
                if g>0:break
        p={k:v for k,v in t.items() if v}
    return p
def first(a,b):
    if a==b:return None
    for d in range(1,len(a)+len(b)+1):
        p=Counter(series(a,d));p.subtract(series(b,d))
        for t in sorted(p):
            if p[t]:return d,t,p[t]
    raise AssertionError()
def sep(a,b,invs=()):
    X,A,h=lift(a,invs);Y,B,j=lift(b,invs)
    if h!=j:return dict(test='layer')
    r=first(A,B);t=first(X,Y)
    if r is None and t is None:return dict(test='collision',index=0)
    if r is None or (t and t[0]<r[0]):return dict(test='constant',moduli=[[t[0],abs(t[2])+1]])
    d,v,z=r
    b0=series(X,d).get(v,0)-series(Y,d).get(v,0)
    if b0%z:return dict(test='residue',moduli=[[d,abs(z)]])
    k=-b0//z
    x,y=red(X+power(A,k)),red(Y+power(B,k))
    t=first(x,y)
    if not t:return dict(test='collision',index=k)
    depth,_,c=t;m=abs(c)+1
    # A finite upper bound from the full set of unit series.
    alphabet=set(map(abs,X+A+Y+B));order=m**sum(len(alphabet)**i for i in range(1,depth+1))
    return dict(test='lift',index=k,moduli=[[depth,m],[d,abs(z)*order]])
def rays(u,v,w,r,s,t,invs=()):
    i,j=len(v),len(s)
    assert i and j
    step=lcm(i,j)
    start=max(len(u+w),len(r+t))
    for k in range(start,start+step):
        if (k-len(u+w))%i or (k-len(r+t))%j:continue
        a=u+v*((k-len(u+w))//i);b=r+s*((k-len(r+t))//j)
        p=v*(step//i);q=s*(step//j)
        n=2 if invs else 1
        return [sep((a+p*g,p*n,w),(b+q*g,q*n,t),invs) for g in range(n)]
    return []
def width(n):
    return max([(n,(n,0))]+[(lcm(i,j),(i,j)) for i in range(1,n) for j in range(1,n+1-i)]) if n>=3 else (1,(1,0))
def hit(N,a,b):
    x,y=0,b[0]
    for i in range(1,N*N+1):
        x,y=a[x],a[y]
        if b[x]==y:return i
    raise AssertionError()
def rec():
    nums=[]
    for n in range(1,17):
        h,(r,s)=width(n)
        a=[(i+1)%r for i in range(r)]+[r+(j+1)%s for j in range(s)]
        b=list(range(len(a)))
        if n>2:
            y=r if s else 1
            b[0],b[y]=y,0
        assert hit(n,a,b)==h
        if n<=5:
            p=list(permutations(range(n)))
            assert h==max(hit(n,x,y) for x,y in product(p,repeat=2))
        nums.append(dict(n=n,first=h,cycles=[r,s],a=a,b=b))
    fail=rays((1,),(1,),(2,),(2,1),(1,),())
    tied=rays((1,2),(1,2),(3,),(3,1,2),(1,2),(),{1,2,3})
    good=rays((1,),(1,),(2,),(2,2),(1,),())
    assert fail[0]['index']==-1 and tied[1]['index']==-1 and good[0]['test']!='collision'
    cases=0
    for v,w in product(product((1,2),repeat=2),repeat=2):
        for a,b in product(((),(1,),(2,)),repeat=2):
            A=(a,v,b);B=(b,w,a)
            X,U,_=lift(A,());Y,V,_=lift(B,())
            z=sep(A,B)
            if z['test']=='collision':
                k=z['index'];assert red(X+power(U,k))==red(Y+power(V,k))
            else:
                for k in range(-3,4):
                    x=red(X+power(U,k));y=red(Y+power(V,k))
                    for d,m in z['moduli']:
                        p=Counter(series(x,d));p.subtract(series(y,d))
                        if any(q%m for q in p.values()):break
                    else:raise AssertionError(z)
            cases+=1
    save('rays',dict(width=nums,free=fail,tied=tied,good=good))
    print(cases,'synchronized ray checks, exhaustive reversible recorders through 5 points')
def histories():
    def pair(x,a):
        return ((x & (((a&5)<<1)|((a&10)>>1))).bit_count()&1)
    r={}
    for n in (2,4):
        N=2**n
        cur={tuple(range(N)):1};stats=[]
        for t in range(1,11):
            nxt=defaultdict(int)
            for u,k in cur.items():
                for a in range(1,N):
                    v=tuple((x^a) if pair(x,a) else 0 for x in u)
                    if any(v):nxt[v]+=k
            cur=nxt
            c=Counter(len([x for x in w if x]) for w in cur)
            row={}
            for size,count in c.items():
                vals=[k for w,k in cur.items() if sum(x>0 for x in w)==size]
                row[n-size.bit_length()+1]=[count,min(vals),max(vals),sum(vals)]
            stats.append(row)
        r[n]=stats
    assert r[4][7][4]==[225,991872,1075200,238109760]
    save('histories',r)
    print('Exact complete-effect counts through length 10 at ranks 2 and 4')
if __name__=='__main__':rec();histories()
