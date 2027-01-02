# Start-only traces on every table with up to 4 start things: is the span exactly readings + products joined by a chain of otherness? Independent readings only.
# And what happens for the FIRST thing that breaks the limit: y itself acting, once.
import itertools
exec(open('/tmp/claude-0/s/717049487620/scratchpad/audit6/copy/made.py').read().split('for n in (2,3,4)')[0])
n=4; prs=list(itertools.combinations(range(4),2)); out={}
for k in range(7):
    for E in itertools.combinations(prs,k):
        B=frame(4,E)
        if rnk([sum(B[1<<i][1<<j]<<j for j in range(4)) for i in range(4)])<4: continue
        q=lambda u:sum(B[y][u[y]]<<y for y in range(16)); me=tuple(range(16)); T=lambda u,v:tuple(b^(a if B[a][b] else 0) for a,b in zip(u,v)); st=[(1<<i,)*16 for i in range(4)]
        lin=[me]; seen={me}
        for u in lin:
            for s in st:
                w=T(s,u)
                if w not in seen and len(lin)<3000: seen.add(w); lin.append(w)
        b={}; 
        for u in lin: add(b,q(u))
        base=len(b); c=dict(b)
        for s in st: add(c,q(T(me,s)))
        for s in st:
            for t in st: add(c,q(T(T(me,s),t)))
        out[base,len(c)]=out.get((base,len(c)),0)+1
print('four independent start things (28 tables). (only start acts, plus "y turns one start thing, result turns another") -> tables:',out,'| everything = 15')
