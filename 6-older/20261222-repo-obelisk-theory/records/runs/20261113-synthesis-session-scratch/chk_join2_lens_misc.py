import time
from chk_join2_lens_model import Model
from chk_join2_lens_fold import fold
m=Model(6); m.build_outside()
cc=sum(m.a[q] for q in m.core); print('core count %.6f formula %.6f'%(cc,1/3-1/(12*36)))
print('bound at gamma 12: %.4f'%(m.tau*12*cc/m.mu))
# C10: trajectories from several starts, track max U and compare to bound
for E0,s0 in [(0,0),(5,0),(20,0),(60,0),(108,1.0),(200,0.5)]:
    u=[0.0]*len(m.places)
    for q in m.core: u[q]=E0*m.a[q]
    if E0==0:
        u=[1.0*x for x in m.a]  # tiny everywhere
    sig=[s0]*6; U0=sum(u); B=max(U0,m.tau*12*cc/m.mu); Umax=U0; viol=0
    for t in range(300):
        u,sig=m.rk4(u,sig,12,0.05,20); U=sum(u); Umax=max(Umax,U)
        if U>B+1e-9: viol+=1
    print('start E0',E0,'sig0',s0,'U0 %.3f bound %.3f maxU %.4f final U %.4f violations %d'%(U0,B,Umax,sum(u),viol))
# C12d: tail ratios at rest alpha=1, gamma=12, and with Rmax=8, and at gamma=8.59
for Rmax,g in [(6,12),(6,8.59),(8,12),(10,12)]:
    mm=Model(6,Rmax=Rmax); mm.build_outside()
    E=12/mm.mu; u=[E*x for x in mm.a]; sig=[1.0]*6
    u,sig=mm.rk4(u,sig,g,0.05,int(200/0.05)); z,ok=mm.newton(sig+[u[q] for q in mm.core],gamma=g)
    uf=mm.full_from_core(z[6:]); me=mm.measures(uf,z[:6],g)
    def phi(i):
        return sum(uf[mm.idx[(i,j)]] for j in range(6))/sum(mm.a[mm.idx[(i,j)]] for j in range(6))
    print('Rmax',Rmax,'gamma',g,'phi7/phi6 %.6f phi12/phi11 %.6f'%(phi(7)/phi(6),phi(12)/phi(11)),
          'U %.5f Uc %.5f Mc %.5f Lam %.5f'%(me['U'],me['Uc'],me['Mc'],me['Lam']))
# outer-cut effect on least gain
for Rmax in [5,8]:
    mm=Model(6,Rmax=Rmax); g,c,h=fold(mm,12); print('Rmax',Rmax,'least gain alpha=1 %.5f'%g)
for a,g0 in [(4,6),(12,3)]:
    mm=Model(6,Rmax=8,alpha=a); g,c,h=fold(mm,g0); print('Rmax 8 alpha',a,'least gain %.5f'%g)
