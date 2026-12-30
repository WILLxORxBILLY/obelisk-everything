"""Rebuild exact finite controls and separately labelled floating clock tests."""
import itertools as it
from pathlib import Path
import json,math,sys
import numpy as np
from sympy import Matrix, Rational as R, sqrt, eye, ones, zeros, diag, simplify, kronecker_product as kron
def emit(file,obj):
    s=json.dumps(obj,indent=2,sort_keys=True,allow_nan=False)+'\n'
    if '--write' in sys.argv:Path(file).write_text(s)
    assert Path(file).read_text()==s,file
bits=(0,1)
cells=list(it.product(bits,repeat=3))
def col(f):return Matrix([f(*x) for x in cells])
def sign(x):return (-1)**x
rho=R(3,4)
U,V,K=[col(lambda u,v,k:[u,v,k][i]) for i in range(3)]
B=Matrix.hstack(*(col(lambda u,v,k:int((u,v)==a)) for a in it.product(bits,repeat=2)),K)
kept=B.row_join(U.multiply_elementwise(K)).row_join(V.multiply_elementwise(K))
def transition(e):
    p=zeros(8)
    for i,(u,v,k) in enumerate(cells):
        for noise in bits:
            p[i,cells.index((v,u^v,k^(e*u)^noise))]=(1+sign(noise)*rho)/2
    assert p*ones(8,1)==ones(8,1)
    return p
P=[transition(e) for e in bits]
f=ones(8,1)-2*K
F=ones(8,1)
words={}
ranks=[]
for n in range(8):
    for w in it.product(bits,repeat=n):
        val=f
        for e in reversed(w):val=P[e]*val
        expected=col(lambda u,v,k:rho**n*sign(k+sum(e*(u,v,u^v)[i%3] for i,e in enumerate(w))))
        assert val==expected
        if n<=3:words[''.join(map(str,w))]=list(map(str,val))
        if n<=3:F=F.row_join(val)
    ranks.append(F.rank())
assert ranks==[2,3]+[5]*6 and len(set(map(tuple,F.tolist())))==8
def defect(rows,columns):
    C=eye(8)-rows*(rows.T*rows).inv()*rows.T
    D=columns.T*C*columns/8
    assert D.rank()==(Matrix.hstack(*rows.T.nullspace()).T*columns).rank()
    return D
assert (defect(B,F).rank(),defect(kept,F).rank())==(3,1)
h=col(lambda u,v,k:sign(u+v+k))
test=P[0]*Matrix.hstack(col(lambda u,v,k:sign(v+k)),V.multiply_elementwise(K))
D=defect(kept,test)
assert D==R(9,256)*Matrix([[16,4],[4,1]])
assert kept.T*h==zeros(7,1) and test[:,0]==rho*h
pair=Matrix.hstack(*(col(lambda u,v,k:int((x(u,v),k)==a)) for x in [lambda u,v:u,lambda u,v:v] for a in it.product(bits,repeat=2)))
assert pair.rank()==6 and len(set(map(tuple,pair.tolist())))==8
square=Matrix([[1-u,u,1-v,v] for u,v in it.product(bits,repeat=2)])
assert square.rank()==3 and square.extract([0,1,3],[0,3,1]).det()==1
assert (eye(4)*2+ones(4)).rank()==4
tables=[]
for x in ((3,1,1,3),(1,3,3,1)):
    w=col(lambda u,v,k:x[2*u+v] if k else 4-x[2*u+v])
    tables.append({'cells':list(map(int,w)),'retained':list(map(int,kept.T*w)),
                   'parity':int((col(lambda u,v,k:(u^v)*k).T*w)[0])})
assert tables[0]['retained']==tables[1]['retained'] and [a['parity'] for a in tables]==[2,6]
for u,v in it.product(bits,repeat=2):
    vec=Matrix([sqrt(R(3,8)),sign(u)*sqrt(R(3,8)),R(sign(v),2)])
    assert vec.dot(vec)==1
    for i,j,g,r in [(0,1,u,rho),(0,2,v,rho**2),(1,2,u^v,rho**2)]:
        a=simplify(sign(g)*r/(2*vec[i]*vec[j]))
        assert 0<a<=1
assert rho**2+2*rho**4==R(153,128)
# All four exact quantum outputs through one compressed square-root measurement.
b=Matrix([[5,1],[1,5]])/10
d=diag(R(2,5),-R(2,5))
t=sqrt(R(2,3))
Y=list(it.product((1,-1),repeat=2))
A=Matrix([[1,a,c] for a,c in Y])/2
assert A.T*A==eye(3)
effects=[A[i,:].T*A[i,:] for i in range(4)]
assert sum(effects,zeros(3))==eye(3)
W=[kron(b+a*d/t,b+c*d/t) for a,c in Y]
assert all(simplify(w*w-w)==zeros(4) and simplify(w.trace())==1 for w in W)
outputs=[]
for i,s in it.product(bits,(1,-1)):
    psi=Matrix([sqrt((1+t*s*y[i])/4) for y in Y])
    x=A.T*psi
    assert simplify(A*x-psi)==zeros(4,1) and simplify(x.dot(x))==1
    out=sum(((x.T*e*x)[0]*w for e,w in zip(effects,W)),zeros(4)).applyfunc(simplify)
    assert out==(kron(b+s*d,b) if i==0 else kron(b,b+s*d))
    outputs.append(out)
