"""Holdom's way out: keep only the full energy H in the family (and detectors that commute with an exact ghost parity).
Safe if and only if the energies are real.  Then: may a detector for the size phi be added?"""
from worlds import *
R=sp.Rational; p,q,h=sp.symbols('p q h')
def H_of(N,p0,q0,h0,z,g):
    G,gens=sector(N,p0,q0,h0,z); Gf,H0,x,keep=fock(N,3,(1,-1,1),4); P=(x[0]-x[1])/np.sqrt(2); r=np.ix_(keep,keep); return G,gens[0]+g*gens[1],P[r]
W=[('q=0  (Turok)',1,0,0,0),('q=+3 (repulsive)',1,1,1,-1),('q=-1 (attractive)',1,-1,1,1),('q=-0.5 (attractive)',1,-R(3,4),1,R(3,4)),('q=-3 (attractive)',1,-2,1,2)]
print('world                 coupling  largest imaginary energy  N=2..6            family {H, 5 powers}   {H, phi}')
for nm,p0,q0,h0,z in W:
    for g in (.05,.3,1.):
        im=[]
        for N in (2,3,4,5,6):
            G,H,P=H_of(N,p0,q0,h0,z,g); im.append(abs(np.linalg.eigvals(H).imag).max())
        G,H,P=H_of(3,p0,q0,h0,z,g); a=lowest(G,[H],5)[0]; b=lowest(G,[H,P],4)[0]
        print('%-20s  %-5s    %s    %+.0e    %+.1e'%(nm,g,' '.join('%.0e'%x for x in im),a,b))
