# Agent-written, 2026-12-24. Checks for step 27 of DERIVATION.md, away from Lean. Own code, no libraries, about one second.
import random, itertools
random.seed(6); B=(0,1); R=random.randint
def E(f,i):
    g={}
    for k in f:
        j=list(k); j[i]^=1; g[k]=f[tuple(j)]*(1 if k[i] else -1)
    return g
def flip(f,i): return {k:f[tuple(x^(n==i) for n,x in enumerate(k))] for k in f}
def mark(f,i): return {k:(-v if k[i] else v) for k,v in f.items()}
dot=lambda f,g:sum(f[k]*g[k] for k in f)
def Y(f,i,j): return E(E(f,j),i)
def askY(f,i,j,s): g=Y(f,i,j); return {k:f[k]+s*g[k] for k in f}
def own(f,i,u,v,no):
    if no: u,v=-v,u
    g={}
    for k in f:
        a=list(k);a[i]=0;b=list(k);b[i]=1
        g[k]=(v if k[i] else u)*(u*f[tuple(a)]+v*f[tuple(b)])
    return g
n1=n2=n3=0;N=2000
for _ in range(N):
    f={k:R(-6,6) for k in itertools.product(B,repeat=2)}
    # walk: own question, meeting question, own question; leans after each
    u,v=R(1,5),R(-5,5); g=own(f,0,u,v,R(0,1)); h=askY(g,0,1,R(0,1)*2-1); w=own(h,0,R(1,5),R(-5,5),R(0,1))
    n1+=dot(g,Y(g,0,1))==0; n2+=dot(h,flip(h,0))==0==dot(h,mark(h,0)) and dot(h,Y(h,0,1))**2==dot(h,h)**2; n3+=dot(w,Y(w,0,1))==0
print('own question leaves no link',n1,'| meeting question leaves a full link',n2,'| own again leaves none',n3,'of',N)
# n sides agree by change on every pair; they leave one by one, each along its own direction
ok=True
for n in range(3,8):
    f={k:(-1)**(sum(k)*(sum(k)-1)//2) for k in itertools.product(B,repeat=n)}
    for gone in range(n-2):
        f=own(f,gone,R(1,3),R(-3,3),R(0,1)); s=dot(f,f)
        ok&=s>0 and all(dot(f,Y(f,i,j))==-s for i in range(gone+1,n) for j in range(i+1,n))
print('3 to 7 sides, leaving one by one: every two that remain still agree fully:',ok)
