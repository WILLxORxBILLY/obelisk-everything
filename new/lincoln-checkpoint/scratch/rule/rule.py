# The rule: one journey asks every query on Y (things with different non-empty readings) exactly when no joined part of the start is a
# single pair (rank 2) with its three things all in Y; with t such parts the number of questions is 5^t * 2^(|Y|-3t).
# My own method. A thing y is given by its readings on the start; x lives in the span of the start and y.
import itertools, random, sys
def table(n,E):
    D=[[0]*n for _ in range(n)]
    for i,j in E: D[i][j]=D[j][i]=1
    return D
def world(n,D,r):                                         # comparison on start items + y, y = last coordinate
    G=[D[i]+[r>>i&1] for i in range(n)]+[[r>>i&1 for i in range(n)]+[0]]; m=[sum(G[i][j]<<j for j in range(n+1)) for i in range(n+1)]
    return lambda u,v:sum(bin(m[i]&v).count('1') for i in range(n+1) if u>>i&1)&1
def parts(n,E):
    c=list(range(n))
    for _ in range(n):
        for i,j in E: c[i]=c[j]=min(c[i],c[j])
    return [[i for i in range(n) if c[i]==k] for k in sorted(set(c))]
def rank(rows):
    b=[]
    for v in rows:
        for x in b: v=min(v,v^x)
        if v: b.append(v)
    return len(b)
def triples(n,D,E):                                       # reading vectors of the three things of each single-pair part
    out=[]
    for p in parts(n,E):
        rows=[sum(D[i][j]<<j for j in range(n)) for i in p]
        if rank(rows)==2: out.append(frozenset(sorted({x for x in rows if x}|{x^y for x in rows for y in rows if x!=y and x^y})))
    return out
def letters(n,D,Y):
    P=[]
    for L in range(n+1):
        col=[]
        for r in Y:
            B=world(n,D,r); a=1<<L if L<n else 1<<n; col.append(tuple(x^(a if B(a,x) else 0) for x in range(2**(n+1))))
        P.append(col)
    return P
def search(n,D,Y,cap):
    P=letters(n,D,Y); Bs=[world(n,D,r) for r in Y]; s=tuple([1<<n]*len(Y)); seen={s}; fr=[s]; Q=set()
    while fr:
        nx=[]
        for u in fr:
            Q.add(tuple(b(1<<n,x) for b,x in zip(Bs,u)))
            for col in P:
                v=tuple(c[x] for c,x in zip(col,u))
                if v not in seen and len(seen)<cap: seen.add(v); nx.append(v)
        fr=nx
    return len(Q),len(seen)<cap
if __name__=='__main__':
    ok=bad=unf=0
    for n in (1,2,3):
        prs=list(itertools.combinations(range(n),2))
        for k in range(len(prs)+1):
            for E in itertools.combinations(prs,k):
                D=table(n,E); tr=triples(n,D,E); allY=range(1,2**n)
                for m in range(1,2**n):
                    for Y in itertools.combinations(allY,m):
                        if n==3 and m>5 and False: continue
                        t=sum(q<=set(Y) for q in tr); want=5**t*2**(m-3*t); got,fin=search(n,D,Y,60000)
                        if got==want: ok+=1
                        elif fin or got>want: bad+=1; print('MISMATCH',n,E,Y,got,want)
                        else: unf+=1
    print('all tables of 1 to 3 start items, all sets Y:',ok,'agree,',bad,'disagree,',unf,'not finished')
