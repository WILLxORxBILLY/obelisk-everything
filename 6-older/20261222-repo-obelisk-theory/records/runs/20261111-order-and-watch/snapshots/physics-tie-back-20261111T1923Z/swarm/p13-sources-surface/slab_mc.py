"""Monte Carlo slab, thickness d, index matched (no Fresnel), normal collimated incidence,
isotropic scattering. Coefficients mu_a (removal) and mu_s (redistribution), mu_t=mu_a+mu_s.
Measured per photon: collimated (unscattered) transmission Tc, total diffuse transmission Td,
total reflection R, absorption A. Checks: Tc = exp(-mu_t d) (Beer-Lambert for the ballistic
part, whatever splits mu_t); R + Td + Tc + A = 1 exactly; and two media with the SAME mu_t
(pure removal vs pure redistribution) give the same Tc but different R, Td, A.
"""
import numpy as np
rng=np.random.default_rng(7)
def run(mua,mus,d,N=200000):
    mut=mua+mus; z=np.zeros(N); mz=np.ones(N); alive=np.ones(N,bool); scattered=np.zeros(N,bool)
    Tc=Td=R=A=0
    while alive.any():
        i=np.where(alive)[0]
        s=rng.exponential(1/mut,i.size); zn=z[i]+mz[i]*s
        out_t=zn>=d; out_r=zn<=0; inside=~(out_t|out_r)
        Tc+=np.sum(out_t & ~scattered[i]); Td+=np.sum(out_t & scattered[i]); R+=np.sum(out_r)
        alive[i[out_t|out_r]]=False
        j=i[inside]; z[j]=zn[inside]
        absorbed=rng.random(j.size)<mua/mut
        A+=absorbed.sum(); alive[j[absorbed]]=False
        k=j[~absorbed]; mz[k]=rng.uniform(-1,1,k.size); scattered[k]=True
    return Tc/N,Td/N,R/N,A/N
d=1.0
print("case            mu_a mu_s |  Tc      exp(-mut d) |  Td     R      A     | sum")
for name,mua,mus in [("pure removal",2.0,0.0),("pure scattering",0.0,2.0),("mixed",1.0,1.0),
                     ("mixed thicker mus",0.2,5.0)]:
    Tc,Td,R,A=run(mua,mus,d)
    print(f"{name:16s} {mua:4.1f} {mus:4.1f} | {Tc:.4f}  {np.exp(-(mua+mus)*d):.4f}     | {Td:.4f} {R:.4f} {A:.4f} | {Tc+Td+R+A:.4f}")
# conserved-total test: scattering only, vary thickness: total out (R+T) stays 1, Tc falls
print("pure scattering, mu_s=2, vary d: (d, Tc, Td+R, R)")
for dd in [0.5,1,2,4,8]:
    Tc,Td,R,A=run(0.0,2.0,dd,100000); print(f"  d={dd}: Tc={Tc:.4f} total out={Tc+Td+R:.4f} R={R:.4f} Td={Td:.4f}")
