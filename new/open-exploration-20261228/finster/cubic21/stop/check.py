"""Full products for the original and explicitly raised targets."""
import csv,itertools,math
import sympy as s
assert __debug__
Q=s.Rational
V=[v for v in itertools.product([-1,1],repeat=5) if math.prod(v)==1]
def cost(v,w):
 z=1+Q(sum(x*y for x,y in zip(v,w)),2)
 return Q(4,49)*(Q(63,200)+max(0,z*z-Q(9,4))-Q(47,50))
D=s.Matrix([[cost(v,w) for w in V] for v in V])
def save(file,header,rows):
 with open(file+'.csv','w') as f:
    w=csv.writer(f,lineterminator='\n');w.writerow(header.split());w.writerows(rows)
out=[]
for j in range(5,41):
 e=Q(1,2**j); c=-Q(40,49)*e;G=D-c*s.ones(16)
 Y=G.inv()
 p=s.ones(16,1);a=G[:15,:15];p[:15,0]=-a.inv()*G[:15,15];p=p/sum(p)
 r2=1/Y[15,15]
 assert min(p)>0 and min(G.eigenvals())>0
 assert G*p==s.eye(16)[:,15]*p[-1]*r2
 price=(p.T*D*p)[0];rel=(price-c)/r2
 assert price>0 and rel==p[-1]**2
 assert p[-1]*r2-(G*p)[-1]==0
 out.append([j,e,c,r2,price,rel,15+int(1/rel)])
save('false','power epsilon target pivot2 price relative last',out)
assert out[13][-1]==270 and max(z[-1] for z in out)==270
print(len(out),'original D controls, last allowance at 2^-18',out[13][-1])
out=[]
for j in (1,4,8,12,16):
 K=D-Q(j,16*24)*Q(4,49)*s.ones(16)
 R=-K.inv()
 for m in range(1,14):
    t=16-m; X=K[:m,:m];C=K[:m,m:];B=X.inv()
    Y=K[m:,m:]-C.T*B*C
    i=m-1;a=1/sum(R[:,i]);p=a*R[:,i];b=p[i]
    d=a*b+a*a*B[i,i]
    z=p[m:,0];L=sum(z)**2*Y[0,0]
    assert (z.T*Y*z)[0]==-d and L>=t*(t-2)*d and (L==t*(t-2)*d)==(j==16)
    assert Y==s.eye(t)*Q(40,49)+Y[0,1]*s.ones(t)
    for n in range(1,t):
        # All N-subsets are isometric, so the expectation equals this entry.
        q=s.ones(n,1)*sum(z)/n
        v=(q.T*Y[:n,:n]*q)[0]; eta=Q(t-n,n*(t-1))
        assert v==-d+eta*(L+d) and v>=0
        u=p.copy();u[m:,0]=s.zeros(t,1);u[m:m+n,0]=q
        assert (u.T*K*u)[0]-v==a*a*B[i,i]
        out.append([j,m,t,n,eta,L,d,v])
save('levels','shift marks partners retained eta lambda2 delta energy',out)
print(len(out),'Schur prices with exact covariance loss,',sum(z[-1]==0 for z in out),'zero energies')
