from flip import *
P='abcd'; import time
def raw(n,E,w,y):
    """a third, bare simulation: vectors, straight from F18"""
    adj=[0]*n
    for i,j in E: adj[i]|=1<<j; adj[j]|=1<<i
    B=lambda u,v:sum(bin(adj[i]&v).count('1') for i in range(n) if u>>i&1)&1
    x=y
    for L in w:
        a=y if L==n else 1<<L
        if B(a,x): x^=a
    return B(y,x)
for E in ([(0,1),(1,2),(2,3)],[(0,1),(0,2),(0,3),(1,2)],[(0,1),(0,2),(0,3),(1,2),(1,3),(2,3)]):
    t=time.time(); f=Flip(4,E); bad=f.build(); print([P[i]+P[j] for i,j in E],'isolating word missing for',bad,'| lengths of F_y',sorted(len(w) for w in f.F.values()),end=' ')
    n=4; adj=f.S.adj; B=lambda u,v:sum(bin(adj[i]&v).count('1') for i in range(n) if u>>i&1)&1
    # direct: every F_y on every thing, by vectors; things named by vector
    read={v:sum(B(1<<i,v)<<i for i in range(4)) for v in range(16)}; inv={r:v for v,r in read.items()}
    ok=all(raw(4,E,f.F[k],inv[f.Y[j]])==(1 if j==k else 0) for k in range(15) for j in range(15)) and all(raw(4,E,f.F[k],0)==0 for k in range(15))
    good=0; R=random.Random(9); mx=0
    for _ in range(40):
        T=R.randrange(2**15); w=[L for k in range(15) if T>>k&1 for L in f.F[k]]; mx=max(mx,len(w))
        good+=all(raw(4,E,w,inv[f.Y[k]])==(T>>k&1) for k in range(15))
    print('| each F_y changes only y (bare vectors):',ok,'| 40 random questions as one word, checked by bare vectors:',good,'| longest',mx,'| s',round(time.time()-t,1))
