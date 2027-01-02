"""Run from anywhere with python3 isotropic.py PATH_TO_dual27/filters."""
import sys
from pathlib import Path
sys.path.insert(0, str(Path(sys.argv[1]).resolve()))
from test import refine
from itertools import combinations

def pull(G,m,y=0):
    h=omega=0
    for i,(a,b) in enumerate(G):
        if not m>>i&1:
            continue
        u,v=y>>(2*i)&1,y>>(2*i+1)&1
        h ^= (1<<i)^(a&b)^(v*a)^(u*b)
        for k,(j,l) in enumerate(combinations(range(len(G)),2)):
            omega ^= (((a>>j & b>>l)^(a>>l & b>>j))&1)<<k
    return h,omega

G=[(0,0)]*4+[(6,11),(3,13),(3,13)]
for z,q in [(48,84),(84,48)]:
    assert min(z,q,z^q)>=32
    data=refine(G,z,q)
    assert data['score']==5 and data['widths']==[[16384,15,6,True]]
    print('retained',data['slices'])
for gates in [G, G[:-1]+[(3,12)]]:
    hm=dict((pull(gates,m)[0],m) for m in range(128))
    assert len(hm)==128
    print('output, preimage, weight, wedge',[(x,hm[x],hm[x].bit_count(),pull(gates,hm[x])[1]) for x in (48,84,100)])
assert pull(G,100)==(100,0)
assert pull(G[:-1]+[(3,12)],100)[1]!=0
for delta in (0,1):
    bad=seen=0
    for f in range(1<<14):
        if f>>4&1 or ((f>>10)^(f>>12))&3:
            continue
        seen+=1
        g=0
        for i,(a,b) in enumerate(G[:-1]+[(3,13^delta)]):
            u=(f>>(2*i)^(g&a).bit_count())&1
            v=(f>>(2*i+1)^(g&b).bit_count())&1
            g|=(u&v)<<i
        bad+=(g&100).bit_count()&1
    print('last mask',13^delta,'cut rows',seen,'mixed ones',bad)
    assert seen==2048 and bool(bad)==bool(delta)
