# My check: does a branched row (D_n: row r1..r_{n-1}, extra item at r_{n-2}) or a row with the last item copied carry the three-side test? Same test as nets6.lean.
import itertools,sys
def run(n,edges):
    adj=[0]*n
    for a,b in edges: adj[a]|=1<<b; adj[b]|=1<<a
    par=lambda x:bin(x).count('1')&1
    prof=lambda u:__import__('functools').reduce(lambda p,i:p^adj[i] if u>>i&1 else p,range(n),0)
    pr={}
    B=lambda u,v:par(prof(u)&v)
    made=set(1<<i for i in range(n)); ch=True
    while ch:
        ch=False
        for u in list(made):
            for v in list(made):
                if B(u,v) and (u^v) not in made: made.add(u^v); ch=True
    M=sorted(made)
    for d in M:
        js=[j for j in M if B(d,j)]; xs=[x for x in M if not B(d,x)]
        for a,b,c in itertools.combinations(js,3):
            if B(a,b) or B(a,c) or B(b,c): continue
            x1=[x for x in xs if B(x,a) and not B(x,b) and not B(x,c)]
            x2=[x for x in xs if not B(x,a) and B(x,b) and not B(x,c)]
            x3=[x for x in xs if not B(x,a) and not B(x,b) and B(x,c)]
            for u in x1:
                for v in x2:
                    if B(u,v): continue
                    for w in x3:
                        if not B(u,w) and not B(v,w): return len(M),True
    return len(M),False
for n in range(6,10):
    row=[(i,i+1) for i in range(n-2)]
    Dn=row+[(n-3,n-1)]            # fork at the end: D_n
    cp=row+[(n-3,n-1)]            # same graph: a row of n-1 with its last item copied
    E6like=[(i,i+1) for i in range(n-2)]+[(2,n-1)] if n>=6 else None   # branch at the third item
    print(n,"D_n",run(n,Dn),"branch at 3rd",run(n,E6like)); sys.stdout.flush()
