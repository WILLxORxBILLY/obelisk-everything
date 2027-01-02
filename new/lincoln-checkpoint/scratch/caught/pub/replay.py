# how sharp is the one test? "Blind": any two different things may act. Which blind things could be there in some Obelisk, whatever the start? Exact; no order rule, no world; shares nothing with the Lean.
import random
from itertools import combinations
def make(n):
    P=list(combinations(range(n),2)); ix={p:i for i,p in enumerate(P)}
    row=[[0]*(1<<n) for _ in range(1<<n)]                     # which pairs of start items, by odd and even, say if two sets of start items are other
    for a in range(1<<n):
        for b in range(1<<n):
            e=0
            for i in range(n):
                for j in range(n):
                    if i!=j and a>>i&1 and b>>j&1: e^=1<<ix[(min(i,j),max(i,j))]
            row[a][b]=e
    return P,row
def fits(rows):                                               # is there a comparison by which all these acts are between others? and how many of them had to agree with the rest
    basis={}; r=0
    for e in rows:
        c=1
        while e:
            h=e.bit_length()
            if h in basis: e^=basis[h][0]; c^=basis[h][1]
            else: basis[h]=(e,c); r+=1; break
        if not e and c: return False,0
    return True,len(rows)-r
def full(n,K):
    P,row=make(n); M=[1<<i for i in range(n)]; A=[frozenset()]*n; R=[0]*n; lev=[list(range(n))]; out=[]
    for k in range(1,K+1):
        new=[]; old=[t for l in lev for t in l]
        for u in old:
            a=A[u]
            for v in old:
                if u==v or len(a)+len(A[v])<k-1: continue
                s=a|A[v]
                if len(s)==k-1: z=len(M); M.append(M[u]^M[v]); R.append(row[M[u]][M[v]]); A.append(s|{z}); new.append(z)
        lev.append(new); ok=t=0
        for z in new:
            rows=[R[a] for a in A[z]]; g,d=fits(rows); ok+=g; t+=d
            if k<=3: assert g==any(all(bin(e&b).count('1')&1 for e in rows) for b in range(1<<len(P)))     # by brute force too
        out.append((k,len(new),ok,t/ok if ok else 0))
    return out
if __name__=='__main__':
    for n,K in ((2,5),(3,4),(4,4)):
        for k,a,b,t in full(n,K): print(f'{n} start items | {k} acts behind it | blind things {a:6d} | could be there in some Obelisk {b:5d} = {100*b/a:6.2f} in 100')
    random.seed(1)
    for n in (2,4,6):                                         # blind runs: each act joins two different things that are there, by lot, no act twice
        P,row=make(n); N=20000; alive=[0]*13; each=[0]*13
        for _ in range(N):
            M=[1<<i for i in range(n)]; past=[frozenset()]*n; done=set(); rows=[]; whole=single=True
            for k in range(1,13):
                while True:
                    u,v=random.randrange(len(M)),random.randrange(len(M))
                    if u!=v and (u,v) not in done: break
                done.add((u,v)); rows.append(row[M[u]][M[v]]); M.append(M[u]^M[v]); past.append(past[u]|past[v]|{k-1})
                whole=whole and fits(rows)[0]; single=single and (whole or fits([rows[i] for i in past[-1]])[0])
                if not single: break
                alive[k]+=whole; each[k]+=single
        for w,x in (('all things together',alive),('each thing by itself',each)): print(f'{n} start items, {N} blind runs | no fault after 2, 4, 6, 8, 10, 12 acts, {w:20s}: {[round(100*x[k]/N,1) for k in (2,4,6,8,10,12)]} in 100')
    # Obelisk itself, four in a row, both orders. Things of one depth, each with the same chance (exact: depth and meaning of the makers drawn by how many there are)
    from functools import lru_cache
    G=[[0,1,0,0],[1,0,1,0],[0,1,0,1],[0,0,1,0]]; B=[[sum(G[i][j] for i in range(4) if p>>i&1 for j in range(4) if q>>j&1)&1 for q in range(16)] for p in range(16)]; P,row=make(4)
    c=[[int(m in (1,2,4,8)) for m in range(16)]]; up=[c[0][:]]   # c[d][m]: things just d deep that mean m; up: up to d
    for d in range(1,11):
        new=[sum(up[-1][p]*up[-1][p^m] for p in range(16) if B[p][p^m])+c[0][m]-up[-1][m] for m in range(16)]; c.append(new); up.append([a+b for a,b in zip(up[-1],new)])
    def pick(W):
        r=random.randrange(sum(w for w,_ in W))
        for w,x in W:
            if r<w: return x
            r-=w
    @lru_cache(None)
    def makers(d,m): return [(c[a][p]*c[b][p^m],(a,p,b)) for p in range(16) if B[p][p^m] for a in range(d) for b in range(d) if max(a,b)==d-1 and c[a][p]*c[b][p^m]]
    def draw(d,m,S):
        if d==0: return m
        a,p,b=pick(makers(d,m)); z=(draw(a,p,S),draw(b,p^m,S)); k=ids.setdefault(z,1000+len(ids)); S[k]=row[p][p^m]; return k
    for d in (4,6,8,10):
        R=[]; ids={}
        for _ in range(40): S={}; draw(d,pick([(c[d][m],m) for m in range(16) if c[d][m]]),S); g,k=fits(list(S.values())); assert g; R.append((len(S),k))
        print(f'Obelisk, four in a row | things {d} deep, 40 by lot, each with the same chance | acts behind one, on average {sum(a for a,_ in R)/40:6.1f} | of these had to agree with the rest {sum(k for _,k in R)/40:6.1f}')
