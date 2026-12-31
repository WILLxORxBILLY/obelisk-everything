# Agent-written, 2026-12-31. Checks for ManyQuestions.lean (every line below is listed here): on three wires, step 25's
# five axes are questions every two other;
# for random mixes of whole-number tables their leans lie in the ball (squares add to at most the whole squared); a table kept
# by one axis is balanced on the other four (the ball's edge); forgetting along one axis drops the other leans; the state of
# ball_full fills random points and points on the edge (the axes themselves are checked on the first line); pushes and turns
# keep the form (step 15); forced on a unit combination closes the gap, and the even mix is balanced (step 16); the doubled
# axes commute, leans multiply, and the gap is the pair's whole less its leans on them (step 16's copy); a record's lean
# squared, told and hidden add up to one (step 18); the examples (2, 1) and (1, 0); the edges with mixes; the distance with its
# triangle inequality (step 15). Own code.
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
# ball_full: for random whole-number points (t, l) with t² - Σ l² a sum of four squares, the mix of the columns of
# t + Σ l_i A_i and the plain tables g δ_d (g over the four squares' roots) has whole 16 t · t and leans 16 t · l_i (N = 8).
def four(D):
    for a in range(int(D**0.5)+1):
        for b in range(a,int((D-a*a)**0.5)+1):
            for c in range(b,int((D-a*a-b*b)**0.5)+1):
                r=D-a*a-b*b-c*c; d=int(round(r**0.5))
                if d*d==r and d>=c: return [a,b,c,d]
okf=True
for _ in range(200):
    l=[random.randint(-3,3) for _ in range(5)]; A=sum(v*v for v in l)
    t=random.randint(int(A**0.5)+1,int(A**0.5)+5); gs=four(t*t-A)
    if _<10: l=[[3,4,0,0,0],[0,0,1,2,2],[2,0,0,0,0],[1,2,2,4,0],[0,6,0,0,8]][_%5]; A=sum(v*v for v in l); t=round(A**0.5); gs=four(0)
    cols=[{x:t*int(x==d)+sum(l[i]*ax[i](basis[C3.index(d)])[x] for i in range(5)) for x in C3} for d in C3]
    mix=cols+[{x:g*int(x==d) for x in C3} for g in gs for d in C3]
    W=sum(ip(f,f) for f in mix); Ls=[sum(ip(f,A_(f)) for f in mix) for A_ in ax]
    okf&=W==16*t*t and all(Ls[i]==16*t*l[i] for i in range(5))
print('200 points of the five-way ball, 10 of them on its edge: the filling state has whole 16 t · t and leans 16 t · l:',okf)
# Steps 15 and 16 (push_form, turn_form, forced_closes, gap_max_balanced), in fractions, on random mixes of three-wire tables.
from fractions import Fraction as Fr
def stats(mix): return sum(ip(f,f) for f in mix),[sum(ip(f,A(f)) for f in mix) for A in ax]
def form(m1,m2):
    (w1,l1),(w2,l2)=stats(m1),stats(m2); return w1*w2-sum(x*y for x,y in zip(l1,l2))
ok15=True
for _ in range(100):
    m1=[{x:random.randint(-3,3) for x in C3} for _ in range(2)]; m2=[{x:random.randint(-3,3) for x in C3} for _ in range(3)]
    c,d=random.sample(range(5),2); a,b,p,q=[Fr(random.randint(-4,4),random.randint(1,3)) for _ in range(4)]
    push=lambda f:{x:a*f[x]+b*ax[c](f)[x] for x in C3}
    turn=lambda f:{x:p*f[x]+q*ax[c](ax[d](f))[x] for x in C3}
    ok15&=form([push(f) for f in m1],[push(f) for f in m2])==(a*a-b*b)**2*form(m1,m2)
    ok15&=form([turn(f) for f in m1],[turn(f) for f in m2])==(p*p+q*q)**2*form(m1,m2)
print('step 15: 100 random pairs of mixes: a push along an axis keeps the form up to (a²-b²)², a turn in the plane of two axes up to (p²+q²)²:',ok15)
ok16=True
for c,d in [(0,1),(2,4),(1,3)]:
    T=lambda f:{x:Fr(3,5)*ax[c](f)[x]+Fr(4,5)*ax[d](f)[x] for x in C3}
    for f0 in basis:
        f={x:f0[x]+T(f0)[x] for x in C3}
        if all(v==0 for v in f.values()): continue
        w,L=stats([f]); ok16&=Fr(3,5)*L[c]+Fr(4,5)*L[d]==w and form([f],[f])==0
