from small2 import *
import small2
x=np.load('small.npz')['x']
print(np.diag(np.array(TT)[:,::4,::4][2]),np.diag(np.array(TT)[:,::4,::4][1]))
for t in TT:print(np.round(t.reshape(4,4,4,4)[:,0].sum(axis=2),5))
for i in range(15):
 M,A,_,_,v,w,u,l=fun(x,0,True)
 H=v@u@v.T
 G=w@l@w.T
 O=small2.O
 for j,h in [(0,v),(8,w)]:
  h=np.linalg.qr(h)[0]
  O[:,j:j+8]=min((h@np.linalg.qr(rng.normal(size=(8,8)))[0] for _ in range(32)),key=lambda u:np.linalg.norm(solver(u)))
 x=np.r_[np.zeros(64),(O[:,:n].T@H@O[:,:n])[idx],(O[:,n:].T@G@O[:,n:])[idx]]
 scale=np.r_[np.ones(64),np.full(72,.05)]
 def objective(x):
  y,g=fun(x*scale)
  return y,g*scale
 res=minimize(objective,x/scale,jac=True,method="BFGS",tol=1e-11,options={"maxiter":450})
 x=res.x*scale
 print(i,res.nit,res.fun,np.linalg.norm(res.jac),np.linalg.norm(x[:64]),flush=True)
 np.savez("iter%d"%i,x=x,O=O,Y=Y)
 if res.nit<100:break
