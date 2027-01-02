import subprocess,numpy as np,sys
P=[float(x) for x in sys.argv[1].split(',')]; kf=sys.argv[2]; S=float(sys.argv[3])
mus=np.r_[0,np.geomspace(.1,60,34)]; nus=np.r_[0,np.linspace(.05,1.6,32)]
for h in [float(x) for x in sys.argv[4].split(',')]:
  for tau in (min(1,(1+P[0]*P[3]+h*1.5)/(S-h)),.95,.85):
    L=[P+[S,h,tau,m,0.,0,.5,0,n,0] for m in mus for n in nus]; o=np.array(subprocess.run(['./bulk',kf,'P'],input='\n'.join(' '.join('%.17g'%x for x in v) for v in L),capture_output=True,text=True).stdout.split(),float).reshape(len(mus),len(nus)); o=np.where(o>700,-9,o); k=np.unravel_index(o.argmax(),o.shape); print('h %.4f tau %.4f'%(h,tau),'best %.5f at mu %.2f nu %.2f | nu=0: %.5f | mu=0: %.5f'%(o[k],mus[k[0]],nus[k[1]],o[:,0].max(),o[0].max()))
