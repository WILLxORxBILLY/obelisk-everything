import sat3, sys
from sat3 import *
c=('u','v'); two=[(('u','v'),1),(('v','u'),1)]; g=['u','v','w']; L=['u','v',c,'w']; base=[(a,b) for a in L for b in L]; which=sys.argv[1]; sat3.SUM=3
if which in("o1","o2"):
    f=two+([(('w','u'),1),(('u','w'),0)] if which=="o1" else [(('w','u'),0),(('u','w'),1)]); r=least(g,[],f,base,3,30,True); print(which,r)
    if not r:
        e=('w','u') if which=="o1" else ('u','w'); L2=L+[e]; print("  deeper",least(g,[e],f,[(a,b) for a in L2 for b in L2]+[((e,a),b) for a in L for b in L2]+[(b,(e,a)) for a in L for b in L2],3,70))
if which=="far":
    it=['u','v','x','y']; f=two+[(('y','x'),1),(('x','y'),0)]+[((a,b),"same") for a in ('u','v') for b in ('x','y')]; z=('y','x'); L3=it+[z,c]; B=[(a,b) for a in L3 for b in L3]; r=least(it,[z],f,B,2,50,True); print("far",r)
    if not r: print("  deeper",least(it,[z],f,B,3,55))
if which=="far1":
    it=['u','v','x','y']; z=('y','x')
    for bits in itertools.product((0,1),repeat=4):
        f=two+[(('y','x'),1),(('x','y'),0)]
        for (a,b),q in zip((('u','x'),('u','y'),('v','x'),('v','y')),bits): f+=[((a,b),q),((b,a),q)]
        L3=it+[z,c]; B=[(a,b) for a in L3 for b in L3]; print("ux uy vx vy",bits,least(it,[z],f,B,2,7),flush=True)
