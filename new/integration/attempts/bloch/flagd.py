from optflag import *
def fn(a,f):
 e,u=np.linalg.eigh(a)
 return (u*f(e))@u.T
exp=lambda a:fn(a,np.exp)
log=lambda a:fn(a,np.log)
r=minimize(func,W[ix],jac=True,method='BFGS',tol=1e-11)
w,v,m=objectives(un(r.x))
l0=log(w)-log(m)
l1=log(v)-T[2]@log(m)@T[2]
print('stationary',np.max(abs(l0-S@l1@S)),l0)
for seq in [(0,0,0,0),(0,0,0,1),(0,0,1,0),(0,0,1,1),(0,1,1,0),(0,1,0,1),(0,1,1,1)]:
 Ls=[f@[l0,l1][j]@f for j,f in zip(seq,T)]
 y=k(B,B)
 for it in range(500):
  a=sum(exp(log(y)+u) for u in Ls)/4
  y=a/a.trace()
 print(seq,a.trace(),np.linalg.eigvalsh(y))
