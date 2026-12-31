# Two answers, one table G for both sides, what others make is there, also of a thing with itself. Can a thing z be other to itself (D z z = 1), if what is made has to be new only to SOMEONE who is there (round 35), not to its own makers (step 196)?
# A thing is known by its answers to and from the start items. A world is kept if left and right agree everywhere. Newness is asked in the world of the makers alone.
import itertools
def world(st,D0,G):
    n=len(st); key=lambda r,c:(r,c); reps={}; L=[]
    def add(r,c,mk):
        k=(r,c)
        if k not in reps: reps[k]=len(L); L.append((r,c,mk))
        return reps[k]
    for i in range(n): add(tuple(D0[i]),tuple(D0[j][i] for j in range(n)),('s',i))
    def val(a,b):                      # a's answer to b, by how b was made
        mk=L[b][2]
        return L[a][0][mk[1]] if mk[0]=='s' else G[val(a,mk[1])][val(a,mk[2])]
    made={}; done=0
    while True:
        N=len(L); ch=False
        for u in range(N):
            for v in range(N):
                if (u,v) in made or not val(u,v): continue
                r=tuple(G[a][b] for a,b in zip(L[u][0],L[v][0])); c=tuple(G[a][b] for a,b in zip(L[u][1],L[v][1]))
                made[u,v]=add(r,c,('m',u,v)); ch=True
        if not ch: break
    N=len(L); V=[[val(a,b) for b in range(N)] for a in range(N)]
    for (u,v),c in made.items():
        for w in range(N):
            if V[c][w]!=G[V[u][w]][V[v][w]] or V[w][c]!=G[V[w][u]][V[w][v]]: return None
    return V,made
def own(made,u,v):
    X=[u,v]
    for a in X:
        for b in X:
            if (a,b) in made and made[a,b] not in X: X.append(made[a,b])
    return X
def new(V,made):
    n1=n2=True; strict=True
    for (u,v),c in made.items():
        W=own(made,u,v)
        n1&=any(V[c][w] or V[w][c] for w in W)
        strict&=(V[c][u] or V[c][v] or V[u][c] or V[v][c])==1
        for k in (u,v): n2&=any(V[c][w]!=V[k][w] or V[w][c]!=V[w][k] for w in W)
    return n1,n2,strict
T=[((a,b),(c,d)) for a,b,c,d in itertools.product((0,1),repeat=4)]
def show(name,starts):
    res={}
    for G in T:
        for st,D0 in starts:
            r=world(st,D0,G)
            if r:
                n1,n2,s=new(*r)
                res.setdefault((n1,n2,s),set()).add((G,len(r[0])))
    print(name)
    for k,v in sorted(res.items()): print('   someone notices it: %s | someone tells it from each maker: %s | not nothing to its makers: %s | tables 00,01,10,11 (kinds of thing): %s'%(k+(sorted((''.join(map(str,g[0]+g[1])),n) for g,n in v),)))
show('z alone, other to itself',[('z',[[1]])])
show('x and y, other both ways, not to themselves; and z',[('xyz',[[0,1,p],[1,0,q],[r,s,1]]) for p,q,r,s in itertools.product((0,1),repeat=4)])
show('the same without z',[('xy',[[0,1],[1,0]])])
