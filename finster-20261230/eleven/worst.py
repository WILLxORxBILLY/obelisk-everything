"""test of the worst-spectrum argument, with the right pairs.  sizes r1>=r2>=r3>=r4>=0, sum S.  The pair inequality (FOUR.md) says: r1 r4 and r2 r3 lie between T2 and T1; their product is Z=T1 T2.
Vh(S) = a(min(root,rho)) if S < 4 rho - zeta, else b with x = zeta/2 ; zeta = -P3 (T1-T2)/P2, either sign ; P2 >= |P3| S when P3 < 0.
Vc(S) = what bulk.c uses: the largest of a (if S < 4 rho) and b (if S >= 4 rho - max(0,zeta))."""
import numpy as np
r=np.random.default_rng(1)
def pieces(S,T1,T2,P2,P3):
    Z=T1*T2; rho=np.sqrt(T1); q=S/3
    for _ in range(80): q=np.maximum(q-(3*q+Z/q**3-S)/np.maximum(3-3*Z/q**4,1e-3),S/4)
    R=np.minimum(q,rho); a=P2*(2*R*S-3*R*R+Z/R**2)+P3*(R*R*S-2*R**3+2*Z/R); z=-P3*(T1-T2)/P2; b=P2*(S*S/4+T1+T2)+P3*(T1+T2)*S/2+P3**2*(T1-T2)**2/(4*P2); return a,b,z,q,rho
n=4_000_000; l=np.sort(r.random((n,4))**r.choice([.3,1,3],(n,1)),1)[:,::-1]
for a,b,p in ((1,2,.25),(0,3,.03),(0,1,.1),(2,3,.1)): m=r.random(n)<p; g=np.sqrt(l[:,a]*l[:,b]); l[m,a]=g[m]; l[m,b]=g[m]; l=np.sort(l,1)[:,::-1]
S=l.sum(1); Z=l.prod(1); A,B=l[:,0]*l[:,3],l[:,1]*l[:,2]; T1=np.maximum(A,B)*(1+r.choice([0,0,.05,.5,3],n)*r.random(n)); T2=Z/T1; P3=r.normal(size=n)*r.choice([.1,1,5],n); P2=np.where(P3<0,np.abs(P3)*S*(1+r.choice([1e-6,.05,1,10],n)*r.random(n)),r.random(n)*r.choice([.01,1,5],n))+1e-9
e2=(S*S-(l*l).sum(1))/2; e3=l[:,0]*l[:,1]*(l[:,2]+l[:,3])+l[:,2]*l[:,3]*(l[:,0]+l[:,1]); F=P2*e2+P3*e3; a,b,z,q,rho=pieces(S,T1,T2,P2,P3); sc=P2*S*S+np.abs(P3)*S**3
Vh=np.where(S>=4*rho-z,b,a); m=(S>=4*rho-z)&(S<2*rho); Vh=np.where(m,a,Vh); Vc=np.maximum(np.where(S<4*rho,a,-np.inf),np.where(S>=4*rho-np.maximum(0,z),b,-np.inf))
nob=P2*(S*S/4+T1+T2)+P3*(T1+T2)*S/2; w=np.where((P3>0)&(S>=4*rho),nob,Vc)
print('sizes tested',n,'| exact form: least (bound-value) %.1e'%((Vh-F)/sc).min(),'| as in bulk.c: %.1e'%((Vc-F)/sc).min(),'| cases b:',(S>=4*rho-z).sum()); print('the first, wrong text of ELEVEN.md (no P3^2 term for P3 > 0): least %.1e, violated in %d cases'%(((w-F)/sc).min(),((w-F)/sc<-1e-9).sum()))
