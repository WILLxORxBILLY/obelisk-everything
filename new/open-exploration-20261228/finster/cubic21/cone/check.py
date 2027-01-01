"""Raised D calibration. The original target is unchanged in the actual theorem."""
import csv,itertools
import sympy as s
assert __debug__
V=[v for v in itertools.product([-1,1],repeat=5) if v[0]*v[1]*v[2]*v[3]*v[4]==1]
Q=s.Rational
def cost(v,w):
 z=1+Q(sum(x*y for x,y in zip(v,w)),2)
 return Q(4,49)*(Q(63,200)+max(0,z*z-Q(9,4))-Q(47,50))
D=s.Matrix([[cost(v,w) for w in V] for v in V])
out=[]
for l in range(1,17):
 K=D-s.ones(16)*Q(l,16*24)*Q(4,49)
 R=-K.inv()
 for m in range(1,15):
    i=m-1
    a=1/sum(R[:,i]);p=a*R[:,i];b=p[i]
    X=K[:m,:m];Y=X.inv()
    h=s.ones(m,1)
    r2=1/Y[i,i]
    delta=a*b+a*a/r2
    old=a*b+a*a/K[i,i]
    w=a*Y[:,i]
    z=p.copy();z[:m,0]=p[:m,0]+w
    assert min(z)>0 and (z.T*K*z)[0]==-delta and K[:m,:]*z==s.zeros(m,1)
    assert all(z[j]**2>=delta*Y[j,j] for j in range(m))
    H=(h.T*Y*h)[0]
    side=sum((1-(h.T*Y*K[:m,j])[0])*p[j] for j in range(m,16))
    assert sum(z)==side and side**2>delta*(1+H)
    assert old<=delta and ((old==delta)==(m==1))
    out.append([l,m,b,r2,old,delta,delta/old,side,delta*(1+H)])
with open('columns.csv','w') as f:
 writer=csv.writer(f,lineterminator='\n')
 writer.writerow('shift,marks,self,pivot2,one,all,ratio,center,rhs2'.split(','))
 writer.writerows(out)
print(len(out),'full sign and Schur tests, largest gain ratio',max(r[6] for r in out))
