# Agent-written, 2026-12-24. Checks for step 29 of DERIVATION.md. Own code, no libraries, a few seconds.
# 2n ports act on a table of 2^n whole-number amounts. Different ports are all other to each other.
# Ports 0..n-1 are of one kind (square +1). Ports n..2n-1 are of the other kind (square -1).
import random, itertools
random.seed(11); R=random.randint
def port(f,p,n):
    i=p%n; g=[0]*len(f)
    for k,v in enumerate(f):
        if v:
            s=-1 if bin(k&((1<<i)-1)).count('1')&1 else 1
            if p>=n and k>>i&1: s=-s
            g[k^(1<<i)]=s*v
    return g
def line(f,ps,n):
    for p in reversed(ps): f=port(f,p,n)
    return f
dot=lambda f,g:sum(a*b for a,b in zip(f,g))
def ask(f,ps,n,s): g=line(f,ps,n); return [a+s*b for a,b in zip(f,g)]
def clean(f):
    import math
    d=math.gcd(*f); return [v//d for v in f] if d else f
# 1. kinds and squares, and other = shared ports
n=3; f=[R(-5,5) for _ in range(8)]; ok=ok2=True
for p,q in itertools.combinations(range(6),2):
    ok&=line(line(f,(p,q),n),(p,q),n)==[(1 if (p<n)!=(q<n) else -1)*v for v in f]
    for r,s in itertools.combinations(range(6),2):
        a=line(line(f,(p,q),n),(r,s),n); b=line(line(f,(r,s),n),(p,q),n); o=len({p,q}&{r,s})%2
        ok2&= a==[(-1)**o*v for v in b]
print('line between unlike ports is a question, between like ports a quarter turn:',ok,'| other = one shared port:',ok2)
# 2. walk: the state is a pairing of the ports; asking a line changes partners
def start(n):
    f=[R(1,9) for _ in range(2**n)]; m={}
    for i in range(n):
        g=ask(f,(i,n+i),n,1); f=g if any(g) else ask(f,(i,n+i),n,-1); m[i]=n+i;m[n+i]=i
    return clean(f),m
def rewire(m,p,q):
    r,s=m[p],m[q]
    if r!=q: m[p]=q;m[q]=p;m[r]=s;m[s]=r
def true(f,m,n):
    N=dot(f,f); return all((abs(dot(f,line(f,(p,q),n)))==N) if m[p]==q else dot(f,line(f,(p,q),n))==0 for p in range(n) for q in range(n,2*n))
okp=okb=True; steps=real=0
for n in (2,3,4,5):
    for _ in range(8):
        f,m=start(n)
        for _ in range(12):
            p,q=R(0,n-1),R(n,2*n-1); steps+=1; y=dot(f,line(f,(p,q),n))
            if m[p]==q: f=ask(f,(p,q),n,1 if y>0 else -1)
            else: okb&=y==0; real+=1; f=ask(f,(p,q),n,random.choice((1,-1)))
            f=clean(f); rewire(m,p,q); okp&=true(f,m,n)
print('steps',steps,'real',real,'| state is always the pairing:',okp,'| every real step one whole bit:',okb)
# 3. two sides ask only lines on their own ports: does a line across ever form?
def across(S1,S2,n,T=300):
    m={i:n+i for i in range(n)}|{n+i:i for i in range(n)}; only1,only2=S1-S2,S2-S1
    for _ in range(T):
        S=random.choice((S1,S2)); P=[p for p in S if p<n]; Q=[q for q in S if q>=n]
        rewire(m,random.choice(P),random.choice(Q))
        if any(m[p] in only2 for p in only1): return True
    return False
print('no shared port, line across ever:',across({0,1,4,5},{2,3,6,7},4),'| one shared port:',across({0,1,4,5},{2,3,5,6,7},4))
# 4. the meeting question of steps 20 to 28 from the port: spend two lines across, one own four-port question each
n=6; ok=True; a1,b1,c1,c1x=0,1,2,3; a2,b2=4,5; c2,c2x=8,9
for _ in range(10):
    f=[R(-9,9) for _ in range(2**n)]
    for p,q in ((c1,c2),(c1x,c2x)):
        f=ask(f,(p,q),n,1)
    Y=(a1,b1,a2,b2); N=dot(f,f); y0=dot(f,line(f,Y,n)); q1,q2=(a1,b1,c1,c1x),(a2,b2,c2,c2x)
    ok&=dot(f,line(f,q1,n))==0==dot(f,line(f,q2,n)); w={}
    for s in (1,-1):
        for t in (1,-1):
            g=ask(ask(f,q1,n,s),q2,n,t); M=dot(g,g); y=dot(g,line(g,Y,n)); ok&=M>0 and abs(y)==M; w[s,t]=(M,y//M)
    ok&=w[1,1]==w[-1,-1] and w[1,-1]==w[-1,1] and w[1,1][1]==-w[1,-1][1]
    ok&= (w[1,1][0]-w[1,-1][0])*w[1,1][1]*N==y0*(w[1,1][0]+w[1,-1][0])
print('two spent lines and two own questions ask Y, with the right weights and nothing else told:',ok)
