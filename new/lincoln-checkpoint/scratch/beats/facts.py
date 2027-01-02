# the facts about drawing used in B4 and B5, counted exactly for all small cases: k ready, rho of them of the kind, m drawn, x things there before
from math import comb,log
wb=wl=wp=9e9; wn=wq=0
for k in range(1,31):
    for rho in range(1,k+1):
        for m in range(1,k+1):
            u=m*rho/k; pr=[(b,comb(rho,b)*comb(k-rho,m-b)/comb(k,m)) for b in range(max(0,m-k+rho),min(rho,m)+1)]
            for x in (1,2,3,5,10,30):
                X=x+u; a=u/X**2
                wb=min(wb,sum(p*(1/x-1/(x+b)) for b,p in pr)/a); wl=min(wl,sum(p*min(1,log((x+b)/x)) for b,p in pr)/(u/X))
                wn=max(wn,(sum(p*(X/(x+b))**4 for b,p in pr)-1)/a); wq=max(wq,(sum(p*((x+b)/X)**4 for b,p in pr)-1)/a)
print('least E[1/x-1/x\']/a: %.3f (1/16 = 0.0625 is claimed) | least E[D]/(u/X): %.3f (1/16 claimed) | largest (E[(X/x\')^4]-1)/a: %.2f | largest (E[(x\'/X)^4]-1)/a: %.2f'%(wb,wl,wn,wq))
