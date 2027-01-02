"""Model against real codes: from each code's glue classes, W (d10, d8, d8 of kind E0/E1); model buckets f = 1 and f = 2
against the direct counts of split.py."""
import json, numpy as np
from glue import glue_classes
from bucket2 import c, bucket2
from split import run
def W_of(B):
    D,w,blocks,free,u,cnt=glue_classes(B)
    names=[b[0] for b in blocks]; out=[]
    for k in u.tolist():
        fr=k%64; k//=64; cl=[]
        for _ in blocks: cl.append(k%4); k//=4
        cl=cl[::-1]; dd=dict()
        d10=cl[names.index('d10')]; d8=[cl[i] for i,n in enumerate(names) if n=='d8']; d4=tuple(cl[i] for i,n in enumerate(names) if n=='d4')
        if d10<=1 and d8[0]<=1 and d8[1]<=1: out.append((d10,d8[0],d8[1],d4,fr))
    return out
if __name__=='__main__':
    codes=[json.loads(l)['basis'] for l in open('fps.jsonl') if json.loads(l)['pattern']=='d4^4 d8^2 d10'][:20]
    ok1=ok2=0
    for B in codes:
        W=W_of(B); F=[g for g in W if g[3]==(0,0,0,0)]
        m1=sum(c(g,h) for g in F for h in F); m2=bucket2(W)
        t,byf,_=run(B); ok1+=(m1==byf.get(1,0)); ok2+=(m2==byf.get(2,0))
    print('codes: %d; model bucket f = 1 equals the direct count: %d; model bucket f = 2 equals the direct count: %d'%(len(codes),ok1,ok2))
