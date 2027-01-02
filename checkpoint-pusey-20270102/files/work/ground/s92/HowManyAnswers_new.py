"""Steps 110 and 112. Python standard library only. Agent-written, Dec 28, 2026.
How many different things are left when two things are taken as one only if they must be? They must be when
(1) alike makers give alike results, (2) the turn by c carries firing to firing: T_c[u, v] = [T_c u, T_c v], and (3), if asked, nothing is lost: [u, v] = [u, v'] gives
v = v', and [u, v] = [u', v] gives u = u'. Things are made one after the other until nothing new comes. Every reading that meets the demands says at most this much.
The turn by c can have c on the second side, [s, c], or on the first, [c, s]; `sides` says which of the two must carry firing (step 112).
`only_both` asks it only when c is other to both makers (step 124)."""
from collections import Counter
def run(start,B,cancel,limit,sides=(0,),only_both=False):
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
    def turn(c,u,k):
        if not B(M[u],M[c]): return u
        w=g(c,u) if k else g(u,c); return None if w is None else find(w)
    while True:
        S=[a for a in range(len(P)) if find(a)==a]
        # relations until nothing changes
        ch=True
        while ch:
            ch=False; S=[a for a in range(len(P)) if find(a)==a]
            for c,k in [(c,k) for c in S for k in sides]:
                for (u,v),w in list(mul.items()):
                    if only_both and not (B(M[u],M[c]) and B(M[v],M[c])): continue
                    a,b,d=turn(c,find(u),k),turn(c,find(v),k),turn(c,find(w),k)
                    if None in(a,b): continue
                    e=g(a,b)
                    if e is None and d is not None: mul[(find(a),find(b))]=d; ch=True
                    elif e is not None and d is None: mul[(find(c),find(w)) if k else (find(w),find(c))]=e; ch=True
                    elif e is not None and find(e)!=find(d): ch|=union(e,d)
            norm()
        S=[a for a in range(len(P)) if find(a)==a]; miss=[(u,v) for u in S for v in S if B(M[u],M[v]) and (u,v) not in mul]
        if not miss: return S,M,mul,find
        if len(S)>limit: return None,len(S),len(P),None
        # define the shortest missing ones
        for u,v in miss[:max(1,len(miss)//6)]:
            if (u,v) not in mul: mul[(u,v)]=new(M[u]^M[v])
def Bn(E,n):
    row=[0]*n
    for i,j in E: row[i]|=1<<j; row[j]|=1<<i
    def B(a,b):
        s=0
        for i in range(n):
            if a>>i&1: s^=bin(row[i]&b).count('1')&1
        return s
    return B
FRAMES=[('one pair',[(0,1)],2),('three in a row',[(0,1),(1,2)],3),('three, each other to the rest',[(0,1),(1,2),(0,2)],3),('two pairs that do not meet',[(0,1),(2,3)],4),
    ('four in a row',[(0,1),(1,2),(2,3)],4),('a star of four',[(0,1),(0,2),(0,3)],4),('a ring of four',[(0,1),(1,2),(2,3),(3,0)],4),('four, each other to the rest',[(i,j) for i in range(4) for j in range(i)],4),
    ('five in a row',[(0,1),(1,2),(2,3),(3,4)],5),('six in a row',[(i,i+1) for i in range(5)],6)]
if __name__=='__main__':
    for name,E,n in FRAMES:
        S,M,_,_=run([1<<i for i in range(n)],Bn(E,n),True,400); c=Counter(M[a] for a in S); assert set(c.values())=={2}
        print(f'{name}: {len(c)} meanings are made, {len(S)} things, two for each meaning',flush=True)
    S,M,_,_=run([1,2],Bn([(0,1)],2),False,400); print('one pair, when something may be lost:',len(S),'things, by meaning',sorted(Counter(M[a] for a in S).values()))
    for name,E,n in [F for F in FRAMES[:9] if F[0]!='two pairs that do not meet']:   # linked starts
        one=run([1<<i for i in range(n)],Bn(E,n),False,4000) if n<5 else None; S,M,_,_=run([1<<i for i in range(n)],Bn(E,n),False,4000,(0,1)); P=len({M[a] for a in S}); assert len(S)==2*P+n
        if one: assert len(one[0])==2*P*n+n
        print(f'{name}, something may be lost: {len(S)} things if both sides carry = 2 x {P} made meanings + {n} start items'+(f'; {len(one[0])} if one side does = 2 x {P} x {n} + {n}' if one else ''),flush=True)
