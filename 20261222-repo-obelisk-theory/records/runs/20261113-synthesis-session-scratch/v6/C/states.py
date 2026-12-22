import sys, math, json
sys.path.insert(0,'.')
from j1 import *
from fold import branch
def states(mod, gam):
    n=mod.n
    Ps=[n*200*0.85**k for k in range(90)]
    br=branch(mod,Ps,30.0)
    res={}
    for k in range(len(br)-1):
        (P1,g1,s1),(P2,g2,s2)=br[k],br[k+1]
        if (g1-gam)*(g2-gam)<=0:
            # solve at fixed gamma from interpolated start
            w=(gam-g1)/(g2-g1) if g2!=g1 else .5
            s0=[a*(1-w)+b*w for a,b in zip(s1,s2)]
            s=solve_fixed_gamma(mod,gam,s0)
            R,J,S=mod.residual_jac(s,gam)
            m=measures(mod,s,gam)
            res.setdefault('list',[]).append((sum(s),max(abs(r) for r in R),m,s))
    return res
if __name__=='__main__':
    n=int(sys.argv[1]); Rmax=float(sys.argv[2]); gam=float(sys.argv[3])
    mod=Model(n,Rmax)
    r=states(mod,gam)
    for P,res,m,s in sorted(r['list'],key=lambda t:t[0]):
        print('n',n,'Rmax',Rmax,'gam',gam,'sum_s %.6g resid %.2e'%(P,res),' '.join('%s=%.8g'%(k,m[k]) for k in ['U','Uc','M','Mc','Lam_t','made','budget_made','Lam_m','budget_Lam']))
        json.dump(dict(u=m['u'],s=s),open('state_n%d_R%g_g%g_%s.json'%(n,Rmax,gam,'lo' if P<5*n else 'hi'),'w'))
