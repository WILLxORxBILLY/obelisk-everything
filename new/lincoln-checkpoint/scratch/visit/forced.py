# the law of decisions 1 to 4 (every positive pair present performs, results kept), from ANY start on one and two pairs: what does "more than half" answer in the long run?
import random
exec(open('/tmp/claude-0/s/717049487620/scratchpad/visit/visit.py').read().split("for r in (1,2,3):")[0])
def every(w,B):
    n=len(w); o=list(w)
    for u in range(n):
        if w[u]:
            for v in range(n):
                if w[v] and B[u][v]: o[u^v]+=w[u]*w[v]
    return o
rnd=random.Random(8)
for r in (1,2):
    N,B=form(r); fin={}; same=0; T=150
    for _ in range(T):
        w=[rnd.choice((0,0,1,1,2,3)) for _ in range(N)]; first=yes(w,B); seq=[first]
        for k in range(7): 
            w=every(w,B); m=max(w); w=[int(x) for x in w]; seq.append(yes(w,B))
            if m.bit_length()>4000: break
        fam=len(seq[-1]); fin[fam]=fin.get(fam,0)+1; same+=seq[-1]==first and 0<len(first)<N-1
    print(f'{r} pair(s): {T} random starts; number of yes-answers after 7 rounds -> how many starts: {dict(sorted(fin.items()))}; starts whose own (mixed) answers survived: {same}')
