"""Model bucket f = 8 against the direct count on real codes.
(i) for each d8 block P: classes with d4 parts 0 and the other d8 of kind E; pairs where a word has P of kind X.
(ii) for each triple of d4 blocks: classes with both d8 of kind E, d4 parts zero outside the triple; factor 2 at each.
(iii) for each ordered pair (D, D') of d4 blocks: factor 4 at D, factor 2 at D'."""
import json, itertools
from glue import glue_classes
from bucket8 import c, f4
from bucket4 import f2
from split import run
def W_full(B):
    D,w,blocks,free,u,cnt=glue_classes(B); names=[b[0] for b in blocks]; out=[]
    for k in u.tolist():
        fr=k%64; k//=64; cl=[]
        for _ in blocks: cl.append(k%4); k//=4
        cl=cl[::-1]
        d10=cl[names.index('d10')]; d8=[cl[i] for i,n in enumerate(names) if n=='d8']; d4=tuple(cl[i] for i,n in enumerate(names) if n=='d4')
        if d10<=1: out.append((d10,d8[0],d8[1],d4,fr))
    return out
def model8(W):
    tot=0
    for P,O in ((1,2),(2,1)):
        U=[g for g in W if g[3]==(0,0,0,0) and g[O]<=1]
        tot+=sum(c(g,h) for g in U for h in U if g[P]>=2 or h[P]>=2)
    E=[g for g in W if g[1]<=1 and g[2]<=1]
    for tri in itertools.combinations(range(4),3):
        U=[g for g in E if all(g[3][j]==0 for j in range(4) if j not in tri)]
        tot+=sum(c(g,h) for g in U for h in U if all(f2(g[3][j],h[3][j]) for j in tri))
    for D,D2 in itertools.permutations(range(4),2):
        U=[g for g in E if all(g[3][j]==0 for j in range(4) if j not in (D,D2))]
        tot+=sum(c(g,h) for g in U for h in U if f4(g[3][D],h[3][D]) and f2(g[3][D2],h[3][D2]))
    return tot
if __name__=='__main__':
    codes=[json.loads(l)['basis'] for l in open('fps.jsonl') if json.loads(l)['pattern']=='d4^4 d8^2 d10'][:12]
    ok=0
    for B in codes:
        t,byf,_=run(B); ok+=(model8(W_full(B))==byf.get(8,0))
    print('codes: %d; model bucket f = 8 equals the direct count: %d'%(len(codes),ok))
