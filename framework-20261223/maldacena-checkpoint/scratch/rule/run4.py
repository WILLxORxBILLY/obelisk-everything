import sat3, sys
from sat3 import *
c=('u','v'); two=[(('u','v'),1),(('v','u'),1)]; g=['u','v','w']; L=['u','v',c,'w']; base=[(a,b) for a in L for b in L]; C=[d for d in base if d!=c]; deep=base+[(d,a) for d in C for a in L]+[(a,d) for d in C for a in L]
which=sys.argv[1]
if which=="w1":
    sat3.SUM=1; f=two+[(('u','w'),0),(('v','w'),0),((c,'w'),1)]; r=least(g,[c],f,base,3,40,True); print("u,v silent to w, c not:",r)
    if not r: print("  deeper",least(g,[c],f,deep,2,60,True))
if which=="w2":
    sat3.SUM=1; f=two+[(('w','u'),0),(('w','v'),0),(('w',c),1)]; r=least(g,[c],f,base,3,40,True); print("w silent to u,v, not to c:",r)
    if not r: print("  deeper",least(g,[c],f,deep,2,60,True))
if which in("o1","o2"):
    sat3.SUM=2; f=two+([(('w','u'),1),(('u','w'),0)] if which=="o1" else [(('w','u'),0),(('u','w'),1)]); r=least(g,[],f,base,3,40,True); print("one way between w and u",which,r)
    if not r: print("  deeper",least(g,[],f,deep,3,60))
if which=="far":
    sat3.SUM=2; it=['u','v','x','y']; f=two+[(('y','x'),1),(('x','y'),0)]; L=it; f+= [((a,b),0) for a in ('u','v') for b in ('x','y')]+[((b,a),0) for a in ('u','v') for b in ('x','y')]; z=('y','x'); B=[(a,b) for a in it+[z,c] for b in it+[z,c]]; print("a one-way pair with nothing between it and u,v:",least(it,[z],f,B,3,60,True))
