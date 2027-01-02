# my own check of the audit's main points
import itertools, numpy as np
from collections import Counter
# (1) single acts, one at a time, in the order of depth / of size: does the run pass through exactly "all items of depth <= D" / "size <= n"?
def chain(u,v): return ((u&1)&(v>>1&1))^((u>>1&1)&(v&1))
def run(start,key,limit):
    items=[(m,0,1,(i,)) for i,m in enumerate(start)]; pend=[(i,j) for i in range(len(start)) for j in range(len(start)) if chain(items[i][0],items[j][0])]; marks=[]
    val=lambda p:(max(items[p[0]][1],items[p[1]][1])+1) if key=='depth' else items[p[0]][2]+items[p[1]][2]
    last=0
    while len(items)<limit:
        p=min(pend,key=val); v=val(p)
        if v!=last: marks.append((last,len(items))); last=v
        pend.remove(p); a,b=items[p[0]],items[p[1]]; n=len(items); items.append((a[0]^b[0],1+max(a[1],b[1]),a[2]+b[2],(a[3],b[3])))
        for k in range(n):
            if chain(items[n][0],items[k][0]): pend+=[(n,k),(k,n)]
    return items,marks
for key in ('depth','size'):
    it,marks=run([1,2],key,420); ok=all(all((x[1] if key=='depth' else x[2])<=m for x in it[:t]) and not any((x[1] if key=='depth' else x[2])<=m for x in it[t:]) for m,t in marks if m)
    print(key,'first: at each mark exactly the items up to it are present:',ok,'| marks',marks[:8])
# (2) one pair by depth: does the swing depend on the start?
def rounds(x0,n):
    x=list(x0)
    for _ in range(n): x=[x0[i]+2*x[(i+1)%3]*x[(i+2)%3] for i in range(3)]
    return [round(x[i]/sum(x),4) for i in range(3)]
print('one pair by depth, rounds 8 and 9:',{s:(rounds(s,8),rounds(s,9)) for s in ((1,1,0),(2,1,0),(5,1,1))})
# (3) from x,y by size: even sizes only x+y, odd sizes none; sides sqrt3:sqrt3:2
a={1:[1,1,0]}
for n in range(2,13): a[n]=[sum(2*0+a[i][(w+1)%3]*a[n-i][(w+2)%3]+a[i][(w+2)%3]*a[n-i][(w+1)%3] for i in range(1,n)) for w in range(3)]
print('from x,y, counts by size:',[a[n] for n in range(1,9)],'| sides',round(.3660254/.3169873,6),'2/sqrt3 =',round(2/3**.5,6))
# (4) the 36-meaning family: signs of K(v) for the equal start and for very unequal starts of my own
r=3; N=64; bit=lambda x,i:x>>i&1
B=lambda u,v:sum(bit(u,2*k)&bit(v,2*k+1)^bit(u,2*k+1)&bit(v,2*k) for k in range(3))%2
Q=lambda u:(sum(bit(u,2*k)&bit(u,2*k+1) for k in range(3))+bit(u,0)+bit(u,1))%2
S=[u for u in range(1,N) if Q(u)]; ix={s:i for i,s in enumerate(S)}; n=len(S)
W=[[(ix[u],ix[w^u]) for u in S if B(u,w)] for w in S]; print('family size',n,'closed',all((w^u) in ix for w in S for u in S if B(u,w)))
A3=np.array([(w,v,u) for w in range(n) for u,v in W[w]])
def K(x): M=np.zeros((n,n)); M[A3[:,0],A3[:,1]]=x[A3[:,2]]; return M
def v_of(A): 
    e,V=np.linalg.eigh(2*K(A)); return abs(V[:,-1]),e[-1]
# any A with top value 1 and A-M(A)>=0 is the critical amount of the start A-M(A)
rng=np.random.default_rng(11); neg=Counter(); found=None
for t in range(60000):
    A=np.exp(rng.normal(size=n)*rng.choice([.3,1,2,3])); v,e=v_of(A); A=A/e; x0=A-K(A)@A
    if x0.min()<0: neg['start not allowed']+=1; continue
    k=int((np.linalg.eigvalsh(K(v))<0).sum()); neg[k]+=1
    if t>6000 and sum(v for a,v in neg.items() if a!='start not allowed')>400: break
print('allowed starts by number of negative values of K(v):',dict(neg))
