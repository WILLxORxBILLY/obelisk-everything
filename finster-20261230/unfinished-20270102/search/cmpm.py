import sys; pk,fn=sys.argv[1:3]; sys.argv=['x']; from full9m import *; import full9m as F
P=pickle.load(open(pk,'rb')); S=Sys(P['desc'],False); z=P['zb'] if 'zb' in P else P['z']; r=np.random.default_rng(0)
for l in open(fn):
    a=[float(x) for x in l.split()]; 
    if len(a)!=10: continue
    w,m,d,w2,m2,d2,s=a[1:8]; n=6000; h=.006; q=lambda c:c+h*r.normal(size=n)*(np.arange(n)>0); xi=lambda w,m,d:(1-w*w)/2-d*d+w*d-2*m
    W,M,D_,W2_,M2,D2=q(w),q(m),q(d),q(w2),q(m2),q(d2); A=clip(W,xi(W,M,D_),D_); B=clip(W2_,xi(W2_,M2,D2),D2); D=pt(np.r_[A['w'],B['w']],np.r_[A['xi'],B['xi']],np.r_[A['dl'],B['dl']]); i=np.arange(n); j=i+n; hi=np.sqrt((1+A['w']**2)*(1+B['w']**2)); q4=4*(A['m1']*A['m2']*B['m1']*B['m2'])**.25; S_=np.clip(s+.01*r.normal(size=n),q4,hi); c=S.forms(z,D,i,j); t4,cut,ta=trule(c,D,i,j,S_)
    o=forced0(c,D,i,j,S_[:,None],1)[3][:,0]; o2=forced0(c,D,i,j,S_[:,None],-1)[3][:,0]; a=t4.argmin(); print('pair',int(a_[9]) if False else int(l.split()[9]),'true slack: least nearby %.5f at the centre %.5f'%(t4.min(),t4[0]),'| plain poles at that point: %+.5f %+.5f'%(o[a],o2[a]),'t/S %+.2f 4rtD/S %.3f rho/S %.3f'%(ta[a],q4[a]/S_[a],(A['m1'][a]*B['m1'][a])**.5/S_[a]),'R %.3f'%c['R'][a])
