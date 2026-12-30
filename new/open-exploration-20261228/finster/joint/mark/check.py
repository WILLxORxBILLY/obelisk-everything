"""Report 24. Replay the native transition and exact joint-law certificates."""
from pathlib import Path
import csv, io, json, math, os, subprocess, sys
from fractions import Fraction as Q
from itertools import combinations, product

if not __debug__: raise SystemExit("assertions required")
export = sys.argv[1:] == ['--write']
assert export or len(sys.argv)==1

def emit(name,rows):
    b=io.StringIO()
    csv.writer(b,lineterminator='\n').writerows(rows)
    if export: Path(name).write_text(b.getvalue())
    else: assert Path(name).read_text()==b.getvalue()
    print(name,len(rows)-1,'rows')

def inverse(m):
    n=len(m)
    a=[[Q(x) for x in row]+[Q(i==j) for j in range(n)] for i,row in enumerate(m)]
    for i in range(n):
        j=next(j for j in range(i,n) if a[j][i])
        a[i],a[j]=a[j],a[i]
        a[i]=[x/a[i][i] for x in a[i]]
        for j in range(n):
            if j!=i: a[j]=[x-a[j][i]*y for x,y in zip(a[j],a[i])]
    return [r[n:] for r in a]

def dot(x,y):
    assert len(x)==len(y)
    return sum(a*b for a,b in zip(x,y))

def apply(A,x): return [dot(r,x) for r in A]
def transpose(A): return list(zip(*A))

# Native return values are the only source of both one-step matrices.
run=subprocess.run([os.environ['B'],'run','../../frames/Stars.obl'],
                   capture_output=True,text=True,check=True)
result=json.loads(run.stdout)['payload']['result']
assert result['all_satisfied']
v=result['values']
assert all(not any(v['gap'+str(i)]) for i in range(6))
turns=[sum(x<<i for i,x in enumerate(row)) for row in
       zip(*(v['c'+str(i)] for i in (2,1,8,4)))]
assert len(turns)==240
def turn(a,b): return turns[15*a+b-1]
X=range(1,16)
def meet(a,b): return a!=b and turn(a,b)!=b
stars=[s for s in combinations(X,5) if all(meet(i,j) for i,j in combinations(s,2))]
assert len(stars)==6
star=stars[0]
assert star==(1,2,7,11,15)
planes={frozenset([a,b,a^b]) for a,b in combinations(X,2) if not meet(a,b)}
assert len(planes)==15
ref=frozenset([1,4,5])
def dim(U):return (1+len(U&ref)).bit_length()-1
J={}
for U in planes:
    row=[Q(0)]*3
    for a in range(16):
        W=frozenset(turn(a,b) for b in U)
        assert W in planes
        row[dim(W)]+=Q(1,16)
    assert J.setdefault(dim(U),row)==row
P=[[Q(sum(turn(a,b)==c for a in range(16)),16) for c in X] for b in X]
l,w,z=Q(3,8),Q(-1,8),Q(5,8)
jrow=[Q(0),Q(0),Q(1)]
vrow=[Q(b in star,5) for b in X]
L=[];angles=[];cols=[];joint=[]
for n in range(32):
    L.append(jrow); angles.append(vrow)
    q=dot(vrow,vrow)
    assert q==(1+2*z**(2*n))/15
    assert vrow==[(1+(2 if b in star else -1)*z**n)/15 for b in X]
    c=jrow+[q*t for t in jrow]
    cols.append(c)
    off=sum(vrow[b-1] for b in X if b not in star)
    assert off==Q(2,3)*(1-z**n)
    joint.append(c+[off*t for t in c])
    jrow=apply(transpose([J[j] for j in range(3)]),jrow)
    vrow=apply(transpose(P),vrow)
print('PASS native axis and intersection transitions, 240 turns, 6 stars, 15 silent planes')
assert len({x*z**k for x in (1,l,w) for k in range(4)})==12
headers=['J'+str(i)+j for j in ('','H','O','HO') for i in range(3)]
for size,data in [(6,cols),(12,joint)]:
    M=inverse(transpose(data[:size]))
    emit('inverse'+str(size)+'.csv',[['count']+headers[:size]]+[[i]+r for i,r in enumerate(M)])
    if size==6: decode=M
    nodes=[x*z**k for x in (1,l,w) for k in ((0,2) if size==6 else range(4))]
    h=[Q(1)]+[Q(0)]*32
    for x in nodes:
        for k in range(1,len(h)): h[k]+=x*h[k-1]
    assert min(h)>0
    for n,col in enumerate(data):
        u=apply(M,col)
        if n<size: assert u==[int(n==i) for i in range(size)]
        else:
            assert u[-1]==h[n-size+1]>0
            assert u[0]==-math.prod(nodes)*h[n-size]<0
    # A difference at the next count can be hidden by small perturbations.
    null=[-a for a in apply(M,data[size])]+[Q(1)]
    assert all(not dot(row,null) for row in transpose(data[:size+1]))
print('PASS inverse identities, complete homogeneous tail recurrences and next-count null vectors')
target=[Q(3,7),Q(3,7),Q(1,7)]
winner=[Q(i,91) for i in (3,0,24,64)]
assert apply(transpose(L[:4]),winner)==target
assert [dot(winner,[x**i for i in range(4)]) for x in (l,w,z)]==[Q(3,28),Q(1,28),Q(4,13)]
dual=lambda n: Q(28,195)+Q(243,130)*l**n-Q(79,78)*w**n-z**n
assert [i for i in range(5) if dual(i)<=0]==[0,2,3]
assert all(dual(i)==0 for i in (0,2,3)) and Q(28,195)-Q(79,78)*abs(w)**5>z**5

