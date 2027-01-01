# inside48.py -- by lists: O of OnceRound against the things of "each two once, in step"; and into how many things every start item went (both orders)
import random
def frame(G):
    m=len(G); return lambda p,q:sum(G[i][j] for i in range(m) if p>>i&1 for j in range(m) if q>>j&1)&1
path=lambda m:[[1 if abs(i-j)==1 else 0 for j in range(m)] for i in range(m)]
def things(G,st,D,once):
    B=frame(G); P=[(s,1<<i) for i,s in enumerate(st)]; made={}; out=[P[:]]   # (meaning, which start items went in)
    for _ in range(D):
        n=len(P); new=[]
        for i in range(n):
            for j in range(n):
                if i!=j and B(P[i][0],P[j][0]) and (i,j) not in made and not(once and (j,i) in made): made[i,j]=1; new.append((P[i][0]^P[j][0],P[i][1]|P[j][1]))
        P=P+new; out.append(P[:])
    return out
def O(G,st,D):
    B=frame(G); M=1<<len(G); s=[st.count(r) for r in range(M)]; c=s[:]; r=[c]
    for _ in range(D): q=[sum(c[p]*c[p^m] for p in range(M) if B(p,m)) for m in range(M)]; assert all(x%2==0 for x in q); c=[a+b//2 for a,b in zip(s,q)]; r.append(c)
    return r
for name,G,st,D in (('x, y',path(2),[1,2],5),('x, x, y',path(2),[1,1,2],4),('x, y, x+y',path(2),[1,2,3],4),('four in a row',path(4),[1,2,4,8],4)):
    t=things(G,st,D,True); o=O(G,st,D); assert all([sum(1 for m,_ in P if m==r) for r in range(len(o[0]))]==c for P,c in zip(t,o)); print(name,'| each two once, things after each round:',[len(P) for P in t],'| meaning by meaning as in O: yes')
t=things(path(4),[1,2,4,8],3,False); print('four in a row, both orders: every start item went into',[f'{sum(1 for _,u in P if u==15)} of {len(P)}' for P in t])
