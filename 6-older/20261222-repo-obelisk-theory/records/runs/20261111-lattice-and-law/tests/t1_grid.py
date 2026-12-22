# Cheapest test, AGENDA 4: does a regular grid fit the region between the cone surface and the
# upright edge one unit from the axis? Synthetic, exact arithmetic. No data.
from fractions import Fraction as F
import math
def halfplane(N):
    # grid in (separation from axis r, height h), spacing 1/N; heights below 1
    pts=[(F(i,N),F(j,N)) for i in range(N+1) for j in range(N) if F(i,N)+F(j,N)>=1]
    surf=[p for p in pts if p[0]+p[1]==1]
    wall=[p for p in pts if p[0]==1]
    return len(pts),len(surf),len(wall)
def cart(N):
    # Cartesian grid in (x,y,h), spacing 1/N
    inreg=0; onsurf=0; onwall=0; cut_surf=0; cut_wall=0
    for j in range(N):
        h=F(j,N); rs=(1-h)**2
        for a in range(-N,N+1):
            for b in range(-N,N+1):
                r2=F(a*a+b*b,N*N)
                if rs<=r2<=1:
                    inreg+=1
                    if r2==rs: onsurf+=1
                    if r2==1: onwall+=1
                    # is a grid neighbour (in x or y) across the surface / wall, at a non-grid crossing?
                    for da,db in((1,0),(-1,0),(0,1),(0,-1)):
                        r2n=F((a+da)**2+(b+db)**2,N*N)
                        if r2n<rs and r2!=rs: cut_surf+=1; break
                    for da,db in((1,0),(-1,0),(0,1),(0,-1)):
                        r2n=F((a+da)**2+(b+db)**2,N*N)
                        if r2n>1 and r2!=1: cut_wall+=1; break
    return inreg,onsurf,onwall,cut_surf,cut_wall
for N in (4,8,16):
    print("N",N,"half-plane (r,h): places, on surface, on outer edge:",halfplane(N))
for N in (4,8,16):
    print("N",N,"Cartesian (x,y,h): places, exactly on surface, exactly on edge, next to surface but not on it, next to edge but not on it:",cart(N))
