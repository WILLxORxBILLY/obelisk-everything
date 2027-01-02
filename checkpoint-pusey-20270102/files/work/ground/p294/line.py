import numpy as np, sys, itertools
J6=[36,20,11,4,2,1]; J8=[22,41,73,134,97,146,148,104]; J4=[2,1,8,4]; J2=[2,1]
def form(J):
    n=len(J); L=[0]*(1<<n)
    for x in range(1,1<<n): k=(x&-x).bit_length()-1; L[x]=L[x&(x-1)]^J[k]
    return np.array([[(L[x]&y).bit_count()&1 for y in range(1<<n)] for x in range(1<<n)],dtype=np.int64)
def reach(B,start):
    R=set(start)
    while 1:
        N={a^b for a in R for b in R if B[a][b]}|R
        if N==R: return sorted(R)
        R=N
def run(J,start,limit,rule):
    B=form(J); K=B.shape[0]; s=np.zeros(limit+1,dtype=np.int64); k=len(start); s[:k]=start; N=k; X=reach(B,start); cuts=[k]; out=[]
    # rounds: lo..hi are the things of the last round, all earlier are older
    lo,hi=0,k
    while N<limit:
        order=range(lo,hi) if rule!='newest' else range(hi-1,lo-1,-1); base=hi
        for n in order:
            w=s[n]
            if rule=='line': old=s[:n]
            elif rule=='newest': old=s[:n]
            elif rule=='all': old=np.concatenate([s[:lo],s[n+1:hi]])
            m=old[B[w][old]==1]^w; m=np.repeat(m,2); m=m[:limit-N]; s[N:N+len(m)]=m; N+=len(m)
            if N>=limit: break
        else:
            lo,hi=hi,N; cuts.append(N); continue
        break
    s=s[:N]; return s,X,cuts
def worst(s,X,frm):
    n=np.arange(1,len(s)+1); hi=np.zeros(len(s)); lo=np.ones(len(s))
    for m in X: p=np.cumsum(s==m)/n; np.maximum(hi,p,out=hi); np.minimum(lo,p,out=lo)
    return hi*len(X),lo*len(X)
for nm,J,st in (('one pair',J2,[1,2]),('two pairs, linked, five things',J4,[1,2,4,8,5]),('rank 6, E',J6,[1,2,4,8,16,32]),('rank 6, U',J6,[14,13,11,7,16,32]),('rank 8, E',J8,[1<<i for i in range(8)]),('rank 8, U',J8,[14,13,11,7,16,32,64,128])):
    for rule in ('line','newest','all'):
        s,X,cuts=run(J,st,6_000_000,rule); hi,lo=worst(s,X,0); print(nm,len(X),rule,'rounds end at',cuts,'; highest and lowest share times number of meanings, over windows [n,10n):',[(10**e,round(float(hi[10**e:10**(e+1)].max()),3),round(float(lo[10**e:10**(e+1)].min()),3)) for e in range(2,7) if len(s)>10**e+10])
