import numpy as np, itertools, math
rng=np.random.default_rng(5)
def closed(*L):
    P=list(itertools.product(*map(range,L))); at={p:i for i,p in enumerate(P)}; A=np.zeros((len(P),)*2)
    for p in P:
        for d in range(len(L)):
            q=p[:d]+((p[d]+1)%L[d],)+p[d+1:]; s=(-1)**sum(p[:d])*(-1 if p[d]==L[d]-1 else 1); A[at[p],at[q]]=s; A[at[q],at[p]]=-s
    return P,A
def E(M): return np.linalg.eigvalsh(1j*M)
for L in ((16,16),(24,24),(8,8,8)):
    P,A=closed(*L); n=len(P); p0=sum(4*math.sin(math.pi/l)**2 for l in L); lev=np.sort(np.abs(E(A)))
    for rho in (1,.5,.25,.1):
        for kind in ('turned','same'):
            o=[]
            for t in range(1 if rho==1 else 3):
                e=np.zeros(n); e[rng.permutation(n)[:round(rho*n)]]=1; C=np.diag(e); B=np.block([[A,C],[-C,-A if kind=='turned' else A]]); w=np.sort(np.abs(E(B))); o.append((w[0],w[:2**(len(L)+1)].mean()))
            print(L,'share',rho,kind,': slowest',[round(float(x[0]),3) for x in o],'mean of the slow ones',[round(float(x[1]),3) for x in o],'; root of p^2 + share^2',round(math.sqrt(p0+rho**2),3),', p alone',round(math.sqrt(p0),3),flush=True)
