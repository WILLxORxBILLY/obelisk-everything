"""Least worst-case read cost for exact quiescent decisions, safe during drift."""
from orbit import *
def swap(h):return h^65 if parity(h,65) else h
def game(mode,tables,openings=True):
    # a node records the local row and current remote row in a chosen numbering.
    # Symmetric views are tested explicitly. Passing outputs are physical actors.
    nxt={};obs={};required={}
    for d in tables.values():
        L=(d['open'] if openings else [])+d['work']
        for u,v in zip(L,L[1:]+d['work'][:1]):
            for e in range(2):
                for i in (P if mode=='ring' else range(2)):
                    def flip(h):return roll(h,i)if mode=='ring'else swap(h)if i else h
                    def state(a):
                        h,g=flip(a['h']),flip(a['g'])
                        return (g,h)if e else(h,g)
                    K=state(u)
                    a=u['actor']
                    if a!=7:a=(a+i)%7 if mode=='ring'else 6-a if i and a in(0,6)else a
                    w=a if e==u['owner']else -1
                    assert required.setdefault(K,w)==w
                    Z=state(v)if w<0 else K
                    assert nxt.setdefault(K,Z)==Z
                    assert obs.setdefault(K,K[1])==K[1]
    return required,nxt
def optimize(mode,req,nxt,h,drift=True,limit=7):
    G=sorted(x for x in req if x[0]==h)
    def reach(x):
        d={x}
        while drift and nxt[x]not in d:
            x=nxt[x];d.add(x)
        return sum(1<<G.index(y)for y in d)
    forward=list(map(reach,G))
    yes=sum(1<<j for j,x in enumerate(G)if req[x]>=0)
    ones=[sum(1<<j for j,x in enumerate(G)if hit(x[1],i))for i in P]
    @lru_cache(None)
    def tree(a,b,n):
        if not a:return -1
        W={req[G[j]]for j in bits(b)}
        if len(W)==1:return W.pop()
        if n==0:return None
        if mode=='fork'and W=={0,6}and n>=2:
            w={hit(G[j][1],req[G[j]])for j in bits(b)}
            if len(w)==1:return ['match',w.pop()]
        for i in P:
            if mode=='fork'and not parity(h,65) and i in (0,6):continue
            U=[]
            for k in (~ones[i],ones[i]):
                c=reduce(int.__or__,(forward[j]for j in bits(b&k)),0)
                if (a&k,c)==(a,b):break
                u=tree(a&k,c,n-1)
                if u is None:break
                U.append(u)
            if len(U)==2:return [i,*U]
    for n in range(limit+1):
        a=tree(yes,(1<<len(G))-1,n)
        if a is not None:return n,a
    return limit+1,None
def check(req,nxt,h,T):
    for x in req:
        if x[0]!=h:continue
        todo=[(x,T,True)]
        for z,t,f in todo:
            if isinstance(t,int):
                assert (t==-1 and not f)or t==req[z]
            elif t[0]=='match':
                assert [i for i in (0,6)if hit(z[1],i)==t[1]]==[req[z]]
            else:
                branch=t[1+hit(z[1],t[0])]
                seen=set()
                while z not in seen:
                    seen.add(z);todo.append((z,branch,f and z==x));z=nxt[z]
def run(mode,tables,openings):
    req,nxt=game(mode,tables,openings)
    T={h:[optimize(mode,req,nxt,h,d)for d in (False,True)]for h in sorted({x[0]for x in req})}
    print(mode,openings,len(req),sorted(Counter((a[0],b[0])for a,b in T.values()).items()))
    def transport(t,p):
        if type(t)==int:return p[t] if 0<=t<7 else t
        if t[0]=='match':return t
        return [p[t[0]],*(transport(v,p) for v in t[1:])]
    for h in T:
        if mode=='ring':
            b=next(i for i in P if roll(cls(h),i)==h)
            j=cls(h);p=[(i+b)%7 for i in P]
        else:
            j=min(h,swap(h));p=[6,1,2,3,4,5,0] if j<h else list(P)
        for pos,(a,b) in enumerate(zip(T[h],T[j])):
            assert a[0]==b[0]
            a0=a[0]
            a1=transport(b[1],p)
            T[h][pos]=(a0,a1)
    for h,(a,b) in T.items():
        assert b[1]is not None
        check(req,nxt,h,b[1])
    return T
if __name__=='__main__':
    out={}
    for mode,file in [('ring','orbit'),('fork','fork')]:
        out[mode]=run(mode,json.load(open(file+'.json')),mode=='ring')
    save('polling.json',json.dumps(out,separators=(',',':'))+'\n')