assert Matrix.hstack(*(m.reshape(16,1) for m in outputs)).rank()==3
assert outputs[0]*outputs[1]!=outputs[1]*outputs[0]
budget=[]
for i,y in enumerate(Y):
    tr=[sum(outputs[2*j+int(z[j]<0)][i,i] for j in bits) for z in Y]
    assert max(tr)==tr[i]==R(9,10)
    budget.append(list(map(str,tr)))
assert 2*R(4,5)**2>1 and 4*R(9,10)-8*R(3,40)==3
def dim(T):
    k=math.isqrt(2*T-1)+1
    return [T,T+1,8*(T+1),(math.isqrt(4*T-1)+3)//2,8*(k+(2*T+k-1)//k)]
# Exact cyclic recurrences, including endpoint coincidences.
for T in range(1,65):
    m=2*T
    for r in [R(0),R(1,5),rho,R(99,100)]:
        seq=[r**min(n,m-n) for n in range(m)]
        for n,x in enumerate(seq):
            assert (1+r*r)*x-r*(seq[n-1]+seq[(n+1)%m])==(1-r*r)*(int(n==0)-r**T*int(n==T))
cert={'cells':cells,'tables':tables,'wordSignals':words,'ranks':ranks,'gram':[[str(z) for z in row] for row in D.tolist()],
      'orthogonalTraceByOutcomeCommand':budget,'bloch':[[[str(z) for z in row] for row in w.tolist()] for w in outputs],
      'growthColumns':['horizon','classicalLower','classicalUpper','quantumLower','quantumUpper'],
      'growth':[dim(i) for i in range(1,513)]}
for T,_,_,q,_ in cert['growth']:assert (q-2)*(q-1)<T<=q*(q-1)
emit('certificates/exact.json',cert)
print('Exact: 255 pulse words, ranks, cycle, Gram, tetrahedron rank, qutrit contrasts and joint outputs, 256 cyclic recurrences, trace witness')
# Independently construct the whole clock, then propagate actual vectors.
floats=[]
for T in [1,2,3,8,13,24,32,64,128,256,512]:
    m=2*T
    r=.75
    k=math.isqrt(m-1)+1
    l=(m+k-1)//k
    j=np.arange(m)
    p=(1-r*r)*(1-(-1.)**j*r**T)/(m*(1-2*r*np.cos(2*np.pi*j/m)+r*r))
    assert min(p)>0 and abs(sum(p)-1)<1e-12
    P=np.pad(p,(0,k*l-m)).reshape(l,k).T
    a,c=np.sqrt(P.sum(axis=1)),np.sqrt(P.sum(axis=0))
    C=P/np.outer(a,c)
    H=np.block([[np.zeros((k,k)),C],[C.T,np.zeros((l,l))]])
    eig=np.linalg.eigvalsh(H)
    assert max(abs(eig))<1+1e-12
    state=np.r_[a,c]/np.sqrt(2)
    U=np.exp(2j*np.pi*np.r_[-np.arange(k),k*np.arange(l)]/m)
    err=[]
    for n in range(T+1):
        err.append(abs((state.conj()@H@state).real-r**n))
        state=U*state
    assert max(err)<1e-11
    floats.append([T,k+l,float(max(err)),float(max(abs(eig)))])
if '--write' in sys.argv:emit('data/clock.json',floats)
saved=json.loads(Path('data/clock.json').read_text())
assert np.allclose(floats,saved,atol=1e-11,rtol=0)
print('Numerical: 11 unitary clocks through T=512 within 1e-11 sign error')
# Rigorous elementary log brackets via atanh series on [1/16,1].
from fractions import Fraction as Q
def logbounds(x):
    z=(1-x)/(1+x)
    assert 0<=z<1
    n=120
    value=-2*sum(z**(2*i+1)/(2*i+1) for i in range(n))
    return value-2*z**(2*n+1)/((2*n+1)*(1-z*z)),value
def entropy(x):
    h,k=logbounds(Q(1,2))
    p,q=logbounds(x)
    s,t=logbounds(1-x)
    return (q*x+t*(1-x))/h,(p*x+s*(1-x))/k
base=10**16
u=math.isqrt(17*base*base)
p0=(5+Q(u,base))/10
p1=(5+Q(u+1,base))/10
lo,hi=entropy(Q(3,5))
lower=lo-entropy(p0)[1]
upper=hi-entropy(p1)[0]
a,b=542240522847745,542240522847746
assert Q(a,10**15)<lower<upper<Q(b,10**15)
assert 1+lower-Q(4,15)>Q(1270541306944,10**12)
emit('certificates/refinement.json',dict(lower=a,upper=b,scale=10**15,
    sqrt17floor=u,rootScale=base,terms=120,unusedStrictLower='1/225'))
print('Rational: selected-sign Holevo bracket and unused information threshold')
