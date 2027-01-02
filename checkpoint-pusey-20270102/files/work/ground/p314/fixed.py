import sys, random; sys.dont_write_bytecode=True
import LineScan as Q
def G(n): return 1+n*(n+1)//2
def run(J,st,limit,seed):
    """the rule by shape, free choice inside a level. Each thing carries its level, got from its makers alone"""
    B=Q.frame(J,st)[0]; rnd=random.Random(seed); th=[(x,0,None) for x in st]; lev={}; done=set(); todo={}      # todo: level -> acts that could be done
    def add(k):
        m,i,_=th[k]
        for q in range(k):
            if B[m][th[q][0]]:
                a,b=max(i,th[q][1]),min(i,th[q][1]); L=G(a)+b
                for act in ((k,q),(q,k)): todo.setdefault(L,[]).append(act)
                assert L>front[0], 'a new act came in front of what is being done'
    front=[0]
    for k in range(len(st)): add(k)
    while len(th)<limit:
        L=min(l for l in todo if todo[l]); front[0]=L; acts=todo[L]
        while acts and len(th)<limit:
            u,v=acts.pop(rnd.randrange(len(acts))); th.append((int(th[u][0]^th[v][0]),L,(u,v))); add(len(th)-1)
        todo.pop(L) if not acts else None
    c={}
    for x in th: c[x[1]]=c.get(x[1],0)+1
    return c
for nm,J,st,_ in Q.STARTS[1:4]:
    r=[run(J,st,3000,s) for s in range(4)]; last=max(r[0]); print(nm,': full levels have the same size in 4 runs with random choices:',all({k:v for k,v in x.items() if k<last}=={k:v for k,v in r[0].items() if k<last} for x in r),'; sizes',sorted(r[0].items())[:9])
