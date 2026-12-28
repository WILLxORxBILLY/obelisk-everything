# Agent-written, 2026-12-24. Checks for step 31 of DERIVATION.md. Own code, exact fractions, no libraries, a few seconds.
# n exterior ends (square +1) and n interior ends (square -1) act on a table of 2^n amounts.
# The state's port set S = every mix of ends that gives nothing on the table.
import random
from fractions import Fraction as F
random.seed(13); R=random.randint
def end(f,p,n):
    i=p%n; g=[0]*len(f)
    for k,v in enumerate(f):
        if v:
            s=-1 if bin(k&((1<<i)-1)).count('1')&1 else 1
            if p>=n and k>>i&1: s=-s
            g[k^(1<<i)]=s*v
    return g
def mix(f,v,n):
    g=[0]*len(f)
    for p,c in enumerate(v):
        if c:
            h=end(f,p,n); g=[a+c*b for a,b in zip(g,h)]
    return g
form=lambda u,v:sum(a*b for a,b in zip(u[:len(u)//2],v[:len(u)//2]))-sum(a*b for a,b in zip(u[len(u)//2:],v[len(u)//2:]))
def rref(rows):
    rows=[[F(x) for x in r] for r in rows]; out=[]; c=0; m=len(rows[0]) if rows else 0
    for c in range(m):
        p=next((r for r in rows if r[c]!=0),None)
        if p is None: continue
        rows.remove(p); p=[x/p[c] for x in p]
        rows=[[a-r[c]*b for a,b in zip(r,p)] for r in rows]; out=[[a-r[c]*b for a,b in zip(r,p)] for r in out]+[p]
    return sorted(out,reverse=True)
def null(cols):                                        # all v with sum v_i cols_i = 0
    k=len(cols); M=rref([[c[j] for c in cols] for j in range(len(cols[0]))]); piv=[next(i for i,x in enumerate(r) if x) for r in M]
    out=[]
    for free in [i for i in range(k) if i not in piv]:
        v=[F(0)]*k; v[free]=F(1)
        for r,p in zip(M,piv): v[p]=-r[free]
        out.append(v)
    return rref(out) if out else []
ports=lambda f,n:null([end(f,p,n) for p in range(2*n)])
TR=[(3,4,5),(4,-3,5),(5,12,13),(1,0,1),(0,1,1),(-8,15,17)]
def side(n):                                           # a mix of ends of one field, and its size
    v=[0]*n
    if n==1: return [1],1
    i,j=random.sample(range(n),2); a,b,c=random.choice(TR); v[i],v[j]=a,b; return v,c
def line(n):
    a,s=side(n); c,t=side(n); return [x*t for x in a]+[0]*n,[0]*n+[x*s for x in c],s*t
def ask(f,L,n,r):
    a,c,s=L; g=mix(mix(f,c,n),a,n); return [s*s*x+r*y for x,y in zip(f,g)]
def silent(S,v):                                        # the part of S that is silent to v
    s0=next((s for s in S if form(s,v)!=0),None)
    if s0 is None: return S
    l=form(s0,v); return [[l*x-form(s,v)*y for x,y in zip(s,s0)] for s in S if s is not s0]
def refl(w,m): return [x-2*form(w,m)/F(form(m,m))*y for x,y in zip(w,m)]
def law(S,v,o):
    """v: the port of the reply. o: the other port of the asked line. Keep what is silent to v. Mirror it in the
    difference between o and the state's own port. Add v."""
    if all(form(s,v)==0 for s in S): return S
    K=silent(S,v); s0=next(s for s in S if form(s,v)!=0)
    for t in [[0]*len(v)]+K+[[-x for x in k] for k in K]:
        z=[x+y for x,y in zip(s0,t)]; z=[x*F(form(o,v))/form(z,v) for x in z]; m=[x-y for x,y in zip(o,z)]
        if form(m,m)!=0: return rref([refl(w,m) for w in K]+[v])
tot=hit=full=bal=0
for n in (1,2,3,4):
    for walk in range(6):
        f=[1]+[0]*(2**n-1); S=ports(f,n)
        for _ in range(7):
            L=line(n); a,c,s=L; r=R(0,1)*2-1; g=ask(f,L,n,r)
            if not any(g): r=-r; g=ask(f,L,n,r)
            v=next(w for w in ([x-y for x,y in zip(a,c)],[x+y for x,y in zip(a,c)]) if not any(mix(g,w,n)))
            S=law(S,v,next(w for w in ([x-y for x,y in zip(a,c)],[x+y for x,y in zip(a,c)]) if w!=v)); f=g; m=max(map(abs,f)); f=[F(x,m) for x in f]
            tot+=1; hit+=S==ports(f,n); full+=len(S)==n
print('steps',tot,'| law gives the state of the full table',hit,'| always n ports, all silent to each other',full)
# meeting at a port v many times, with difference m: where does the state go?
def turnv(w,p,v): return [-x+2*(form(w,p)*y+form(w,v)*z)/F(form(p,v)) for x,y,z in zip(w,v,p)]
near=tot=0
for n in (2,3,4):
    for _ in range(25):
        def nul():
            a,c,s=line(n); return [F(x+y,s) for x,y in zip(a,c)]
        v,p,q=nul(),nul(),nul()
        if form(p,v)==0 or form(q,v)==0: continue
        q=[x*form(p,v)/form(q,v) for x in q]; m=[(x-y)/form(p,v) for x,y in zip(p,q)]
        if form(m,m)==0: continue
        S=ports([1]+[0]*(2**n-1),n)
        for _ in range(3):
            L=line(n); a,c,e=L; f=[1]+[0]*(2**n-1); f=ask(f,L,n,1); f=f if any(f) else ask([1]+[0]*(2**n-1),L,n,-1); S=ports(f,n)
        if all(form(s,v)==0 for s in S): continue
        want=rref([refl(w,m) for w in silent(S,v)]+[v]); tot+=1
        # exact limit: act k times by the closed form, with k as a very large number
        k=F(10**9); T=[]
        for w in S: T.append([x-2*k*form(w,m)*y+form(w,v)*(2*k*z-2*k*k*form(m,m)*y) for x,y,z in zip(w,v,m)])
        w0=turnv(turnv(S[0],q,v),p,v); g=[x-2*form(S[0],m)*y+form(S[0],v)*(2*z-2*form(m,m)*y) for x,y,z in zip(S[0],v,m)]
        assert w0==g,(w0,g)
        T=rref(T); near+=max(abs(a-b) for x,y in zip(T,want) for a,b in zip(x,y))<F(1,10**5)
print('meeting again and again ends at the asked port, with a mirror in the difference:',near,'of',tot)

# the same law on charges, for any question a charge can ask: 1 to 4 wires, full table beside the list of forced charges
par=lambda x:bin(x).count('1')&1
def act(f,c): return [f[k^c[0]]*(-1)**par((k^c[0])&c[1]) for k in range(len(f))]
hit=tot=0
for n in (1,2,3,4):
    al=[(a,b) for a in range(2**n) for b in range(2**n)]; other=lambda c,d:par(c[0]&d[1])^par(c[1]&d[0])
    forced=lambda f:{c for c in al if act(f,c) in (f,[-x for x in f])}
    for _ in range(5):
        f=[1]+[0]*(2**n-1); S=forced(f)
        for _ in range(8):
            c=random.choice([c for c in al if not par(c[0]&c[1]) and c!=(0,0)]); r=R(0,1)*2-1
            g=[x+r*y for x,y in zip(f,act(f,c))]; g=g if any(g) else [x-r*y for x,y in zip(f,act(f,c))]; m=max(map(abs,g)); f=[F(x,m) for x in g]
            S={d for d in al if not other(d,c) and (d in S or (d[0]^c[0],d[1]^c[1]) in S)}; tot+=1; hit+=S==forced(f)
print('charges: steps',tot,'| law gives all forced charges of the full table',hit)
