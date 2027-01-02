# for each start (a,b,c) on one pair: is there a law on counts, allowing some first act, that always stops at one set?
import sys,time
sys.setrecursionlimit(10000)
class Need(Exception): pass
def run(start,M,lim):
    mean=[]; 
    for m,k in zip((1,2,3),start): mean+= [m]*k
    n0=len(mean); idx={}
    def make(u,v):
        if (u,v) not in idx: idx[(u,v)]=len(mean); mean.append(mean[u]^mean[v])
        return idx[(u,v)]
    f={}; t0=time.time(); S0=frozenset(range(n0)); found=[]; tally=[0,0]
    def acts(R):
        c=[0]*4
        for i in R: c[mean[i]]+=1
        o=[]
        for u in R:
            for v in R:
                if mean[u]!=mean[v] and idx.get((u,v),-1) not in R:
                    k=(c[mean[u]],c[mean[v]],c[mean[u]^mean[v]])
                    if k not in f: raise Need(k)
                    if f[k]: o.append(make(u,v))
        return o
    def test():
        R=S0; a=acts(R)
        if not a: return "never"
        while a:
            R=R|{a[0]}
            if len(R)>M: return None
            a=acts(R)
        E=R; seen={S0}; st=[S0]
        while st:
            R=st.pop(); a=acts(R)
            if not a and R!=E: return False
            for z in a:
                if z not in E: return False
                if R|{z} not in seen: seen.add(R|{z}); st.append(R|{z})
        return E
    def go():
        if found or time.time()-t0>lim: return
        try: r=test()
        except Need as e:
            for b in (1,0): f[e.args[0]]=b; go()
            f.pop(e.args[0],None); return
        if isinstance(r,frozenset): found.append((dict(f),len(r)))
        elif r is None: tally[0]+=1
        else: tally[1]+=1
    go(); return found,tally,time.time()-t0
T=time.time()
for tot in range(2,8):
    for a in range(0,tot+1):
        for b in range(a,tot-a+1):
            c=tot-a-b
            if c<b or b==0: continue
            if time.time()-T>100: sys.exit()
            fnd,tl,dt=run((a,b,c),tot+4,8)
            print((a,b,c),"STOPS at one set of",fnd[0][1],"allowed counts:",[k for k,v in fnd[0][0].items() if v] if fnd else "") if fnd else print((a,b,c),"none up to",tot+4,"things" if dt<8 else "things (time ran out)")
            sys.stdout.flush()
