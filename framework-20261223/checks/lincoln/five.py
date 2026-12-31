# the five-thing world of `someone_is_not_enough`, and all worlds of n things, by brute force: one table G that prefers no maker, both sides, others make (also a thing with itself). Who notices what is made?
import itertools,sys
def worlds(n):
    P=[(a,b) for a in range(n) for b in range(a,n)]
    # both ways is not asked, but start 0,1 is: D00=D11=0, D01=D10=1
    cells=[(a,b) for a in range(n) for b in range(n)]
    free=[c for c in cells if c not in ((0,0),(1,1),(0,1),(1,0))]
    return free
def check(D,n):
    R=range(n); out=[]
    for t in itertools.product((0,1),repeat=3):
        G=((t[0],t[1]),(t[1],t[2])); mk={}
        for u in R:
            for v in R:
                if D[u][v]:
                    cs=[c for c in R if all(D[c][w]==G[D[u][w]][D[v][w]] and D[w][c]==G[D[w][u]][D[w][v]] for w in R)]
                    if not cs: break
                    mk[u,v]=cs
            else: continue
            break
        else: out.append((G,mk))
    return out
def like(D,a,b,R): return all(D[a][k]==D[b][k] and D[k][a]==D[k][b] for k in R)
def own(mk,u,v):
    X=[u,v]
    for a in X:
        for b in X:
            for c in mk.get((a,b),()):
                if c not in X: X.append(c)
    return X
def judge(D,n,G,mk):
    R=range(n); see=lambda c,w:D[c][w] or D[w][c]; tell=lambda c,w,u:D[c][w]!=D[u][w] or D[w][c]!=D[w][u]
    def ok(kind):
        for (u,v),cs in mk.items():
            W=own(mk,u,v) if kind[0] else list(R)
            if not any(any(see(c,w) for w in W if not (like(D,w,c,R) if kind[1]=='like' else w==c if kind[1]=='same' else False)) and any(tell(c,w,u) for w in W) and any(tell(c,w,v) for w in W) for c in cs): return False
        return True
    return ok
import random
tot={}
for n in (3,4,5):
    free=worlds(n); cnt={}
    sym=[(a,b) for a,b in free if a<=b]
    for bits in itertools.product((0,1),repeat=len(sym)):       # both ways taken here, to keep the run small
        D=[[0]*n for _ in range(n)]; D[0][1]=D[1][0]=1
        for (a,b),x in zip(sym,bits): D[a][b]=D[b][a]=x
        if not any(D[z][z] for z in range(n)): continue
        for G,mk in check(D,n):
            ok=judge(D,n,G,mk)
            for name,k in (('anyone, anywhere',(0,'')),('not itself, anywhere',(0,'same')),('not like it, anywhere',(0,'like')),('anyone, in the makers\' world',(1,'')),('not itself, in the makers\' world',(1,'same')),('not like it, in the makers\' world',(1,'like'))):
                if ok(k): cnt.setdefault(name,[]).append((G,D))
    print(n,'things, something other to itself:',{k:(len(v),sorted({''.join(map(str,(g[0][0],g[0][1],g[1][1]))) for g,_ in v})) for k,v in cnt.items()})
    if n==5 and 'not like it, anywhere' in cnt: print(cnt['not like it, anywhere'][0])
    if n==5 and 'not like it, in the makers\' world' in cnt: print(cnt['not like it, in the makers\' world'][0])
