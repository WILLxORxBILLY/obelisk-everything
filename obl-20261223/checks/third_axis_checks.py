# Agent-written, 2026-12-24. Checks for step 25 of DERIVATION.md. Own code, no libraries, about two seconds.
# The search for axes goes through every charge on 1 to 4 wires. The sphere is exact in whole numbers.
import random, itertools, math, cmath
random.seed(2); R=random.randint; B=(0,1)
# amounts on n wires; a charge = per wire (x,z): acts as swap^x mark^z on each wire (mark first)
def act(ch,f,n):
    g={}
    for k in itertools.product(B,repeat=n):
        src=tuple(k[i]^ch[i][0] for i in range(n)); s=1
        for i in range(n):
            if ch[i][1] and src[i]: s=-s
        g[k]=s*f[src]
    return g
lean=lambda ch,f,n:(lambda g:sum(f[k]*g[k] for k in f))(act(ch,f,n))
Q=lambda c:sum(x&z for x,z in c)%2            # change of a charge with itself: sign of the square
D=lambda c,d:sum((x&w)^(z&y) for (x,z),(y,w) in zip(c,d))%2
def best(n):
    C=[c for c in itertools.product([(0,0),(1,0),(0,1),(1,1)],repeat=n) if any(a!=(0,0) for a in c) and Q(c)==0]
    s=[tuple([(1,0)]+[(0,0)]*(n-1)),tuple([(0,1)]+[(0,0)]*(n-1))]
    top=[s]
    def go(s,C):
        if len(s)>len(top[0]): top[0]=s
        for i,c in enumerate(C):
            go(s+[c],[d for d in C[i+1:] if D(c,d)])
    go(s,[c for c in C if all(D(c,d) for d in s)]); return top[0]
for n in (1,2,3,4):
    ax=best(n); ok=True
    for _ in range(300):
        f={k:R(-5,5) for k in itertools.product(B,repeat=n)}
        ok&=sum(lean(c,f,n)**2 for c in ax)==sum(v*v for v in f.values())**2
    print(n,'wires: axes',len(ax),'exact sphere',ok, ax if n<4 else '')
# least link left between 1 and 2 over all questions of side 3, with and without the third axis
def ratio(l0,l1,m,third):
    b=1e9
    for i in range(0,181):
        th=math.pi*i/180
        for j in (range(0,72) if third else (0,36)):
            ph=2*math.pi*j/72; c,s=math.cos(th/1),math.sin(th/1)*cmath.exp(1j*ph)
            L=lambda u,v:abs(u*u*l0+u*v*m+v*v*l1)
            b=min(b,L(c,s)+L(-s.conjugate(),c))
    return b
w=0;w2=0
for _ in range(60):
    l0,l1,m=[random.uniform(-3,3) for _ in range(3)]; T=m*m-4*l0*l1; p=l0+l1
    w=max(w,abs(ratio(l0,l1,m,True)-math.sqrt(max(0,p*p+min(T,0))))); w2=max(w2,abs(ratio(l0,l1,m,False)-abs(p)))
print('least link: with third axis',round(w,3),' without',round(w2,3))
