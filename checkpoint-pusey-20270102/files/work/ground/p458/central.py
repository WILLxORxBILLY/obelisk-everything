# Does asking a thing that is silent to everything change later odds? Two who share a start, B after a round with two alike; h is a word on a pair of its own that nothing else touches (a name, silent to all that is asked). A third asks h by the two acts of step 438.
import sys; sys.dont_write_bytecode=True; sys.path.insert(0,'.')
import itertools, EachWithEachScan as E
W,mul=E.W,E.mul; m=(0,0,-1); h=W(Pb='Z'); w=W(B='J')                # Pb holds X, so Z there is a name; no question below touches Pb
def told(f,h): q=W(Pa='J'); y=mul(mul(q,h),W(Ra='Z')); g=f+[mul(mul(m,y),x) for x in f]; return g+[mul(mul(m,q),x) for x in g]
lists=[[E.one],[E.one,w],[E.one,w,w],[E.one,w,h],[E.one,w,w,mul(h,w)],[E.one,h]]; ask=[W(A=a,B=b) for a in 'IXZJ' for b in 'IXZJ' if (a=='J')==(b=='J')]
bad=n=0; both=set()
for f in lists:
    g=told(f,h); d,e=E.pairs(f,E.one),E.pairs(g,E.one)
    for t in ask: n+=1; bad+=E.pairs(f,t)*e!=E.pairs(g,t)*d
    both.add((E.pairs(f,h),d,E.pairs(g,mul(h,W(Pa='X'))),e))        # h alone before; h with the record after
print('questions',n,'; odds changed by asking h in',bad); print('h alone before (pairs, of), and h beside its record after (pairs, of):',sorted(both))
