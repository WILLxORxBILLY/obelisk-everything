# F22's note in its own words: "every query of F4/F9 (probes = items of U)". Every item of U may be recorded and used in the query; every item of U is asked about.
# Complete search over all records (state = what the copy of each item of U has become, as a row of readings).
import itertools, numpy as np, sys, time, collections
def rank(rows):
    b=[]
    for v in rows:
        for x in b: v=min(v,v^x)
        if v: b.append(v)
    return len(b)
def comps(n,row):
    c=list(range(n))
    for _ in range(n):
        for i in range(n):
            for j in range(n):
                if row[i]>>j&1: c[i]=c[j]=min(c[i],c[j])
    return [[i for i in range(n) if c[i]==k] for k in sorted(set(c))]
def run(n,E):
    row=[0]*n
    for i,j in E: row[i]|=1<<j; row[j]|=1<<i
    cls=sorted({r for r in row if r}); m=len(cls)          # things with different, non-empty readings
    if not m: return None
    span={0}
    for r in row: span|={x^r for x in span}
    prof=sorted(span); ix={p:i for i,p in enumerate(prof)}; P=len(prof)
    # a thing with profile p reads item j as bit j of p ; turn by an item a : p -> p ^ row[a] if bit a of p
    T=np.array([[ix[p^(row[a] if p>>a&1 else 0)] for p in prof] for a in range(n)])
    rep=[row.index(r) for r in cls]                          # one item per class
    base=np.array([P**k for k in range(m)],dtype=np.int64)
    s=sum(ix[r]*P**k for k,r in enumerate(cls)); seen=np.zeros(P**m,bool); seen[s]=True; fr=np.array([s],dtype=np.int64)
    step=[[T[rep[k]][T[c]] for k in range(m)] for c in range(n)]  # c turns the copy, then the item asked about turns it
    readself=[np.array([p>>rep[k]&1 for p in prof]) for k in range(m)]
    while len(fr):
        out=[]
        dig=[(fr//base[k])%P for k in range(m)]
        for c in range(n):
            v=np.zeros(len(fr),dtype=np.int64)
            for k in range(m): v+=step[c][k][dig[k]]*base[k]
            v=np.unique(v); v=v[~seen[v]]; seen[v]=True; out.append(v)
        fr=np.concatenate(out) if out else np.array([],dtype=np.int64)
    al=np.flatnonzero(seen); q=np.zeros(len(al),dtype=np.int64)
    for k in range(m): q|=readself[k][(al//base[k])%P]<<k
    got=len(np.unique(q))
    t=sum(1 for c in comps(n,row) if rank([row[i] for i in c])==2 and len({row[i] for i in c})==3)
    return got,2**m,5**t*2**(m-3*t),t,len(al)
if __name__=='__main__':
    for n in (2,3,4,5):
        prs=list(itertools.combinations(range(n),2)); tot=full=bad=0; ex=[]; t0=time.time()
        for k in range(1,len(prs)+1):
            for E in itertools.combinations(prs,k):
                if n==5 and any(sum((i in e) for e in E)<sum((i+1 in e) for e in E) for i in range(4)): continue   # one labelling with falling degrees at least
                r=run(n,E); tot+=1; got,want,rule,t,_=r; full+=got==want; bad+=got!=rule
                if got!=want: ex.append((E,got,want))
        print(f'{n} items: tables tried {tot}; every query has a record in {full}; fails in {tot-full}; disagree with the rule {bad}; {time.time()-t0:.0f}s; failures e.g.',ex[:3])
