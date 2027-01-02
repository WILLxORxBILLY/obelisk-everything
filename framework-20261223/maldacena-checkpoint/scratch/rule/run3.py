from sat2 import *
c=('u','v'); two=[(('u','v'),1),(('v','u'),1)]; L1=['u','v',c]; C2=[(a,b) for a in L1 for b in L1]; C3=[d for d in C2 if d!=c]; deep=C2+[(d,a) for d in C3 for a in L1]+[(a,d) for d in C3 for a in L1]
print("sanity:",check(['u','v'],[c],two)); 
for nm,f in (("u silent to c",[(('u',c),0)]),("v silent to c",[(('v',c),0)])):
    r=least(['u','v'],[c],two+f,C2,3,25,True); print(nm,r)
    if not r: print("  deeper",least(['u','v'],[c],two+f,deep,3,40))
# w silent to both makers but other to c, and the other way; w other to both and other to c
g=['u','v','w']; C=[c,(c,'w'),('w',c)]; base=[(a,b) for a in ('u','v',c,'w') for b in ('u','v',c,'w')]
for nm,f in (("w silent to u,v both ways, c other to w",[(('u','w'),0),(('v','w'),0),((c,'w'),1)]),("one way: w other to u, u not to w",[(('w','u'),1),(('u','w'),0)]),("one way: u other to w, w not to u",[(('w','u'),0),(('u','w'),1)])):
    print(nm,least(g,[c],two+f,base,3,25))
print("a one-way pair anywhere, y to x, with x,y,u,v:"); 
