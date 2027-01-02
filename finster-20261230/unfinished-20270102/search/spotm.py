import sys; pk=sys.argv[1]; pt0=[float(x) for x in sys.argv[2].split(',')]; sg=float(sys.argv[3]); sys.argv=['x']; from full9m import *
P=pickle.load(open(pk,'rb')); S=Sys(P['desc'],False); r=np.random.default_rng(2); z=P['z']; w,m,d,w2,m2,d2,s=pt0; xi=lambda w,m,d:(1-w*w)/2-d*d+w*d-2*m
q=np.array([w,xi(w,m,d),d,w2,xi(w2,m2,d2),d2,s])[None]+r.normal(size=(6000,7))*np.array([.01,.01,.02,.01,.01,.02,.02])*r.random((6000,1))
def pack(q):
    A=clip(np.abs(q[:,0]),q[:,1],q[:,2]); B=clip(np.abs(q[:,3]),q[:,4],q[:,5]); lo=4*(A['m1']*B['m1']*A['m2']*B['m2'])**.25; hi=np.sqrt((1+A['w']**2)*(1+B['w']**2)); n=len(q); return np.c_[np.full(n,sg),A['w'],B['w'],A['xi'],B['xi'],A['dl'],B['dl'],np.clip(q[:,6],lo,hi),np.zeros(n)]
def sl(X):
    n=len(X); D=pt(np.r_[X[:,1],X[:,2]],np.r_[X[:,3],X[:,4]],np.r_[X[:,5],X[:,6]]); i=np.arange(n); j=i+n; c=S.forms(z,D,i,j); return forced(c,D,i,j,X[:,7:8],sg)[3][:,0]
X=pack(q); v=sl(X); k=np.argsort(v)[:300]; X,v=X[k],v[k]
for t in range(35):
    Y=pack(np.c_[X[:,1],X[:,3],X[:,5],X[:,2],X[:,4],X[:,6],X[:,7]]+.02*.8**t*r.normal(size=(len(X),7))); y=sl(Y); g=y<v; X[g],v[g]=Y[g],y[g]
o=v.argmin(); print('least slack %.3e'%v[o],X[o,1:8].round(4)); np.savetxt('spot.txt',X[np.argsort(v)[:60]])
