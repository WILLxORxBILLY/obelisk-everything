import itertools
import numpy as np
E=[(I,j) for I in range(4) for j in range(4)]
mul=lambda g,h:((g[0]+(-1)**g[1]*h[0])%4,(g[1]+h[1])%4)          # F^I C^j, C F C^-1 = F^-1
a=lambda g:g[0]%2; b=lambda g:g[1]%2
# is there eta: E -> F2 with eta(gh)=eta(g)+eta(h)+b(g)a(h)?  Solve over F2.
idx={g:i for i,g in enumerate(E)}; rows=[]
for g in E:
    for h in E:
        r=[0]*17; r[idx[mul(g,h)]]^=1; r[idx[g]]^=1; r[idx[h]]^=1; r[16]=b(g)*a(h); rows.append(r)
M=np.array(rows)%2
def solvable(M):
    M=M.copy(); n=M.shape[1]-1; r=0
    for c in range(n):
        p=next((i for i in range(r,len(M)) if M[i,c]),None)
        if p is None: continue
        M[[r,p]]=M[[p,r]]
        for i in range(len(M)):
            if i!=r and M[i,c]: M[i]^=M[r]
        r+=1
    return not any(M[i,n] and not M[i,:n].any() for i in range(len(M)))
no_lift_E=not solvable(M)
# the order-32 extension: (i,j,t); i,j add separately, t adds plus b(g)a(h); pi(g)=F^(i+2t) C^j
G=[(i,j,t) for i in range(4) for j in range(4) for t in range(2)]
def m32(g,h): return ((g[0]+h[0])%4,(g[1]+h[1])%4,(g[2]+h[2]+(g[1]%2)*(h[0]%2))%2)
pi=lambda g:((g[0]+2*g[2])%4,g[1])
assoc=all(m32(m32(x,y),z)==m32(x,m32(y,z)) for x in G for y in G for z in G)
hom=all(pi(m32(g,h))==mul(pi(g),pi(h)) for g in G for h in G)
onto=len({pi(g) for g in G})==16
lift=all(m32(g,h)[2]==(g[2]+h[2]+b(pi(g))*a(pi(h)))%2 for g in G for h in G)
print("no lift eta on E (order 16):",no_lift_E,"| order-32 extension: associative",assoc,"homomorphism onto E",hom and onto,"eta=t satisfies the law",lift)
