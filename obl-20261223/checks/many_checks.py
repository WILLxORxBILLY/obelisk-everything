# Agent-written, 2026-12-31. Checks for ManyQuestions.lean: on three wires, step 25's five axes are questions every two other;
# for random mixes of whole-number tables their leans lie in the ball (squares add to at most the whole squared); a table kept
# by one axis is balanced on the other four (the ball's edge); forgetting along one axis drops the other leans. Own code.
import itertools, random
random.seed(31)
C3=list(itertools.product((0,1),repeat=3))
def E1(f): return {x:(f[(1-x[0],x[1],x[2])] if x[0] else -f[(1-x[0],x[1],x[2])]) for x in C3}
def E2(f): return {x:(f[(x[0],1-x[1],x[2])] if x[1] else -f[(x[0],1-x[1],x[2])]) for x in C3}
def E3(f): return {x:(f[(x[0],x[1],1-x[2])] if x[2] else -f[(x[0],x[1],1-x[2])]) for x in C3}
ax=[lambda f:{x:f[(1-x[0],x[1],x[2])] for x in C3},
    lambda f:{x:(-f[x] if x[0] else f[x]) for x in C3},
    lambda f:E1(E3(f)),
    lambda f:E1(E2({x:f[(x[0],x[1],1-x[2])] for x in C3})),
    lambda f:E1(E2({x:(-f[x] if x[2] else f[x]) for x in C3}))]
ip=lambda g,h:sum(g[x]*h[x] for x in C3)
basis=[{x:int(x==y) for x in C3} for y in C3]
mat=lambda A:[[A(basis[j])[C3[i]] for j in range(8)] for i in range(8)]
M=[mat(A) for A in ax]
mm=lambda P,Q:[[sum(P[i][k]*Q[k][j] for k in range(8)) for j in range(8)] for i in range(8)]
I8=[[int(i==j) for j in range(8)] for i in range(8)]
q=all(M[i][a][b]==M[i][b][a] for i in range(5) for a in range(8) for b in range(8)) and all(mm(M[i],M[i])==I8 for i in range(5)) and \
  all(mm(M[i],M[j])==[[-v for v in r] for r in mm(M[j],M[i])] for i in range(5) for j in range(5) if i!=j)
print('the five axes are symmetric, square to the plain table, and every two anticommute:',q)
ok=True
for _ in range(300):
    mix=[{x:random.randint(-4,4) for x in C3} for _ in range(random.randint(1,4))]
    t=sum(ip(f,f) for f in mix); L=[sum(ip(f,A(f)) for f in mix) for A in ax]
    ok&=sum(l*l for l in L)<=t*t
    c=random.randrange(5); mix2=mix+[ax[c](f) for f in mix]
    t2=sum(ip(f,f) for f in mix2); L2=[sum(ip(f,A(f)) for f in mix2) for A in ax]
    ok&=t2==2*t and L2[c]==2*L[c] and all(L2[i]==0 for i in range(5) if i!=c)
print('300 random mixes: the leans on the five axes lie in the ball, and forgetting along one axis drops the other four:',ok)
edge=True
for c in range(5):
    for f0 in basis:
        f={x:f0[x]+ax[c](f0)[x] for x in C3}
        if all(v==0 for v in f.values()): continue
        t=ip(f,f); L=[ip(f,A(f)) for A in ax]
        edge&=L[c]==t and all(L[i]==0 for i in range(5) if i!=c)
print('a table kept by one axis has its lean equal to the whole and is balanced on the other four:',edge)
