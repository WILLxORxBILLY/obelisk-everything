# Auditor's own listing. Meanings = vectors of F2^(2k), standard nondegenerate form (F8: the row space is nondegenerate). 0 is a possible meaning.
import itertools, sys
from collections import Counter
def B(u,v,k): return bin(((u>>k)&(v&((1<<k)-1))) ).count('1')+bin((v>>k)&(u&((1<<k)-1))).count('1')&1
class Sp:
    def __init__(s,k):
        s.k=k; s.N=1<<2*k; s.b=[[B(u,v,k) for v in range(s.N)] for u in range(s.N)]
        s.turn=[tuple(x^a if s.b[a][x] else x for x in range(s.N)) for a in range(1,s.N)]
    def group(s):
        e=tuple(range(s.N)); G={e}; f=[e]
        while f:
            g=f.pop()
            for t in s.turn:
                h=tuple(t[i] for i in g)
                if h not in G: G.add(h); f.append(h)
        return list(G)
def orb(pairs,G):
    left=set(pairs); out=[]
    while left:
        p=left.pop(); o={(g[p[0]],g[p[1]]) for g in G}; left-=o; out.append(o)
    return out
def closed(S,b): return all((u^v) in S for u in S for v in S if b[u][v])
def comps(S,b):
    S=set(S); out=[]
    while S:
        x=S.pop(); c={x}; f=[x]
        while f:
            y=f.pop()
            for z in [z for z in S if b[y][z]]: S.discard(z); c.add(z); f.append(z)
        out.append(frozenset(c))
    return out
# ---- one pair, with and without the meaning 0 in the world
p1=Sp(1); G1=p1.group()
for zero in (False,True):
    base=range(0 if zero else 1,4)
    q=[(frozenset(S),u,v) for r in range(2,5) for S in itertools.combinations(base,r) for u in S for v in S if p1.b[u][v]]
    left=set(q); reps=[]
    while left:
        S,u,v=left.pop(); reps.append((sorted(S),u,v)); left-={(frozenset(g[x] for x in S),g[u],g[v]) for g in G1}
    print('one pair, 0 allowed in the world:',zero,'group',len(G1),'kinds of question',len(reps),'laws',2**len(reps),sorted(r[0] for r in reps))
# ---- two pairs
p2=Sp(2); G2=p2.group(); print('Sp(4,2) from the turns:',len(G2))
# kinds of question (world, ordered other pair), worlds = sets of nonzero meanings: Burnside over the stabilizer of one ordered other pair
x,y=next((u,v) for u in range(1,16) for v in range(1,16) if p2.b[u][v])
allp=[(u,v) for u in range(1,16) for v in range(1,16) if p2.b[u][v]]
print('ordered other pairs',len(allp),'orbits',len(orb(allp,G2)))
St=[g for g in G2 if g[x]==x and g[y]==y]; rest=[z for z in range(1,16) if z not in (x,y)]
def cyc(g):
    seen=set(); c=0
    for z in rest:
        if z not in seen:
            c+=1
            while z not in seen: seen.add(z); z=g[z]
    return c
n=sum(2**cyc(g) for g in St); print('two pairs: stabilizer',len(St),'kinds of question',n//len(St),n%len(St))
# all closed worlds of nonzero meanings with an other pair, at rank 4 (all 2^15 subsets)
b=p2.b; res=Counter(); bad=0; ex=None
for m in range(1<<15):
    S=frozenset(i+1 for i in range(15) if m>>i&1)
    if len(S)<3 or not closed(S,b): continue
    pr=[(u,v) for u in S for v in S if b[u][v]]
    if not pr: continue
    big=[c for c in comps(S,b) if len(c)>1]; iso=[c for c in comps(S,b) if len(c)==1]
    mem=[p2.turn[a-1] for a in S]
    left=set(pr); k1=0
    while left:
        k1+=1; f=[left.pop()]
        while f:
            u,v=f.pop()
            for t in mem:
                q=(t[u],t[v])
                if q in left: left.discard(q); f.append(q)
    stab=[g for g in G2 if all(g[z] in S for z in S)]
    k2=len(orb(pr,stab))
    res[(len(S),len(big),len(iso),'members turns:',k1,'nameless law:',k2)]+=1
for r,c in sorted(res.items(),key=str): print('closed world size,parts,silent',r,'x',c)
