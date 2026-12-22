import numpy as np
from overlap import spectrum_full
from surfaceG import surf_eigs
np.set_printoptions(precision=5,suppress=True)
# consistency with the full place-lattice computation
for kd in ['uniform','area','atten','footprint','ringplace']:
    v1,_,_,_,_,_=spectrum_full(23,kd); v2,_,_,_=surf_eigs(23,kd)
    assert np.allclose(v1[:3],v2[:3]), kd
print("closed-form surface G agrees with full 276-place eigenproblem at N=23 for all five weightings")
def signchanges(p):
    s=np.sign(p[np.abs(p)>1e-12*np.abs(p).max()]); return int(np.sum(s[1:]!=s[:-1]))
Ns=[10,23,50,100,200,400,800,1600]
for kd in ['uniform','area','atten','footprint','ringplace']:
    print(f"\n== weighting: {kd} ==")
    print("   N   places    N^-2*lam1    lam2/lam1   lam3/lam1  nodes(p1,p2,p3)  centre(p1)  node(p2)")
    for N in Ns:
        v,phi,G,w=surf_eigs(N,kd)
        t=(np.arange(N)+0.5)/N
        p1=phi[:,0]*np.sign(phi[:,0].sum()); p2=phi[:,1]
        centre=np.sum(t*p1*w)/np.sum(p1*w)
        k=np.where(np.sign(p2[1:])!=np.sign(p2[:-1]))[0]
        node=t[k[0]]+ (t[k[0]+1]-t[k[0]])*p2[k[0]]/(p2[k[0]]-p2[k[0]+1]) if len(k) else np.nan
        print(f"{N:5d} {N*(N+1)//2:8d}  {v[0]/N**2:.6f}  {v[1]/v[0]:.6f}  {v[2]/v[0]:.6f}   {signchanges(p1)},{signchanges(p2)},{signchanges(phi[:,2])}       {centre:.4f}    {node:.4f}")
# exact lattice formula for the uniform weighting
print("\nuniform, exact formula lam_n=(N+1)/(4N sin^2(n pi/(2N+2))), ratio=1/(4cos^2(pi/(2N+2))):")
for N in Ns:
    l=lambda n:(N+1)/(4*N*np.sin(n*np.pi/(2*N+2))**2)
    v,_,_,_=surf_eigs(N,'uniform')
    print(f"N={N:5d} formula lam1={l(1):.6f} computed={v[0]:.6f}  ratio formula={1/(4*np.cos(np.pi/(2*N+2))**2):.6f} computed={v[1]/v[0]:.6f}")
print("continuum: lam1/N^2 -> 1/pi^2 =",1/np.pi**2," ratio -> 0.25")
