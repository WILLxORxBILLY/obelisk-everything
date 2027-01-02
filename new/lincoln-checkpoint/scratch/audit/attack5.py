import itertools
exec(open('/tmp/claude-0/s/717049487620/scratchpad/audit/attack1.py').read().split("print('--- C4")[0])
# each row of the lift ties two weights (or kills them), so classes can be counted by union-find
def classes(items):
    N=len(items); par=list(range(N*N)); dead=set()
    def f(a):
        while par[a]!=a: par[a]=par[par[a]]; a=par[a]
        return a
    by={}
    for k,x in enumerate(items): by.setdefault(x.m,[]).append(k)
    ties=[]
    for i in range(N):
        for j in range(N):
            if items[i].m==items[j].m: continue
            for k in by.get(add(items[i].m,items[j].m),[]):
                a=tr(items[k].M,items[i].M@items[j].M)
                for b,o in ((tr(items[i].M,items[k].M@items[j].M),k*N+j),(tr(items[j].M,items[i].M@items[k].M),i*N+k)):
                    assert a and b
                    if a*b<0: ties.append((i*N+j,o))
                    else: dead|={i*N+j,o}
    for a,b in ties: par[f(a)]=f(b)
    kill={f(a) for a in dead}
    live=[a for a in range(N*N) if f(a) not in kill]
    pos={f(a) for a in live if B(items[a//N].m,items[a%N].m)}; silent=[a for a in live if not B(items[a//N].m,items[a%N].m)]
    sd=[a for a in silent if items[a//N].m!=items[a%N].m]
    return len(pos),len(silent),len(sd)
for n in (1,2,3):
    G=[(a,b) for a in range(2**n) for b in range(2**n) if a or b]
    print(n,'pair(s), one item per meaning: free positive weights, live silent, live silent of different meaning =',classes([Item(m,1,0,n) for m in G]))
G=[(a,b) for a in range(4) for b in range(4) if a or b]
print('2 pairs, two histories and signs mixed:',classes([Item(m,s,h,2) for m in G for s,h in ((1,0),(-1,1))]))
base=[(1,0),(0,1),(1,1),(2,0),(0,2),(2,2)]
print("2 pairs from the project's start a,b,c,d (only 6 meanings are ever reached):",classes([Item(m,1,0,2) for m in base]))
