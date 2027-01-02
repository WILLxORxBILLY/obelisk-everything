# exact whole-number / fraction checks of the hand proof, on several families, with very lopsided starts
import itertools, random
from fractions import Fraction as F
from math import gcd
from functools import reduce
rnd=random.Random(7)
def family(gens,B):                              # close a start under "add u+v for other u, v"
    S=set(gens)
    while True:
        n={u^v for u in S for v in S if B(u,v)}-S
        if not n: return sorted(S)
        S|=n
def graph(n,E):
    adj=[0]*n
    for i,j in E: adj[i]|=1<<j; adj[j]|=1<<i
    def rd(v):
        r=0
        for i in range(n):
            if v>>i&1: r^=adj[i]
        return r
    return lambda u,v: bin(rd(u)&v).count('1')&1, rd
def together(S,B):
    seen={S[0]}; fr=[S[0]]
    while fr:
        a=fr.pop()
        for b in S:
            if b not in seen and B(a,b): seen.add(b); fr.append(b)
    return len(seen)==len(S)
fams={}; grow=ties=shr=rates=0; tot=0; tri=0
for t in range(4000):
    n=rnd.randint(2,6); E=[e for e in itertools.combinations(range(n),2) if rnd.random()<.5]
    if not E: continue
    B,rd=graph(n,E); S=family([1<<i for i in range(n)],B)
    if len({tuple(B(a,b) for b in S) for a in S})<len(S) or not together(S,B) or len(S)>36: continue     # told apart, hangs together
    if fams.get(len(S),0)>=25: continue
    fams[len(S)]=fams.get(len(S),0)+1
    P={w:[(u,w^u) for u in S if B(u,w)] for w in S}
    made=lambda x:{w:sum(x[u]*x[v] for u,v in P[w]) for w in S}
    def cut(x): g=reduce(gcd,x.values()); return {k:v//g for k,v in x.items()}
    worst=lambda x,s:max(F(x[w],x[w^s]) for w in S if B(w,s))
    x={w:rnd.choice((1,1,2,3,10,1000,10**6,10**12)) for w in S}; x3=cut(made(cut(made(cut(made(x)))))); x1=made(x)
    for s in S:
        a,b,c=worst(x,s),worst(x1,s),worst(x3,s); tot+=1; grow+=b>a
        if len(S)>3 and a>1: ties+=c>=a
        if len(S)==3: shr+=b!=a
        if a>1:
            for w in S:
                if B(w,s) and F(x[w],x[w^s])==a: rates+=not F(x1[w],x[w])<F(x1[w^s],x[w^s])
        for w in S:
            if len(S)>3 and B(w,s): tri+=not any(B(v,s) and B(v,w) and B(q,s) and B(q,w) and B(q,v) for v in S for q in S if B(v,w))
print('families by number of meanings -> starts:',dict(sorted(fams.items())),'| ratios checked',tot)
print('worst ratio grew in one round:',grow,'| above one pair, not strictly smaller after three rounds:',ties,'| one pair, worst ratio changed at all:',shr,'| one act at a time, smaller side not faster:',rates,'| no triangle:',tri)
