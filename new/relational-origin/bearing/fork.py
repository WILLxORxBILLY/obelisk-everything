"""Retain the exact old mobiles. Change ONE actor with two positive writes."""
from orbit import *
from polling import swap
V=[[5,4,2,3,1,0],[0,1,3,2,4,3,5,3]]
P6=list(range(6))
def turns(F,u,w):
    v=u
    for i in w:v=hot(F[i],v)
    return v
def offers(F,u,w):
    v=u;j=[]
    for i in w:
        if dot(F[i],v):v=hot(F[i],v);j.append(i)
    return v,j
def reduced(a,w):
    if len(w)==11:
        if a==[6,1,2,3,4,5,0]:yield w
        return
    for i in P6:
        if a[i]==0 or a[i+1]==6:
            b=a.copy();b[i],b[i+1]=b[i+1],b[i]
            yield from reduced(b,w+[i])
def audit(A,F,u,e):
    a=hot(A[0],u)
    counts=Counter()
    for p in permutations(P6):
        b,j=offers(F,u,p)
        if len(j)==6:
            assert b==(inv(a)if e else a)
            counts[b==a]+=1
    assert turns(F,u,V[e])==a
    K=Counter()
    for w in reduced(list(P),[]):
        b,j=offers(F,u,w)
        K[len(j),b==a]+=1
    print('  owner',e,'six-hit signs',counts,'all reduced words',K)
    assert K=={(6,not e):252}
    pal=P6+P6[-2::-1]
    v,j=offers(F,u,pal)
    if e:pal+=[j[-1]]*2
    v,j=offers(F,u,pal)
    assert v==a and len(j)==len(V[e])
    assert all(offers(F,(g,0),pal)[0][0]==(g^A[0][0] if B[g][A[0][0]] else g)for g in range(256))
    changes=[g for g in range(256)if offers(F,(g,0),V[e])[0][0]!=(g^A[0][0] if B[g][A[0][0]]else g)]
    assert changes
    print('    full grade action at',len(pal),'offers',pal,'resident route mismatches',len(changes),'first',changes[0])
    return pal
def aut(F):
    h=[row(F,v)for v in F]
    return [p for p in permutations(P)if all(hit(h[i],j)==hit(h[p[i]],p[j])for i in P for j in P)]
def work(t):
    d=D[t];L,A,R,x,y,m1,m=prepare(t);X,Y=x,y
    F=A[1:]+[m];G=A[1:]+[m1]
    assert aut(F)==[tuple(P),(6,1,2,3,4,5,0)]
    assert aut(G)==[tuple(P),(0,6,2,3,4,5,1)]
    r=lambda w:reduce(mul,w)
    assert r(G[:6]+[x])==m1
    assert r([G[0],m1]+G[2:6]+[x])==inv(G[1])
    print(t,'ambiguous hot actors resolved by relative sign')
    # Observable rows. A fresh reading of the unequal twins and five internal
    # readings identifies which end continues the path.
    data=[];words={};out=[]
    for n,c in enumerate(d['cuts']):
        e=c['owner'];i=R.index(c['k'])
        assert (literal(x),literal(y))==(c['x'],c['y'])
        z=hot(A[i],y if e else x)
        if not i and e not in words:words[e]=audit(A,F,y if e else x,e)
        w=[i-1]if i else V[e]
        for j,a in enumerate(w):
            u=snapshot(F,x,y,n,j,a,c['y'])
            u.update(owner=e)
            assert not parity(u['h'],65) and parity(u['g'],65)
            data.append(u)
            out.append((e,a))
            if e:y=hot(F[a],y)
            else:x=hot(F[a],x)
        assert z==(y if e else x)
    assert (X,Y)==(x,y)
    assert len(set((a['h'],a['g'])for a in data))==len(data)==88
    for e,a in out[::-1]:
        if e:y=mul(y,F[a],True)
        else:x=mul(x,F[a],True)
    assert (X,Y)==(x,y)
    assert mul(X,mul(A[2],m,True),True)==A[0]
    low={};T={}
    for c in data:
        h,g=c['h'],c['g']
        assert low.setdefault(g&62,g)==g
        for b,e in cross(range(2),range(2)):
            a=c['actor']
            if b and a==0:a=6
            p=(h,swap(g) if b else g)
            assert p[0]!=p[1]
            key=p[::-1]if e else p
            assert T.setdefault(key,(c['owner']^e,a))==(c['owner']^e,a)
    assert len(T)==352
    print('  original checkpoints',len(d['cuts']),'work',len(data),'anonymous views',len(T),'distinct Y by interior',len(low))
    for e in (0,1):
        print('  rows',e,sorted(set(c['g'if e else'h']&63 for c in data)))
    # Both false orientations at old diagonals restored on resetting A0.
    assert sum(1 for c in d['cuts']if c['h']==c['g'])==7
    return dict(actors=list(map(literal,F)),open=[],work=data,pal=[words[0],words[1]])
if __name__=='__main__':
    save('fork.json',json.dumps({t:work(t)for t in D},separators=(',',':'))+'\n')
