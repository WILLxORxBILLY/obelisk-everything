import numpy as np, itertools
X=np.array([[0,1],[1,0]],complex);Y=np.array([[0,-1j],[1j,0]]);Z=np.diag([1,-1]).astype(complex);I=np.eye(2)
def kron(*a):
    r=np.eye(1)
    for x in a: r=np.kron(r,x)
    return r
n=5
g=[]
for k in range(n):
    g.append(kron(*([Z]*k+[X]+[I]*(n-k-1)))); g.append(kron(*([Z]*k+[Y]+[I]*(n-k-1))))
ok=all(np.allclose(g[i]@g[j]+g[j]@g[i],0) for i in range(10) for j in range(i))
P=kron(*[Z]*5)
pairs=[g[i]@g[j] for i in range(10) for j in range(i)]
print('ten words pairwise other:',ok,'| exchange products:',len(pairs),'| all keep even/odd split:',all(np.allclose(p@P,P@p) for p in pairs))
# mutually silent products
sil=[g[2*k]@g[2*k+1] for k in range(5)]
print('five mutually silent:',all(np.allclose(a@b,b@a) for a in sil for b in sil),'dim of even half:',int(round(np.trace((np.eye(32)+P)/2).real)))
# colour swap on letters 0,1 : one word vs the sum of two
Nc=sum((np.eye(32)-kron(*[Z if i==k else I for i in range(5)]))/2 for k in range(3))
A=kron(X,X,I,I,I);Bq=kron(Y,Y,I,I,I)
c=lambda a,b: np.linalg.norm(a@b-b@a)
print('XX alone vs letter count:',c(A,Nc),'YY alone:',c(Bq,Nc),'XX+YY:',c(A+Bq,Nc),'XX+0.9YY',c(A+0.9*Bq,Nc))
# exhaustive: no single nondiagonal word on 3 colour cells keeps the letter count
bad=0;tot=0
M=sum((np.eye(8)-kron(*[Z if i==k else I for i in range(3)]))/2 for k in range(3))
for w in itertools.product([I,X,Y,Z],repeat=3):
    U=kron(*w); diag=np.allclose(U,np.diag(np.diag(U)))
    if not diag:
        tot+=1; bad+=c(U,M)<1e-9
print('non-diagonal words on three cells:',tot,'that keep the letter count:',bad)
# gluon algebra from sums: span dim and closure
ops=[]
def ann(k): return kron(*([Z]*k+[(X+1j*Y)/2]+[I]*(2-k)))
a=[ann(k) for k in range(3)]
for i in range(3):
    for j in range(3): ops.append(a[i].conj().T@a[j])
v=np.array([o.flatten() for o in ops]); tr=np.linalg.matrix_rank(v)
print('u(3) from sums of words: dim',tr,'-> su(3) dim',tr-1,'conserve count:',all(c(o,M)<1e-9 for o in ops))
# Koide
me,mm,mt=0.51099895,105.6583755,1776.93
q=(me+mm+mt)/(me**.5+mm**.5+mt**.5)**2
print('Koide Q',q,'cos^2 to equal direction',1/(3*q))
# uncertainty of tau mass 0.09
for t in (mt-.09,mt+.09): 
    qq=(me+mm+t)/(me**.5+mm**.5+t**.5)**2; print(t,qq,1/(3*qq))
from math import sqrt
print('scale 13.1? size hc/Lambda for 17.5 TeV (m):',0.1973269804e-15/17500, ' hc/2/10TeV',0.1973269804e-15/2/10000)
print('16*3=48; g-2 diff',116592071.5-116592033, (14.5**2+62**2)**.5)
