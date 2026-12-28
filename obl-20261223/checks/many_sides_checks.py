# Agent-written, 2026-12-24. Checks for step 21 of DERIVATION.md. Own code, no libraries, a few seconds.
import random, itertools
random.seed(1); B=(0,1); R=random.randint
link=lambda g:g[0][0]*g[1][1]-g[0][1]*g[1][0]
mix=lambda g,h:g[0][0]*h[1][1]+h[0][0]*g[1][1]-g[0][1]*h[1][0]-h[0][1]*g[1][0]
def cut(f,s,v):
    ix=lambda p,q:{0:(v,p,q),1:(p,v,q),2:(p,q,v)}[s]
    return [[f[ix(p,q)] for q in B] for p in B]
def gap(f,s):
    o=lambda x,y:sum(cut(f,s,x)[p][q]*cut(f,s,y)[p][q] for p in B for q in B)
    return o(0,0)*o(1,1)-o(0,1)**2
three=lambda f,s:mix(cut(f,s,0),cut(f,s,1))**2-4*link(cut(f,s,0))*link(cut(f,s,1))
pair=lambda f,s:link(cut(f,s,0))+link(cut(f,s,1))
N=20000; a=b=c=neg=0
for _ in range(N):
    f={k:R(-4,4) for k in itertools.product(B,repeat=3)}
    t=[three(f,s) for s in range(3)]; g=[gap(f,s) for s in range(3)]
    a+=t[0]==t[1]==t[2]; b+=g[0]==pair(f,2)**2+pair(f,1)**2+t[0]
    c+=all(g[i]<=g[(i+1)%3]+g[(i+2)%3] for i in range(3)); neg+=t[0]<0
print('three-way number the same from every side:',a,'of',N)
print('gap is shared out exactly:',b,'of',N)
print('no angle past a right angle:',c,'of',N)
print('three-way number below zero:',neg,'of',N)
# one side against many others, 2 to 6 others
ok=True
for n in range(2,7):
    for _ in range(30):
        u=[R(-3,3) for _ in range(2**n)]; v=[R(-3,3) for _ in range(2**n)]
        lhs=sum(x*x for x in u)*sum(x*x for x in v)-sum(x*y for x,y in zip(u,v))**2
        ok&=lhs==sum((u[i]*v[j]-u[j]*v[i])**2 for i in range(2**n) for j in range(i))
print('gap is the sum of squared links, 2 to 6 others:',ok)
# port of n wires: any two wires alone agree, and hold no link
ok=True
for n in range(3,9):
    f={x:int(sum(x) in (0,n)) for x in itertools.product(B,repeat=n)}; rest=list(itertools.product(B,repeat=n-2))
    t={(p,q):sum(f[p+r]*f[q+r] for r in rest) for p in itertools.product(B,repeat=2) for q in itertools.product(B,repeat=2)}
    ok&=all(v==(1 if p==q and p[0]==p[1] else 0) for (p,q),v in t.items())
print('port of 3 to 8 wires: two wires agree and are not linked:',ok)
