# B2, B3, and the whole step B7 before chance (V on the mean counts), on random frames, starts and records; also what goes wrong when a kind is not there yet
import random
from math import log
rng=random.Random(8)
def closure(n,E):
    B=lambda a,b: sum(bin(E[i]&b).count('1') for i in range(n) if a>>i&1)&1
    S=[1<<i for i in range(n)]; K=set(S); ch=True
    while ch:
        ch=False
        for a in list(K):
            for b in list(K):
                if B(a,b) and a^b not in K: K.add(a^b); ch=True
    return B,K
bad2=bad3=0; n2=0; worst=0; miss=0; silent=0
for _ in range(700):
    n=rng.randrange(2,5); E=[0]*n
    for i in range(n):
        for j in range(i):
            if rng.random()<.6: E[i]|=1<<j; E[j]|=1<<i
    B,K0=closure(n,E); K=[a for a in K0 if any(B(a,b) for b in K0)]; silent+=len(K)<len(K0)
    if not K: continue
    s={a:rng.randrange(0,4) for a in K}; x={a:max(1,s[a])+int(10**rng.uniform(0,5)) for a in K}
    P=[(h,l) for h in K for l in K if B(h,l)]
    Q={l:sum(x[m]*x.get(l^m,0) for m in K if B(m,l)) for l in K}
    W=max(x[h]/x[l] for h,l in P); smax=max(s.values())
    for h,l in P:
        n2+=1; bad2+=Q[h]>W*Q[l]*(1+1e-12)
    # with a kind missing the same inequality can fail
    d=rng.choice(K); y=dict(x); y[d]=0; Qy={l:sum(y[m]*y.get(l^m,0) for m in K if B(m,l)) for l in K}
    here=[(h,l) for h,l in P if y[h] and y[l]]
    if here:
        Wy=max(y[h]/y[l] for h,l in here); miss+=any(Qy[h]>Wy*Qy[l] for h,l in here)
    for q in (1,3,12):
        if min(Q.values())<q*max(smax,1): continue
        for th in (0,1e-6,1e-3,.1,.5,1):
            X={l:(1-th)*x[l]+th*(Q[l]+s[l]) for l in K}; lam={l:th*(Q[l]+s[l])/X[l] for l in K}
            V=sum((x[h]/x[l])**q for h,l in P); V1=sum((X[h]/X[l])**q for h,l in P)
            r=V1/(V*(1+3*len(K)*sum(lam.values()))); worst=max(worst,r); bad3+=r>1+1e-9
print('B2:',n2,'pairs, failures',bad2,'; B3: failures',bad3,', largest left/right %.4f'%worst,'; records with one kind missing where B2 fails:',miss,'; frames with silent items:',silent)
