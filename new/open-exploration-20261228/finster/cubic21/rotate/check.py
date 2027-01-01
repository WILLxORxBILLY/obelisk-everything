"""Reconstruct the complete balanced matrix table from rational half-angle turns."""
from itertools import product
from math import prod
import sympy as s, csv
assert __debug__
V=[v for v in product([1,-1],repeat=5) if prod(v)==1]
out=[]
Q=s.Rational
for n in range(100,1600,10):
 b=Q(2*n,n*n+1);a=1-b/n
 R=s.Matrix([(a-b,a+b,1,1,1),*V[1:]])
 D=R*R.T/5
 j=max(range(1,16),key=lambda j:D[0,j])
 K=D.applyfunc(lambda x:Q(4,49)*(Q(63,200)+max(0,(1+5*x/2)**2-Q(9,4))-Q(47,50)))
 assert all(K[:i,:i].det(method='domain-ge')>0 for i in range(1,17))
 P=s.zeros(16,3)
 for i in range(16):P[i,0 if i==0 else 1 if i==j else 2]=1
 q=P*(K[[0,j],:].col_join(s.ones(1,16))*P).inv()[:,2]
 assert min(q)>0 and sum(q)==1 and (K*q)[0]==(K*q)[j]==0
 val=(q.T*K*q)[0];sig=K[0,0]-val
 assert val>0 and D[0,j]>Q(1,5)+Q(1,2000) and 2*Q(5,7)*(1-D[0,j])>1
 out.append([n,D[0,j],q[0],q[j],min(x for i,x in enumerate(q) if i not in (0,j)),val,sig,5+int(sig/val)])
with open('turns.csv','w') as f:
 w=csv.writer(f,lineterminator='\n')
 w.writerow('n cosine first second rest price scatter last'.split())
 w.writerows(out)
print('positive definite tables',len(out),'leading minors',16*len(out))
print('control at 1500',*[str(x) for x in out[140]])
assert out[140][-1]==99988
