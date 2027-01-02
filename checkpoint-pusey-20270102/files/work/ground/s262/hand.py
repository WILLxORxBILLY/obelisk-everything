import itertools, collections, numpy as np, time
from multiprocessing import Pool
src=open('/home/user/obelisk-everything/framework-20261223/checks/StillScan.py',encoding='utf8').read(); exec(src[src.index("W=[(1,0)"):src.index("def groups")])
ORD=list(itertools.permutations((0,1,2)))
def every(s,far=5,most=400):
    """does s stay together whatever order the rows take at each beat? all states it can come to, up to a move by an even number of places"""
    def key(s): a=min(s); x,y=a[0]-a[0]%2,a[1]-a[1]%2; return frozenset((p-x,q-y,i) for p,q,i in s)
    seen={key(s)}; todo=[key(s)]
    while todo:
        z=set(todo.pop())
        for o in ORD:
            t=go(links(z,o))
            if width(t)>far: return None
            k=key(t)
            if k not in seen:
                seen.add(k); todo.append(k)
                if len(seen)>most: return None
    return len(seen)
cells=[(x,y,i) for x,y in [(0,0)]+W for i in range(6)]
def apart(s,N=12):      # does it fall into two groups that never touch, in the one order?
    L=sorted(s); full=[set(s)]
    for n in range(N): full.append(go(links(full[-1])))
    for m in range(1,1<<(len(L)-1)):
        A={L[i] for i in range(len(L)) if m>>i&1}; B=set(s)-A; ok=True
        for n in range(N):
            A=go(links(A)); B=go(links(B))
            if A|B!=full[n+1]: ok=False; break
        if ok: return True
    return False
def look(a):
    n,i=a; c=collections.Counter()
    for q in itertools.combinations(cells[i+1:],n-1):
        s=set((cells[i],)+q)
        if len({z[2] for z in s})==1: continue
        k=every(s)
        if k is not None: c['pairs or things side by side' if n>2 and apart(s) else 'one body']+=1
    return c
if __name__=='__main__':
    s0={(0,0,0),(0,0,1),(0,-1,5),(-1,-1,3),(-1,-1,4),(-1,0,2)}
    rot=lambda s:{(x-y,x,(i+1)%6) for x,y,i in s}; mir=lambda s:{(y,x,(2-i)%6) for x,y,i in s}
    for o in ORD:
        z=s0; a=b=0
        for r in range(6): a+=go(links(z,o))==z; b+=go(links(mir(z),o))==mir(z); z=rot(z)
        print(o,'forms that stand, as it is and turned:',a,' mirrored:',b)
    t0=time.time()
    with Pool() as pool:
        for n in (2,3,4,5): print(n,'things, all starts on 7 places: hold whatever the order at each beat:',dict(sum(pool.map(look,[(n,i) for i in range(42)],1),collections.Counter())),'%.0fs'%(time.time()-t0),flush=True)
