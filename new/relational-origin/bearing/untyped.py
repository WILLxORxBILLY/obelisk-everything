"""Discard even the actor/working split at EACH step. No absolute signs."""
from anonymous import *
K=3
OPEN=[1,4,2,3]
PATH=[[2,1,0,5,4,3],V[1]]
@lru_cache(None)
def view(F):return canon(F)
def offer(F,a,b,T):
    key,R,m=view(tuple(F));J={(r.index(a),r.index(b))for r in R}
    return len(J)==1 and T.setdefault(key,next(iter(J)))==next(iter(J))
def root(t,k):
    L,A,R,x,y,*_=prepare(t)
    return L,rot(A,k),rot(R,k),x,y
def openings(t,k,depth):
    L,A,R,x,y=root(t,k)
    e=x[0]^reduce(xor,(L[i][0]for i in prepare(t)[2][:3]))
    def rec(m,w):
        for i in range(1,7):
            if m[0]==A[i][0]^e:yield m,w,i
        if len(w)+1>=depth:return
        for i in range(1,7):
            if dot(A[i],m):yield from rec(hot(A[i],m),w+[i])
    return list(rec(hot(x,A[0]),[]))
def eligible(t,k,m):
    # Ignore all launch conflicts for the lower bound. Enforce work only.
    L,A,R,x,y=root(t,k);F=A[1:]+[m]
    T={};groups=[]
    for c in D[t]['cuts']:
        i=R.index(c['k']);e=c['owner'];v=y if e else x;u=hot(A[i],v)
        if i:
            if not offer(F+[x,y],i-1,e+7,T):return 'direct'
        else:
            def rec(z,n,mask,U):
                if (mask^63).bit_count()>n:return
                if not n:
                    if z==u:yield U
                    return
                for j in P6:
                    if not dot(F[j],z):continue
                    Q=U.copy()
                    if offer(F+([x,z]if e else[z,y]),j,7+e,Q):
                        yield from rec(hot(F[j],z),n-1,mask^1<<j,Q)
            groups.append(list(rec(v,len(PATH[e]),0,{})))
        if e:y=u
        else:x=u
    def conflict(U,T):return any(z in T and T[z]!=a for z,a in U.items())
    groups=sorted(([g for g in G if not conflict(g,T)] for G in groups),key=len)
    if not groups[0]:return 'blocked step'
    def assign(i,T):
        return i==len(groups) or any(assign(i+1,{**T,**g})for g in groups[i]if not conflict(g,T))
    return 'pass' if assign(0,T) else 'global conflict'
def lower(t):
    possible=[]
    for k in (0,2,3,6):
        M={}
        for m,w,i in openings(t,k,4):M.setdefault(m,(w,i))
        z=[(i,w,eligible(t,k,m))for m,(w,i)in M.items()]
        print(t,'omit',k,'launch <=4, signed marker tests',z)
        for m,w,i in openings(t,k,4):
            if not any(v=='pass' and w0==M[m][0]for _,w0,v in z):continue
            T={};L,A,R,x,y=root(t,k);G=A[1:]+[A[0],x,y]
            for a in [7]+[u-1 for u in w]:
                if not offer(G,a,6,T):break
                G[6]=hot(G[a],G[6])
            else:possible.append((k,w))
    assert possible==[(6,[6,5])]
def clash():
    table=[]
    for t in D:
        _,A,_,x,y=root(t,6)
        G=A[1:]+[hot(x,A[0]),x,y]
        key,R,_=canon(G)
        table.append((key,{(r.index(5),r.index(6))for r in R}))
    assert table[0][0]==table[1][0] and table[0][1].isdisjoint(table[1][1])
    print('after first hit the only short survivors collide',table)
def path(t,T,codes):
    L,A,R,x,y=root(t,K);X,Y=x,y;F=A[1:]+[A[0]]
    states=[];op=[];trace=[];dep=Counter();bare_conflicts=0
    def record(a,b,n,j):
        nonlocal x,y,bare_conflicts
        G=F+[x,y];assert offer(G,a,b,T)
        key,r,m=view(tuple(G));dep[m]+=1
        h=[row(G,q) for q in G]
        if len({(u.index(a),u.index(b))for u in bare(h,key[0])})>1:bare_conflicts+=1
        f=snapshot(F,x,y,n,j,a,D[t]['cuts'][n]['y'] if n>=0 else literal(y),'work'if n>=0 else'open')
        f.update(owner=b-7,actors=list(map(literal,F)),gram=h,dep=m,scalar=int(key[1]),code=codes.setdefault(key,len(codes)),src=a,dst=b)
        (states if n>=0 else op).append(f)
        trace.append((a,b));u=hot(G[a],G[b])
        if b==6:F[b]=u
        elif b==7:x=u
        else:y=u
    record(7,6,-1,0)
    for j,a in enumerate(OPEN):record(a-1,6,-1,j+1)
    M=F[6];assert M[0]^F[3][0]==X[0]^reduce(xor,(L[i][0]for i in prepare(t)[2][:3]))
    for n,c in enumerate(D[t]['cuts']):
        e=c['owner'];i=R.index(c['k']);u=hot(A[i],y if e else x)
        for j,a in enumerate([i-1]if i else PATH[e]):
            assert not parity(row(F,x),72)and parity(row(F,y),72)
            record(a,7+e,n,j)
        assert u==(y if e else x)
    assert len(states)==88 and (x,y)==(X,Y)
    if K==3:assert len({tuple(s['gram'])for s in states})==78
    assert len({s['code']for s in states})==88
    all9=F+[x,y]
    for a,b in reversed(trace):all9[b]=mul(all9[b],all9[a],True)
    assert all9==A[1:]+[A[0],X,Y]
    print(t,len(trace),'transitions, signed return and inverse, arities',sorted(dep.items()),'internal bare conflicts',bare_conflicts)
    return dict(open=op,work=states,actors=list(map(literal,F)))
if __name__=='__main__':
    for t in D:lower(t)
    clash()
    # Separate three-hit controllers, never united into one table.
    K=6;OPEN=[6,5]
    for t in D:path(t,{},{})
    K=3;OPEN=[1,4,2,3]
    T={};codes={}
    out={t:path(t,T,codes)for t in D}
    print('untyped signed decision classes',len(T))
    assert len(T)==98
    save('untyped.json',json.dumps(out,separators=(',',':'))+'\n')
