# Digraphs on n kinds, D(a,a)=0. For each u a map T_u: identity where u is silent, D(T_u v,T_u w)=D(v,w) for all v,w, T_u v never the same to all (rows and columns) as v when u is other to v.
# (A) not asked: the same both ways, fair. Are there worlds with a one-way difference?   (B) same both ways: is "fair" forced?
import itertools,sys
def homs(D,n,u,twin):
    N=[v for v in range(n) if D[u][v]]; res=[]
    def rec(i,f):
        if i==len(N): res.append(dict(f)); return
        v=N[i]
        for c in range(n):
            if twin[c][v]: continue
            f[v]=c; ok=True
            for w in range(n):
                g=w if not D[u][w] else f.get(w)
                if g is None: continue
                if D[c][g]!=D[v][w] or D[g][c]!=D[w][v]: ok=False;break
            if ok: rec(i+1,f)
            del f[v]
    rec(0,{}); return res
def run(n,sym):
    prs=[(i,j) for i in range(n) for j in range(n) if (i<j if sym else i!=j)]
    seen=0; first=None; unfair=0; firstu=None
    for bits in itertools.product((0,1),repeat=len(prs)):
        D=[[0]*n for _ in range(n)]
        for (i,j),b in zip(prs,bits):
            D[i][j]=b
            if sym: D[j][i]=b
        if not any(bits): continue
        if not sym and all(D[i][j]==D[j][i] for i in range(n) for j in range(n)): continue
        twin=[[D[a]==D[b] and all(D[k][a]==D[k][b] for k in range(n)) for b in range(n)] for a in range(n)]
        H=[]
        for u in range(n):
            h=homs(D,n,u,twin)
            if not h: break
            H.append(h)
        else:
            seen+=1; first=first or (D,[h[0] for h in H])
            if sym:
                # can the maps be chosen so that [u,v] and [v,u] differ to someone?
                for u in range(n):
                    for v in range(n):
                        if D[u][v] and any(not twin[a[v]][b[u]] for a in H[u] for b in H[v]):
                            unfair+=1; firstu=firstu or (D,u,v,[(a[v],b[u]) for a in H[u] for b in H[v] if not twin[a[v]][b[u]]][0]); break
                    else: continue
                    break
    return seen,first,unfair,firstu
for n in (2,3,4): print('one-way somewhere, no "fair":',n,run(n,False)[:2])
for n in (3,4,5): print('same both ways, "fair" not asked:',n,run(n,True))
