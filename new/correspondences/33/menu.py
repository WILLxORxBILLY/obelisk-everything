"""Exhaust every local menu on four axes and every one-actor extension on six."""
import runpy
from itertools import product
d=runpy.run_path('split.py');globals().update({k:v for k,v in d.items()if not k.startswith('_')})
def masks(q,a,n):
    size=bit(2*n)
    forbidden={x for x in range(size) if not pair(q,x,n)or pair(a,x,n)}
    collisions=set();both=set()
    for x,y in product(range(size),repeat=2):
        t=turn(x,q,n);u=turn(y,t,n)
        if q^u==a:
            collisions.add(bit(x)|bit(y))
            if q!=t and t!=u:both.add((x,y))
    assert both=={(x,x^a)for x in range(size)if pair(q,x,n)and pair(a,x,n)}
    # Every forbidden singleton extension has an invisible extra attempt.
    assert all((bit(a)|bit(x)) in collisions for x in forbidden)
    F=add(bit(x)for x in forbidden)
    assert all(v&F for v in collisions)
    return F,collisions
if __name__=='__main__':
    n=2;count=0
    for q,a in product(range(16),repeat=2):
        if not pair(q,a,n):continue
        f,col=masks(q,a,n)
        # Enumerate all supersets of {a}, including menus containing grade zero.
        for v in range(1<<16):
            if v&bit(a):
                assert bool(v&f)==any((v&m)==m for m in col)
                count+=1
    print('all four-axis menu instances',count)
    for q in [7,56]:
        allowed=(1<<64)-1
        for a in (9,18,36):
            f,_=masks(q,a,3);allowed&=~f
        assert list(ids(allowed))==[9,18,36,63]
        print('probe',q,'maximal common menu',list(ids(allowed)),'all 60 outside extensions fail')
