"""Step 108: the facts that NoExtraBit-proof.md uses, tested on every type of frame up to eight independent items. Python standard library only.
Agent-written, Dec 28, 2026. Vectors are numbers; bit i says whether basis item i is in."""
import random
def form(n,E,Q):
    row=[0]*n
    for i,j in E: row[i]^=1<<j; row[j]^=1<<i
    Bv=[0]*(1<<n); q=[0]*(1<<n)
    for v in range(1,1<<n): i=v.bit_length()-1; r=v^(1<<i); Bv[v]=Bv[r]^row[i]; q[v]=q[r]^Q[i]^(Bv[r]>>i&1)
    return (lambda a,b: bin(Bv[a]&b).count('1')&1),q
def span(vs):
    D={}
    for v in vs:
        while v:
            h=v.bit_length()-1
            if h in D: v^=D[h]
            else: D[h]=v; break
    return len(D)
def loop(p,r,a): return sorted(tuple(sorted(P)) for P in ((p,r,p^r),(p,a,p^a),(r,a,r^a),(p^a,r^a,p^r)))
rnd=random.Random(3); tested=[]; cases={1:0,2:0,3:0,4:0}
for n in range(2,9):
    for k in range(1,n//2+1):
        for rad in ('uncharged','one charged'):
            s=n-2*k
            if rad=='one charged' and s==0: continue
            for last in ((1,1),(0,0)):
                E=[(2*i,2*i+1) for i in range(k)]; Q=[1,1]*(k-1)+list(last)+[0]*s
                if rad=='one charged': Q[-1]=1
                B,q=form(n,E,Q); V=range(1<<n); ch=[v for v in V if q[v]]; planes={tuple(sorted((p,r,p^r))) for p in ch for r in ch if B(p,r)}
                R=[u for u in V if all(B(u,1<<i)==0 for i in range(n))]
                # an uncharged pair e, f with B(e, f) = 1, and W = what is silent to both, with charged members that make all of W
                best=None
                un=[v for v in V if v and not q[v]]
                for e in un:
                    f=next((f for f in un if B(e,f)),None)
                    if f is None: continue
                    W=[w for w in V if not B(w,e) and not B(w,f)]
                    if span([w for w in W if q[w]])==n-2: best=(e,f,W); break
                if not planes: cases[4]+=1; continue
                if best is None:
                    assert rad=='uncharged' and all(q[u]==0 for u in R)
                    if k==1: cases[3]+=1; assert last==(1,1)           # one bare pair and silent uncharged members
                    else:
                        cases[2]+=1; assert k==2                         # two bare pairs and silent uncharged members: two pieces with no charged member in common
                        A=[v for v in ch if B(v,ch[0]) or any(B(v,w) and B(w,ch[0]) for w in ch)]; C=[v for v in ch if v not in A]
                        assert A and C and not any(B(a,c) for a in A for c in C)
                    continue
                cases[1]+=1; e,f,W=best; N={w:f^(0 if q[w] else e)^w for w in W}
                assert sorted(N.values())==sorted(v for v in ch if B(v,e))                                      # fact 1
                assert all(sum(B(v,e) for v in P) in (0,2) for P in planes)                                      # fact 2
                cw=[w for w in W if q[w]]
                for _ in range(4000):
                    w=rnd.choice(W); a=rnd.choice(cw); b=rnd.choice(cw); v=rnd.choice(W)
                    assert w==v or B(N[w],N[v])==q[w^v]                                                       # fact 3
                    if a==b: continue
                    x,y,z=N[w],N[w^a],N[w^a^b]
                    if B(a,b):                                                                                # fact 4: three steps
                        L=loop(x,y,z); assert all(P in planes for P in L) and sum(all(not B(t,e) for t in P) for P in L)==1
                    else:                                                                                     # fact 5: four steps
                        t=N[w^b]; assert x^y^z^t==0 and y^z==x^t; L=loop(x,y,x^t)
                        assert L==sorted(tuple(sorted(P)) for P in ((x,y,x^y),(y,z,y^z),(z,t,z^t),(t,x,t^x))) and all(P in planes for P in L)
                tested.append((k,s))
print('types with an uncharged pair to split off:',cases[1],'| two bare pairs with silent uncharged members:',cases[2],'| one bare pair with silent uncharged members:',cases[3],'| nothing fires:',cases[4])
# fact 6: one bare pair and silent uncharged members u, v, w. The four planes of the sum rule are a loop, after the first names are taken
B,q=form(6,[(0,1)],[1,1,0,0,0,0]); X,Y=1,2
for u in range(0,64,4):
    for v in range(0,64,4):
        for d in range(0,64,4):
            if d==0: continue
            P=lambda a,b: tuple(sorted((X^a,Y^b,X^Y^a^b)))
            assert loop(X^u,Y^v,X^Y^u^v^d)==sorted([P(u,v),P(u^d,v),P(u,v^d),P(u^d,v^d)])
print('all facts hold')
