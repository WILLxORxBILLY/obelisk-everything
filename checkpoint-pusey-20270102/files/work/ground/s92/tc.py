# Things from start items, made alike only when they must be: (1) lasts: alike makers give alike results; (2) the turn by c carries firing to firing: T_c[u,v] = [T_c u, T_c v]; (3, optional) nothing lost: [u,v]=[u',v] gives u=u', and the same on the other side.
import sys,itertools
def run(start,B,cancel,limit,three=True):
    P=[];M=[];mul={}
    def new(m): P.append(len(P)); M.append(m); return len(P)-1
    def find(a):
        while P[a]!=a: P[a]=P[P[a]]; a=P[a]
        return a
    todo=[]
    def union(a,b):
        a,b=find(a),find(b)
        if a==b: return False
        assert M[a]==M[b],'meanings differ'
        if a>b: a,b=b,a
        P[b]=a; return True
    for m in start: new(m)
    def norm():
        ch=True
        while ch:
            ch=False; t={}
            for (u,v),w in mul.items():
                k=(find(u),find(v)); w=find(w)
                if k in t: ch|=union(t[k],w)
                else: t[k]=w
            mul.clear(); mul.update({k:find(w) for k,w in t.items()})
            if cancel:
                L={};R={}
                for (u,v),w in mul.items():
                    w=find(w)
                    if (u,w) in L: ch|=union(L[(u,w)],v)
                    else: L[(u,w)]=v
                    if (v,w) in R: ch|=union(R[(v,w)],u)
                    else: R[(v,w)]=u
    g=lambda u,v: mul.get((find(u),find(v)))
    def turn(c,u):
        if not B(M[u],M[c]): return u
        w=g(u,c); return None if w is None else find(w)
    while True:
        S=[a for a in range(len(P)) if find(a)==a]
        # relations until nothing changes
        ch=True
        while ch:
            ch=False; S=[a for a in range(len(P)) if find(a)==a]
            for c in S:
                for (u,v),w in list(mul.items()):
                    a,b,d=turn(c,find(u)),turn(c,find(v)),turn(c,find(w))
                    if None in(a,b): continue
                    e=g(a,b)
                    if e is None and d is not None: mul[(find(a),find(b))]=d; ch=True
                    elif e is not None and d is None: mul[(find(w),find(c))]=e; ch=True
                    elif e is not None and find(e)!=find(d): ch|=union(e,d)
            norm()
        S=[a for a in range(len(P)) if find(a)==a]; miss=[(u,v) for u in S for v in S if B(M[u],M[v]) and (u,v) not in mul]
        if not miss: return S,M,mul,find
        if len(S)>limit: return None,len(S),len(P),None
        # define the shortest missing ones
        for u,v in miss[:max(1,len(miss)//6)]:
            if (u,v) not in mul: mul[(u,v)]=new(M[u]^M[v])
def B2(k): return lambda a,b: sum((a>>2*i&1)&(b>>2*i+1&1)^(a>>2*i+1&1)&(b>>2*i&1) for i in range(k))%2
def Bn(E,n):
    row=[0]*n
    for i,j in E: row[i]|=1<<j; row[j]|=1<<i
    def B(a,b):
        s=0
        for i in range(n):
            if a>>i&1: s^=bin(row[i]&b).count('1')&1
        return s
    return B
if __name__=='__main__':
    from collections import Counter
    for name,E,n in [('one pair',[(0,1)],2),('three in a row',[(0,1),(1,2)],3),('three, each other to the other two',[(0,1),(1,2),(0,2)],3)]:
        for cancel in (False,True):
            r=run([1<<i for i in range(n)],Bn(E,n),cancel,60)
            if r[0] is None: print(name,'| nothing lost asked:',cancel,'| not closed; classes so far',r[1],flush=True)
            else:
                S,M,mul,f=r; print(name,'| nothing lost asked:',cancel,'| closed:',len(S),'things; for each meaning:',dict(Counter(M[a] for a in S)),flush=True)
