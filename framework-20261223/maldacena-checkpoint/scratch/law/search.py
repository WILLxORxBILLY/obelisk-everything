# Laws on counts, one pair (step 81): f(number meaning u, number meaning v, number meaning u+v) says if (u,v) may be compared.
# A thing is a construction. Look for a law that (1) allows the start, (2) stops, and (3) always stops at the same things, whatever went first.
import sys,time
sys.setrecursionlimit(100000)
M=int(sys.argv[1]); T0=time.time(); LIM=float(sys.argv[2]) if len(sys.argv)>2 else 50
mean=[1,2]; size=[1,1]; idx={}; parts=[None,None]
def make(u,v):
    k=(u,v)
    if k not in idx: idx[k]=len(mean); mean.append(mean[u]^mean[v]); size.append(size[u]+size[v]); parts.append(k)
    return idx[k]
f={(1,1,0):1}; found=[]; nodes=0; big=0
class Need(Exception):
    def __init__(s,k): s.k=k
def cnt(R):
    c=[0]*4
    for i in R: c[mean[i]]+=1
    return c
def law(k):
    if k in f: return f[k]
    raise Need(k)
def acts(R):
    c=cnt(R); out=[]
    ty={}
    for m in (1,2,3):
        for n in (1,2,3):
            if m!=n and c[m] and c[n]: ty[(m,n)]=None
    for (m,n) in ty:
        und=[(u,v) for u in R if mean[u]==m for v in R if mean[v]==n and idx.get((u,v),-1) not in R]
        if und and law((c[m],c[n],c[m^n])): out+=[make(u,v) for u,v in und]
    return out
def test():
    "None: not decided within M. True: a law that always stops at one set. False: depends on the order"
    R=frozenset((0,1))
    while True:
        a=acts(R)
        if not a: break
        R=R|{a[0]}
        if len(R)>M: return None
    E=R; seen={frozenset((0,1))}; st=[frozenset((0,1))]
    while st:
        R=st.pop(); a=acts(R)
        if not a and R!=E: return False
        for z in a:
            if z not in E: return False
            Q=R|{z}
            if Q not in seen: seen.add(Q); st.append(Q)
    return E
def go():
    global nodes,big
    if time.time()-T0>LIM: raise SystemExit(f"time: {nodes} partial laws, {len(found)} found, {big} go past {M} things")
    nodes+=1
    try: r=test()
    except Need as e:
        for b in (0,1):
            f[e.k]=b; go(); del f[e.k]
        return
    if r is None: big+=1
    elif r is not False: found.append((dict(f),r)); print("LAW stops always at",len(r),"things:",{k:v for k,v in f.items()})
go(); print(f"M={M}: {nodes} partial laws, {len(found)} that always stop at one set, {big} that go past {M} things, {time.time()-T0:.1f}s")