mixall=[b_ for b_ in basis]; w,L=stats(mixall); ok16&=all(v==0 for v in L) and form(mixall,mixall)==w*w
print('step 16: a table forced on 3/5 of one axis plus 4/5 of another has gap zero; the even mix of all cases is balanced, gap the whole squared:',ok16)
# Over the whole numbers a closed gap need not be forced on a question of the span: one wire, questions X and Z, table (2, 1).
f1={0:2,1:1}; X=lambda f:{0:f[1],1:f[0]}; Z=lambda f:{0:f[0],1:-f[1]}
w1=sum(v*v for v in f1.values()); lx=sum(f1[k]*X(f1)[k] for k in f1); lz=sum(f1[k]*Z(f1)[k] for k in f1)
units=[(a,b) for a in range(-1,2) for b in range(-1,2) if a*a+b*b==1]
print('whole numbers: the table (2, 1) has whole 5, leans 4 and 3, gap zero, and no whole-number unit combination gives lean 5:',
      (w1,lx,lz)==(5,4,3) and w1*w1-lx*lx-lz*lz==0 and all(abs(a*lx+b*lz)!=w1 for a,b in units))
# Step 16's copy (dbl_sq, dbl_commute, wear, copy_gap): on pairs of three-wire cases, the doubled axes A_i ⊗ A_i are symmetric,
# square to the plain table and commute; for random mixes, the side-by-side mix has leans that multiply, and the gap is its
# whole less its leans on the doubled axes.
kron=lambda P,Q_:[[P[i//8][j//8]*Q_[i%8][j%8] for j in range(64)] for i in range(64)]
D=[kron(M[i],M[i]) for i in range(5)]
mm64=lambda P,Q_:[[sum(P[i][k]*Q_[k][j] for k in range(64) if P[i][k]) for j in range(64)] for i in range(64)]
I64=[[int(i==j) for j in range(64)] for i in range(64)]
okd=all(all(D[i][a][b]==D[i][b][a] for a in range(64) for b in range(64)) and mm64(D[i],D[i])==I64 for i in range(5)) and \
    all(mm64(D[i],D[j])==mm64(D[j],D[i]) for i in range(5) for j in range(i+1,5))
okw=True
for _ in range(30):
    m1=[{x:random.randint(-3,3) for x in C3} for _ in range(2)]; m2=[{x:random.randint(-3,3) for x in C3} for _ in range(2)]
    pair=[[f[C3[a//8]]*g[C3[a%8]] for a in range(64)] for f in m1 for g in m2]
    ipv=lambda u,v:sum(p*q for p,q in zip(u,v)); app=lambda P,u:[sum(P[a][b]*u[b] for b in range(64)) for a in range(64)]
    w1,L1=stats(m1); w2,L2=stats(m2)
    okw&=sum(ipv(u,u) for u in pair)==w1*w2
    i,j=random.randrange(5),random.randrange(5)
    okw&=sum(ipv(u,app(kron(M[i],M[j]),u)) for u in pair)==L1[i]*L2[j]
    selfpair=[[f[C3[a//8]]*g[C3[a%8]] for a in range(64)] for f in m1 for g in m1]
    okw&=form(m1,m1)==sum(ipv(u,u) for u in selfpair)-sum(sum(ipv(u,app(D[k],u)) for u in selfpair) for k in range(5))
print('step 16, the copy: the doubled axes are questions that commute; leans multiply; the gap is the pair\'s whole less its leans on the doubled axes:',okd and okw)
# For one question the pair's whole less its lean on the doubled question is twice the pairs that differ; with two it is not
# a count of pairs that differ: one wire, table (1, 0), questions X and Z.
f0={0:1,1:0}; X=lambda f:{0:f[1],1:f[0]}; Z=lambda f:{0:f[0],1:-f[1]}
pr=[(a,b,f0[a]*f0[b]) for a in (0,1) for b in (0,1)]
w=sum(v*v for _,_,v in pr)
def dlean(Op):
    T={(a,b):f0[a]*f0[b] for a in (0,1) for b in (0,1)}
    # (Op ⊗ Op) T, computed on the basis
    M=[[Op({0:int(c==0),1:int(c==1)})[r] for c in (0,1)] for r in (0,1)]
    return sum(T[(a,b)]*sum(M[a][c]*M[b][d]*T[(c,d)] for c in (0,1) for d in (0,1)) for a in (0,1) for b in (0,1))
lx,lz=sum(f0[k]*X(f0)[k] for k in f0),sum(f0[k]*Z(f0)[k] for k in f0)
gap=1*1-lx*lx-lz*lz
print('the table (1, 0): gap zero, while the pair\'s whole less its lean on X⊗X is', w-dlean(X), '(half the pairs differ on X), on Z⊗Z', w-dlean(Z), ':',
      gap==0 and w-dlean(X)==1 and w-dlean(Z)==0)
# Step 18 for many questions (record_law): split a random mix on three wires into random branches; with the five axes, the
# lean squared, what the record tells and what stays hidden add up to one, each of the last two at least zero. A record whose
# branches are each forced on one axis hides nothing; a record whose branches lean alike tells nothing. (With the five axes
# every single table lies on the ball's surface, so single-table branches hide nothing too.)
def parts(branches):
    t=sum(stats(b)[0] for b in branches); d=[Fr(sum(stats(b)[1][i] for b in branches),t) for i in range(5)]
    told=hid=Fr(0)
    for b in branches:
        tv,lv=stats(b); w=Fr(tv,t); l=[Fr(x,tv) for x in lv]
        told+=w*sum((l[i]-d[i])**2 for i in range(5)); hid+=w*(1-sum(x*x for x in l))
    return sum(x*x for x in d),told,hid
ok18=True
for _ in range(100):
    mix=[{x:random.randint(-3,3) for x in C3} for _ in range(random.randint(2,6))]
    mix=[f for f in mix if any(f.values())]
    if len(mix)<2: continue
    k=random.randint(1,len(mix)); br=[mix[i::k] for i in range(k)]; br=[b for b in br if b]
    d2,told,hid=parts(br); ok18&=d2+told+hid==1 and told>=0 and hid>=0
edgeT=[]
for c in range(5):
    f0=basis[c]; f={x:f0[x]+ax[c](f0)[x] for x in C3}
    if any(f.values()): edgeT.append([f])
d2,told,hid=parts(edgeT); ok18&=hid==0 and d2+told==1
same=[[basis[0],basis[1]],[basis[0],basis[1]]]; d2,told,hid=parts(same); ok18&=told==0 and d2+hid==1
print('step 18: 100 random records: lean squared + told + hidden = 1, told and hidden at least zero; a forcing record hides nothing, a record of alike branches tells nothing:',ok18)
# Stronger edge tests (single tables always lie on the five-way surface, so the tests above for gap zero and a forcing record
# would pass for any table): mixes of two tables forced on 3/5 of axis c plus 4/5 of axis d have gap zero, random two-table
# mixes do not; a record whose branches are such mixes hides nothing, one with random two-table branches hides something.
# And step 13's single direction fails for X and Z of one wire of three: the table 1 at 000 and at 111 has whole 2, leans 0.
def forced_mix(c,d):
    T=lambda f:{x:Fr(3,5)*ax[c](f)[x]+Fr(4,5)*ax[d](f)[x] for x in C3}
    out=[]
    for f0 in random.sample(basis,8):
        f={x:f0[x]+T(f0)[x] for x in C3}
        if any(f.values()): out.append(f)
        if len(out)==2: return out
okm=True
for _ in range(20):
    c,d=random.sample(range(5),2); fm=forced_mix(c,d); okm&=form(fm,fm)==0
    rm=[{x:random.randint(-3,3) for x in C3} for _ in range(2)]; okm&=form(rm,rm)>0
d2,told,hid=parts([forced_mix(0,1),forced_mix(2,3)]); okm&=hid==0
d2,told,hid=parts([[{x:random.randint(-3,3) for x in C3} for _ in range(2)] for _ in range(3)]); okm&=hid>0
X1=lambda f:{x:f[(1-x[0],x[1],x[2])] for x in C3}; Z1=lambda f:{x:(-f[x] if x[0] else f[x]) for x in C3}
g={x:int(x in [(0,0,0),(1,1,1)]) for x in C3}
okm&=ip(g,g)==2 and ip(g,X1(g))==0 and ip(g,Z1(g))==0
print('edges with mixes: forced mixes have gap zero and random mixes do not; forced branches hide nothing and random ones hide something; 1 at 000 and 111 lies inside the X, Z ball of one wire:',okm)
# Step 15's distance for many questions (form_states, triangle_many): for random mixes on three wires with the five axes, the
# form of two states is at least zero and its square at least the product of their gaps (exact); and with cosh d = form /
# sqrt(gap gap'), d(A, B) ≤ d(A, C) + d(C, B) (floating point, 300 random triples of states with gaps above zero).
import math
okd15=True
for _ in range(200):
    m1=[{x:random.randint(-3,3) for x in C3} for _ in range(3)]; m2=[{x:random.randint(-3,3) for x in C3} for _ in range(3)]
    okd15&=form(m1,m2)>=0 and form(m1,m1)*form(m2,m2)<=form(m1,m2)**2
def dist(a,b):
    c=form(a,b)/math.sqrt(form(a,a)*form(b,b)); return math.acosh(max(1.0,c))
tri=0
while tri<300:
    A,B_,C=[[{x:random.randint(-3,3) for x in C3} for _ in range(3)] for _ in range(3)]
    if min(form(A,A),form(B_,B_),form(C,C))<=0: continue
    tri+=1; okd15&=dist(A,B_)<=dist(A,C)+dist(C,B_)+1e-9
print('step 15, distance: forms of two states at least zero, squared at least the product of gaps; triangle inequality on 300 triples:',okd15)
