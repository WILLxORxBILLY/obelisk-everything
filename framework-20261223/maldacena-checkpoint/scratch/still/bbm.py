# the billiard ball rule on 2x2 blocks (Margolus): one ball crosses to the far corner; two on a diagonal go to the other diagonal; else nothing. Are there bodies at rest?
import itertools
def beat(S,o):
    N=set(); B={}
    for x,y in S: B.setdefault(((x-o)//2,(y-o)//2),[]).append((x,y))
    for (a,b),v in B.items():
        c=[(2*a+o+i,2*b+o+j) for i in (0,1) for j in (0,1)]; opp=lambda p:(2*(2*a+o)+1-p[0],2*(2*b+o)+1-p[1])
        if len(v)==1: N.add(opp(v[0]))
        elif len(v)==2 and opp(v[0])==v[1]: N|=set(c)-set(v)
        else: N|=set(v)
    return N
for n in range(1,5):
    res=[]
    for c in itertools.combinations([(i,j) for i in range(4) for j in range(4)],n):
        if min(x for x,_ in c)>1 or min(y for _,y in c)>1: continue
        s=set(c); t=0
        while True:
            s=beat(s,0); s=beat(s,1); t+=2
            if s==set(c): res.append((t,c)); break
            if max(abs(x) for x,_ in s)>14 or t>60: break
    print(n,"balls: come back",len(res),"times;",sorted(res)[:2])
