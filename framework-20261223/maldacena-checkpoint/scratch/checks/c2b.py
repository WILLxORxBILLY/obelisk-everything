import io,contextlib
with contextlib.redirect_stdout(io.StringIO()):
    exec(open("c2_rt.py").read())
def gen(A):
    """min over wedges of (legs cut + number of bulk tiles inside)"""
    a=tiles(A); best=[]
    for c in(0,1):
        for m in range(32):
            o=[m>>t&1 for t in range(5)]
            g=sum((4-a[t]) if o[t] else a[t] for t in range(5))+sum(1 for t in range(5) if o[t]!=c)
            best.append((g+c+sum(o),g,c,tuple(o)))
    return min(best)
from collections import Counter
k=0; eq=Counter()
for A in arcs+rnd:
    s=S(st,A,n); eq[s-gen(A)[0]]+=1
print("S(A) - min(cut+bulk):",dict(eq))
for A in arcs:
    ar,da,z=area(n,st,lg,A)
    if ar-cut(A)==-1:
        print(tiles(A),"S",S(st,A,n),"da",da,"z",z,"area",ar,"mincut",cut(A),"gen",gen(A),"greedy",greedy(A)); k+=1
        if k>3: break
# area(A)==area(A^c)?
print("area symmetric:",all(area(n,st,lg,A)[0]==area(n,st,lg,full&~A)[0] for A in arcs+rnd[:500]))