def profile(b,f):
    r=(1+2*f)/15
    s=(1-f)/15
    A=(1+2*f*f)/15
    C=Q(2,5)*(1-f*f)
    proj=1+A+2*(1-b)*C
    hybrid=proj+5*r*r*(12*s/r-2+5*b)
    for initial,expected in [(0,proj),(1,hybrid)]:
        def info(i):return (r,initial) if i in star else (s,0)
        total=0
        for i,j in product(X,repeat=2):
            p,x=info(i); q,y=info(j)
            if i==j: g=2+x+y
            elif meet(i,j): g=max(0,1-x*y)
            else: g=2+x+y+(1-2*b)
            total+=p*q*(b*x*y+g)
        assert total==expected
    return [f,b,proj,hybrid,min(proj,hybrid),
            'both' if proj==hybrid else ('projections' if proj<hybrid else 'hybrid')]
rows=[['bias','beta','projections','hybrid','minimum','winner']]
for beta in [Q(0),Q(7,50),Q(2,5),Q(1,2)]:
    edge=(10+5*beta)/(16-10*beta)
    for f in sorted({Q(0),Q(1,7),Q(50,203),Q(4,13),Q(5,8),Q(1),min(Q(1),edge)}):
        row=profile(beta,f)
        assert row[-1]==('both' if f==edge else ('hybrid' if f>edge else 'projections'))
        rows.append(row)
emit('phase.csv',rows)
assert profile(Q(7,50),Q(4,13))[4]==Q(2766,1625)
print('PASS exact independent 15-axis prices, crossing 107/146 and minimum 2766/1625')


# Signed candidate has a perfectly valid positive hidden-name law and the
# same visible single and adjacent laws as its feasible twin.
p=[Q(r['mass']) for r in csv.DictReader(open('../../support/mark/selectors.csv'))
   if r['m']=='2' and r['law']=='a']+[Q(0)]
assert len(p)==6 and apply(transpose(L[:6]),p)==target
perturb=[Q(i,1000000) for i in (3,13,-80,64,0,0)]
assert not any(apply(transpose(L[:6]),perturb))
chosen=min(i for i in X if i not in star)
visible=[(e,a,j) for e,a,j in product(X,[1,2],range(3))]
def sqrt_exact(r):
    assert r>=0
    t=Q(math.isqrt(r.numerator),math.isqrt(r.denominator))
    assert t*t==r
    return t
allrows=[['case','edge','radius2','J','visible','H1','lag2','zero_row']]
twins=[]
for test in (False,True):
    rec={}
    masses={}
    for e,a in product(X,[1,2]):
        raw=[p[n]*angles[n][e-1]/2+
             ((3-2*a)*perturb[n] if test and e==chosen else 0) for n in range(6)]
        masses[e,a]=raw
        obs=apply(transpose(cols[:6]),raw)
        for j in range(3):
            t,x=obs[j],obs[j+3]
            assert 0<x<=t/5 and 0<t<=Q(3,7)
            rec[e,a,j]=(t,x)
    assert sum(t for t,x in rec.values())==1
    assert [sum(t for (e,a,k),(t,x) in rec.items() if k==j) for j in range(3)]==target
    hidden=[u for t,x in rec.values() for u in (t-x,x)]
    assert min(hidden)>0
    U=[[(1-a if i==j else 0)+a*b for j,b in enumerate(hidden)] for i,a in enumerate(hidden)]
    assert U==[list(row) for row in transpose(U)] and all(sum(row)==1 for row in U)
    tau=[t for t,x in rec.values()]
    lag=[]; adjacent=[]
    for i,t in enumerate(tau):
        transitions=[a+b for a,b in zip(U[2*i],U[2*i+1])]
        adj=[(a+b)/2 for a,b in zip(transitions[::2],transitions[1::2])]
        assert all(adj[j]==t*v/2 for j,v in enumerate(tau) if i!=j)
        adjacent.append(adj)
        lag.append(dot(transitions,transitions)/2)
    recovered=[]
    for i in range(len(tau)):
        j=(i+1)%len(tau); k=(i+2)%len(tau)
        recovered.append(sqrt_exact(2*adjacent[i][j]*adjacent[i][k]/adjacent[j][k]))
    assert tau==recovered
    rr=[2*(a-1+t*(1-t)) for a,t in zip(lag,tau)]
    total=sum(r/(1-2*t) for r,t in zip(rr,tau))/(1+sum(t*t/(1-2*t) for t in tau))
    read={}
    for name,r,t in zip(visible,rr,tau):
        f=(r-t*t*total)/(1-2*t)
        read[name]=(t,(t-sqrt_exact(2*f-t*t))/2)
    assert rec==read
    zero={}
    for e,a in product(X,[1,2]):
        m=apply(decode,[read[e,a,j][h] for h in range(2) for j in range(3)])
        assert m==masses[e,a]
        zero[e,a]=m[0]
    for name,u in zip(visible,lag):
        e,a,j=name
        allrows.append(['signed' if test else 'legal',e,a,j,*rec[name],u,zero[e,a]])
    assert zero[chosen,1]==(Q(3,1000000) if test else 0)
    twins.append((tau,adjacent,lag))
assert twins[0][:2]==twins[1][:2] and twins[0][2]!=twins[1][2]
emit('witness.csv',allrows)
print('PASS two positive definite 180-name clocks, identical adjacent laws, distinct lag-two laws')
print('PASS cap-independent impossibility at off-star profile',chosen,'with zero-count functional 3/1000000')
