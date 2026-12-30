from optflag import *
from scipy.optimize import minimize
def solve(x,mu,details=False):
 w,v=(un(x[:10]),un(x[10:]))
 m=(w+T[1]@w@T[1]+T[2]@v@T[2]+T[3]@v@T[3])/4
 c=P/2-w-S@v@S
 b=sum(f@c@f for f in T)/4
 E,U=np.linalg.eigh(np.array([w,v,c,m,b]))
 if E.min()<=0:return 1000.,0*x
 L=np.log(E)
 g=(U*L[:,None,:])@U.transpose((0,2,1))
 f=(L*E).sum(axis=1)
 val=1+2*(f[:3].sum()-2*f[3]-f[4])/np.log(2)
 if details:
  print(val,E)
  return w,v,c,m,b
 penalty=-mu*L[:3].sum()
 g[:3]-=mu*(U[:3]/E[:3,None,:])@U[:3].transpose((0,2,1))
 d=g[2]-g[4]
 grad=np.hstack([((r-o)*(2-np.eye(4)))[ix] for r,o in [(g[0]-g[3],d),(g[1]-T[2]@g[3]@T[2],S@d@S)]])
 return val+2*penalty/np.log(2),grad*2/np.log(2)
def optim():
 x=np.r_[W[ix],V[ix]]*.9
 for mu in 10.**np.arange(-3,-14,-1):
  r=minimize(solve,x,args=(mu,),jac=True,method='BFGS',options={'gtol':1e-10,'maxiter':3000})
  print(mu,r.fun,r.nit,np.linalg.norm(r.jac))
  x=r.x
 return x
if __name__=='__main__':
 x=optim()
 print(solve(x,0,True)[:3])
 print([round(u*1e13) for u in x])
 np.save('wv',x)
