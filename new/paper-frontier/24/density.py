"""Exact overlap count. No SAT, floating point or continuous search."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from fold import *
from itertools import permutations
pairs=list(C(range(5),2))
rows={a:[BB[i]^BB[j]^HH[a[0]]^HH[a[1]]for i,j in pairs]for a in pairs}
outside=[[b^h for b in BB]for h in HH+[0]]
def images():
 G=elimination(BB+HH)
 lab={v:list(bits(decompose(G,v)))for v in range(256)}
 for y in permutations(HH):
    if set(y[:3])!=set(HH[:3]):continue
    for x in permutations(BB):
        p={v:parity((x+y)[i]for i in mask)for v,mask in lab.items()}
        assert len(set(p.values()))==256 and all(Q(v)==Q(p[v])for v in p)
        assert set(map(p.get,U))==set(U)
        assert all(edge(p[u],p[v])in Pset for u,v in P)
        yield p
def chart():
 ok=set();sizes=[set()for _ in patterns0]
 for p in images():
    for j,ts in enumerate(patterns0):sizes[j].add(tuple(sorted(p[t]for t in ts)))
 for a in sizes:
    assert not a&ok
    ok.update(a)
 assert len(ok)==54000
 return ok,[len(a)for a in sizes]
def masks(vs,ok):
 L={x:1<<i for i,x in enumerate(vs)}
 return {sum(L[t]for t in u)for u in ok if all(t in L for t in u)}
def maxima(ws):
 # Group the forbidden sets by their last member.
 bad=[[]for _ in range(30)]
 for w in ws:
    k=w.bit_length()-1;bad[k].append(w^(1<<k))
 best=[];nodes=0
 def dfs(t,x,n):
    nonlocal nodes
    nodes+=1
    if n==0:
        best.append(x);return
    for j in range(t,31-n):
        if all(x&w!=w for w in bad[j]):dfs(j+1,x|(1<<j),n-1)
 dfs(0,0,15)
 return best,nodes
def density():
 ok,sizes=chart()
 P0=set(sum(rows.values(),[]));P1=set(sum(outside,[]))
 assert P0.isdisjoint(P1) and P0|P1==set(V0)-set(HH) and (len(P0),len(P1))==(100,30)
 print('patterns and distinct images',len(patterns0),len(ok),sorted(Counter(sizes).items()))
 print('by outsider count',sorted(Counter(len(set(t)&P1)for t in ok).items()))
 assert all(rank(Z[a][t] for a in triangles if (a,t)in X)==61 for t in P0|P1)
 ref=None
 for L0 in C(range(5),3):
    L=list(C(L0,2));vs=sum([rows[h]for h in L],[])
    ws=masks(vs,ok)
    if ref is None:ref=ws
    assert ws==ref and len(ws)==1440
    for a,b in C(L,2):
        for x,y in product(range(10),repeat=2):
            if set(pairs[x])&set(pairs[y]):continue
            for j in set(range(6))-set(L0):
                for k,h in product(pairs[x],pairs[y]):
                    assert tuple(sorted([rows[a][x],rows[b][y],outside[j][k],outside[j][h]]))in ok
 opt,nodes=maxima(ref)
 assert len(opt)==30
 assert all(sorted(((v>>j)&1023).bit_count()for j in (0,10,20))==[4,4,7]for v in opt)
 # A 16-set would have all its 15-subsets extremal.
 assert all(any(((v|1<<i)^1<<k)not in opt for k in bits(v))for v in opt for i in range(30)if not v>>i&1)
 print('thirty-cell restriction',len(ref),nodes,'max 15, multiplicity',len(opt))
 # With four good outsiders in a block no two different rows can carry disjoint pairs.
 # Branch over all possibilities in two rows and put every remaining pair in the third.
 allowed=[sum(1<<i for i,h in enumerate(pairs)if all(set(h)&set(pairs[j])for j in bits(m)))for m in range(1024)]
 wins=set()
 for x,y in product(range(1024),repeat=2):
    if y&~allowed[x]:continue
    z=allowed[x|y]
    score=x.bit_count()+y.bit_count()+z.bit_count()
    assert score<=12
    if score==12:wins.add((x,y,z))
 stars=[sum(1<<i for i,h in enumerate(pairs)if k in h) for k in range(5)]
 assert wins=={(star,)*3 for star in stars}
 print('equality masks',stars)
 good=P1|{r[i]for r in rows.values()for i,h in enumerate(pairs)if 0 in h}
 assert len(good)==70 and not any(set(t)<=good for t in ok)
 print('heavy block maximum',12,'exact independent number 70, transversal 60')
 return sorted(ok),sizes,sorted(good)
if __name__=='__main__':density()
