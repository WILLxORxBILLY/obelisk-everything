"""test of the worst-spectrum argument. l1>=l2>=l3>=l4>=0, sum S, product Z=T1 T2, l1 l2 <= T1 (T1>=T2), P2 >= |P3| S.
Vh(S) = a(min(root,rho)) unless S>=2 rho and S+zeta>=4 rho ; then b, with x = max(0,zeta/2), zeta = -P3 (T1-T2)/P2."""
import numpy as np
r=np.random.default_rng(1)
def Vh(S,T1,T2,P2,P3):
    Z=T1*T2; rho=np.sqrt(T1); q=S/3
    for _ in range(80): q=np.maximum(q-(3*q+Z/q**3-S)/np.maximum(3-3*Z/q**4,1e-3).clip(1e-3),S/4)
    root=q; R=np.minimum(root,rho); a=P2*(2*R*S-3*R*R+Z/R**2)+P3*(R*R*S-2*R**3+2*Z/R); z=-P3*(T1-T2)/P2; x=np.maximum(0,z/2); b=P2*(S*S/4-x*x+T1+T2)+P3*((T1+T2)*S/2-x*(T1-T2)); isb=(S>=2*rho)&(S+z>=4*rho); return np.where(isb,b,a),isb,root,rho
n=4_000_000; l=np.sort(r.random((n,4))**r.choice([.3,1,3],(n,1)),1)[:,::-1]; eq=r.random(n)<.3; l[eq,1]=l[eq,0]; eq=r.random(n)<.15; l[eq,2]=l[eq,1]; l=np.sort(l,1)[:,::-1]
S=l.sum(1); Z=l.prod(1); t=l[:,0]*l[:,1]; T1=t*(1+r.choice([0,0,.05,.5,3],n)*r.random(n)); T2=Z/T1; P3=r.normal(size=n)*r.choice([.1,1,5],n); P2=np.abs(P3)*S*(1+r.choice([1e-6,.05,1,10],n)*r.random(n))+1e-9
e2=(S*S-(l*l).sum(1))/2; e3=l[:,0]*l[:,1]*(l[:,2]+l[:,3])+l[:,2]*l[:,3]*(l[:,0]+l[:,1]); F=P2*e2+P3*e3; v,isb,root,rho=Vh(S,T1,T2,P2,P3); d=(v-F)/(P2*S*S); print('spectra',n,'free-top-pair cases',isb.sum(),' least (bound - value), relative: %.1e'%d.min()); print('in those cases root >= rho always:',bool((root[isb]>=rho[isb]*(1-1e-7)).all()),' least S/rho %.4f (2+sqrt3 = 3.7321)'%(S[isb]/rho[isb]).min())
# continuity in S along a path with P2 changing linearly in S (as in the kernel)
m=20000; T1=r.random(m)**2; T2=T1*r.random(m)**2; S0=4*(T1*T2)**.25; p0=r.uniform(.2,4,m); p1=r.normal(size=m)*2; P3=r.normal(size=m); g=np.linspace(0,1,4001); jump=0; start=0; used=0
for k in range(0,m,10):
    s=S0[k]+(1.5*4*T1[k]**.5-S0[k]+1)*g; P2=p0[k]+p1[k]*s; ok=P2>=abs(P3[k])*s+1e-3; c=np.argmin(ok) if not ok.all() else len(s)
    if c<100: continue
    s=s[:c]; v,_,_,_=Vh(s,T1[k]*np.ones(c),T2[k]*np.ones(c),P2[:c],P3[k]*np.ones(c)); used+=1; h=s[1]-s[0]; w=np.abs(np.diff(v)); jump=max(jump,(w[1:]/np.maximum(np.median(w),h)).max()); rr=S0[k]/4; start=max(start,abs(v[0]-(6*P2[0]*rr**2+4*P3[k]*rr**3)))
print('paths',used,' largest step / typical step %.1f'%jump,' value at S = 4 sqrt D minus the all-equal value: %.1e'%start)
