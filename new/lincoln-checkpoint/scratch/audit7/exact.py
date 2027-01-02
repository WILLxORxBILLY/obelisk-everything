# lower bound of the count formula, by direct runs: for random allowed targets (each blocked triple gets one of its 5 patterns, all else free) build one journey
from flip import *; from all4 import bad
import time
def run(n,E,Y,trials,seed=3):
    f=Flip(n,E,Y); s=f.S; Y=f.Y; b=bad(n,E,Y); rest=[k for k,y in enumerate(Y) if not any(y in t for t in b)]
    miss=f.build(rest)
    if miss is not None: return 'no word for',Y[miss]
    R=random.Random(seed); good=0; mx=0
    for _ in range(trials):
        w=[]
        for t in b:                                    # start items of that part only
            K=[i for i in range(n) if s.adj[i] in t]; i=K[0]; j=next(j for j in K if s.adj[i]>>j&1); w+=R.choice([[],[i],[j],[i,j],[i,j,i]])
        st=s.start()
        for l in w: st=s.step(st,l)
        a=s.ask(st); tgt=[a[k] if k not in rest else R.randrange(2) for k in range(len(Y))]
        for k in rest:
            if a[k]!=tgt[k]:
                u=f.flipword(k,st[k])
                if u is None: break
                for l in u: st=s.step(st,l)
                w=w+u
        chk=s.start()
        for l in w: chk=s.step(chk,l)
        good+=list(s.ask(chk))==tgt; mx=max(mx,len(w))
    return 'things',len(Y),'blocked',len(b),'count',f'5^{len(b)}*2^{len(Y)-3*len(b)}','random allowed targets hit',good,'of',trials,'longest',mx
if __name__=='__main__':
    for E in ([(0,1),(2,3)],[(0,1),(1,2)],[(0,1)]): t=time.time(); print(E,run(4,E,None,40),round(time.time()-t,1),flush=True)
