"""Lifted boundary test, then a stricter search using only positive right writes into X."""
import os,sys
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from joint import *
def lift(x):return (x&255)+256*(1^(mul(x,x)>>8))
def bfs(V,a):
    Q=deque([(V[7],())]);seen={V[7]};end=mul(V[7],V[a])
    while Q:
        x,w=Q.popleft()
        if x==end:return w
        for i,y in enumerate(V):
            if i in (7,a) or not hit(x,y):continue
            z=mul(x,y)
            assert lift(z)==lift(x)^lift(y)
            if z not in seen:Q.append((z,w+(i,)));seen.add(z)
def test():
 for tag,k,bad in product(tags,range(8),range(2)):
    p=prepare(tag,k,bad);V=enter(tag,0)
    A=[grades(V).index(x)for x in H[:4]]
    assert len({mask(x,list(map(lift,V)))for x in range(512)})==512
    T=[0]*9
    for l,(i,j) in enumerate(p['edges']):
        born(V,i,j);T.append(1<<l);T[i]|=1<<l;T[j]|=1<<l
        assert lift(V[-1])==lift(V[i])^lift(V[j])
    weak=[];bypass=[];tested=set()
    for w in language():
        W=V[:]
        for j,s in enumerate(w):
            if s=='4':continue
            a=A[int(s)];u=W[7],a
            if u not in tested:
                tested.add(u)
                if T[a] not in (0,T[7]):
                    weak.append(u);path=bfs(W,a)
                    if path:bypass.append((len(path),w[:j],a,path))
            move(W,a,7)
    if (k,bad) in ((0,0),(1,1),(2,0),(3,1)):assert not weak
    if k==7:assert weak
    assert len(weak)==len(bypass)
    print(tag,k,bad,'distinct signed requests, relaxed failures, positive signed bypasses',len(tested),len(weak),len(bypass),min(bypass,default=None))
if __name__=='__main__':test()

def universal():
 # Use the seven old fixed actors only as generators. They cannot include a or X.
 for tag in tags:
    V=enter(tag,0)
    for a in [grades(V).index(x) for x in H[:4]]:
        old=[x for i,x in enumerate(V) if i not in (a,7)]
        def reach(s):
            Q=[s];S={s}
            for x in Q:
                for y in old:
                    if hit(x,y) and mul(x,y) not in S:Q.append(mul(x,y));S.add(Q[-1])
            return S
        x=128
        Z={mask(i,list(map(lift,old))) for i in range(128)}
        C=[[i for i in range(1,256) if lift(i)^z in Z]for z in [0,lift(V[a]),lift(x),lift(V[a])^lift(x)]]
        assert sum(map(len,C))==255 and len(set(sum(C,[])))==255
        R=reach(x);T=reach(C[3][0])
        assert R=={v+256*j for v in C[2]for j in (0,1)}
        assert T=={v+256*j for v in C[3]for j in (0,1)}
        assert all(any(hit(i,v) for i in R) for v in C[1])
        def conn(s,v):return {mul(i,v)&255 for i in s if hit(i,v)}
        O={i:reach(i)for i in C[0]+C[1]}
        def meet(v,u):
            left=conn(R,v);right=conn(T,u)
            return any(left.intersection(j&255 for j in O[i])for i in right)
        for v,u in product(C[2],C[3]):assert meet(v,u) or meet(u,v)
        print('cosets',tag,a,list(map(len,C)),'signed orbits',len(R),len(T),'bridge pairs',len(C[2])*len(C[3]))
if __name__=='__main__':universal()

def protection():
 for tag,k,bad in product(tags,range(8),range(2)):
    p=prepare(tag,k,bad);V=enter(tag,0);A=[grades(V).index(x) for x in H[:4]]
    K=[]
    for j,(i,l) in enumerate(p['edges']):
        K.append((1<<i)^(1<<l)^(1<<(9+j)))
        born(V,i,l)
    if any(any(z>>a&1 and not z>>7&1 for z in (mask(i,K)for i in range(1<<k)))for a in A):continue
    protect=0;basis={}
    for w in language():
        rows=K[:]
        for s in w:
            if s=='4':continue
            a=A[int(s)]
            rows=[z^(((z>>7)&1)<<a) for z in rows]
            # Target alternatives after this write are eX + transported kernel (in output coordinates).
            for i in range(1<<k):
                v=mask(i,rows)^(1<<7)
                # Convert output coordinates to window input.
                v^=((v>>7)&1)<<a
                if v>>a&1:continue
                assert not v>>7&1
                protect|=v
                while v:
                    j=v.bit_length()
                    if j not in basis:basis[j]=v;break
                    v^=basis[j]
    print('protection',tag,k,bad,'dimension',len(basis),'roles',[i for i in range(len(V)) if protect>>i&1])
if __name__=='__main__':protection()

def spancheck():
 for n,p in product((16,44),(0,1,2,4,8)):
    S=set()
    for w in language(n):
        r=p
        for a in w:
            if a=='4':continue
            bit=1<<int(a)
            if r&bit:S.add(r^bit)
            r^=bit
    J={0}
    for x in S:J.update(j^x^min(S) for j in list(J))
    assert len(J)==16
    print('span',n,p,sorted(S))
if __name__=='__main__':spancheck()
