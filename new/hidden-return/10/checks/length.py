from period import at_length,promised
from verify import F,save,signs,read
from decide import radial
x=[F(-1,5)]*9+[F(1,5)]
out={}
for n in range(1,5):
    r=at_length(x,n)
    assert ('plans' in r)==(n==4)
    out[n]=r
sparse=[0,None,None,None,None,None,0,None,None,None]
assert promised(sparse,1)['status']=='yes'
assert promised([1,-1,1]+[None]*7,1)['status']=='no under the supplied margin promise'
for v,d in read('limits')['rays'].items():
    assert radial([F(d['lo'])*s for s in signs(v)])['status']=='yes'
    if d['hi']!='1':
        assert radial([(1+F(d['hi']))/2*s for s in signs(v)])['status']=='no'
save('lengths',out)
print('All 96 representative lower plans and every nontrivial upper tested, cube corner first at 4, both margin decisions')
from decide import solve
for key in ['full','target']:
    v=read('fifth')[key]
    assert solve(v)['minimum']==18
    for d in [-1,0,1]:
        q=[None if x is None else (1999*F(x)+F(d,30))/2000 for x in v]
        assert solve(q)['minimum']==18
print('Order 18 witness, box center and opposite corners in the full and five-step menus passed')
