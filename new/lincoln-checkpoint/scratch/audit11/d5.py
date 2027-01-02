from lib import *
F=FAMS['full3']; rng=np.random.default_rng(3); H=np.pi/180
# exact statements for one pair: A=cos/2, start ~ (cos a - cos b cos c), start>=0 iff the three tangents obey the triangle inequality, order is reversed
bad=0; inside=0; tot=0; rev=0
for _ in range(20000):
    a=rng.dirichlet([1,1,1])*np.pi; c=np.cos(a); A=c/2; x=A-F.M(A); t=np.tan(a); ok=(c>0).all() and (x>=0).all(); cond=(c>0).all() and (t.sum()-2*t>=0).all(); tot+=1; bad+=ok!=cond; inside+=ok
    if ok: rev+= (np.argsort(x)==np.argsort(-a)).all()
print('triangles tried',tot,'| start>=0 but tangent rule not, or the other way round:',bad,'| triangles that come from a start:',inside,'acute ones:',round(tot/4),'| order of shares exactly reversed:',rev==inside)
w=0
for _ in range(300):
    x0=np.floor(np.exp(rng.uniform(0,9,3)))*(rng.random(3)<.85)
    if (x0>0).sum()<2: continue
    z,A,v=F.solve(x0); a,b,c=v; cos=np.array([(b*b+c*c-a*a)/(2*b*c),(a*a+c*c-b*b)/(2*a*c),(a*a+b*b-c*c)/(2*a*b)]); w=max(w,abs(2*A-cos).max()); assert (cos>0).all()
    back=cos-np.array([cos[1]*cos[2],cos[0]*cos[2],cos[0]*cos[1]]); w=max(w,abs(back/back.sum()-x0/x0.sum()).max())
print('300 whole-number starts, up to 8000 to 1: worst error of cosines and of the start read back',w)
# the claimed bounds: every amount at z_c is at most 1/2; z_c <= 1/(2 max x0)
for k in ('full15','edges5','quad28'):
    G=FAMS[k]; m=0
    for _ in range(40):
        x0=np.exp(rng.normal(size=G.n)*2); z,A,v=G.solve(x0); m=max(m,A.max()); assert z*x0.max()<=.5
    print(k,'largest amount at z_c over 40 starts',m)
# real solutions beyond z_c, if negative amounts are allowed: start (1,1,1), z=1
A=np.array([1.5,-.5,-.5]); print('start 1,1,1 at z=1: a finite solution with negative amounts',A,'residual',A-1-F.M(A))
