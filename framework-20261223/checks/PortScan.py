"""Ports, pooled replies and the count of "other" (steps 78, 80, 82), checked against the matrix form in the sources. Whole numbers only.
Port: a direction (u, v). Line through p and q: the traceless matrix that keeps the directions p and q (v6 C4, C5)."""
import itertools,random
from math import gcd
rng=random.Random(6)
br=lambda p,q:p[0]*q[1]-p[1]*q[0]
mm=lambda A,B:tuple(tuple(sum(A[i][k]*B[k][j] for k in range(2)) for j in range(2)) for i in range(2))
def line(p,q): # P diag(1,-1) adj(P), with p and q as the columns of P
    return ((p[0]*q[1]+q[0]*p[1],-2*p[0]*q[0]),(2*p[1]*q[1],-(p[1]*q[0]+q[1]*p[0])))
ap=lambda A,w:(A[0][0]*w[0]+A[0][1]*w[1],A[1][0]*w[0]+A[1][1]*w[1])
def port():
    while True:
        p=(rng.randint(-7,7),rng.randint(-7,7))
        if p!=(0,0): return p
ok=True
def say(n,g):
    global ok; ok&=bool(g); print(('PASS ' if g else 'FAIL ')+n)
g1=g2=g3=g4=True
for _ in range(3000):
    p,q,s,w=port(),port(),port(),port()
    L=line(p,q); g1&=br(ap(L,p),p)==0 and br(ap(L,q),q)==0
    X,Y=mm(line(p,q),line(q,s)),mm(line(q,s),line(p,q)); N=tuple(tuple(X[i][j]-Y[i][j] for j in range(2)) for i in range(2))
    g2&=abs(br(w,ap(N,w)))==abs(4*br(p,s)*br(q,w)**2)
    pool=[port() for _ in range(rng.randint(1,6))]; a=sum(x*x for x,y in pool); b=sum(x*y for x,y in pool); d=sum(y*y for x,y in pool)
    other=sum(br(q,x)**2 for x in pool); opp=sum(br((-q[1],q[0]),x)**2 for x in pool); n=q[0]**2+q[1]**2
    g3&=other>=0 and other+opp==n*(a+d) and 2*other==n*(a+d)-(2*q[0]*q[1])*(2*b)-(q[0]**2-q[1]**2)*(a-d)
    g4&=sum(br(x,y)**2 for x,y in itertools.combinations(pool,2))==a*d-b*b
say('a line keeps its two ports (3000 random cases, here and in the next three)',g1)
say('two lines that meet at q: the form of their commutator at a probe w is [p,s] [q,w]^2, up to a constant and the sign of the order (SharedPorts.lean, cross_shared)',g2)
say("78. a pool against a port q: never negative; q and its opposite add up to the whole; in the letters of step 9, 2 other = t t' - x x' - z z'",g3)
say('80. every reply of a pool compared once with every other: A D - B^2',g4)
def counts(P): return (sum(x*x for x,y in P),sum(x*y for x,y in P),sum(y*y for x,y in P))
say('80. every record (A, B, D) up to 12 with A D >= B^2 is a pool, times A',all(counts([(A,B)]+[(0,1)]*(A*D-B*B))==(A*A,A*B,A*D) for A in range(13) for D in range(13) for B in range(-12,13) if A*D>=B*B))
def norm(p):
    g=gcd(*p); s=1 if p[0]>0 or (p[0]==0 and p[1]>0) else -1; return (s*p[0]//g,s*p[1]//g)
def close(S,lines,H):
    S=set(S)
    while True:
        new={y for p,q in lines for x in S if x not in(p,q) for y in[norm(ap(line(p,q),x))] if max(map(abs,y))<=H}-S
        if not new: return S
        S|=new
W={(1,0),(0,1),(1,1),(1,-1)}; Z,X,U,V=((1,0),(0,1)),((1,1),(1,-1)),((1,1),(0,1)),((1,1),(1,0))
say('82. the word lines Z and X keep the four word ports',close({(1,0),(0,1),(1,1)},[Z,X],9)==W)
say('82. the line through (1,1) and (0,1) sends (1,0) to (1,2)',norm(ap(line(*U),(1,0)))==(1,2))
say('82. the three lines through (1,0), (0,1), (1,1) reach every port with entries up to 5',{norm((x,y)) for x in range(-5,6) for y in range(-5,6) if (x,y)!=(0,0)}<=close({(1,0),(0,1),(1,1)},[Z,U,V],30))
print('ALL PASS' if ok else 'SOME FAIL'); raise SystemExit(0 if ok else 1)
