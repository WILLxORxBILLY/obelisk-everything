"""Footprints are actual wires granted to a test harness. They are not value observations."""
import os,sys
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from joint import *
def good(path):
    return [x for x in path if x]==[15]
def check():
    for n in range(4):
        for w in product(range(16),repeat=n):
            assert good(w)==(sum(i&1 for i in w)==1 and all(i in (0,15) for i in w))
    # demand, actor, target, continuing receipt. Per-leg counts cannot tell a split.
    for w in [[15],[3,12],[1,2,4,8]]:
        assert all(sum(bool(x&1<<i)for x in w)==1 for i in range(4))
        assert good(w)==(len(w)==1)
    assert not any(map(good,[[],[15,15],[13],[7]]))
    # correlated seam. Dropping the branch key changes the answer.
    assert all(good([x,15-x]) for x in (0,15)) and not good([15,15])
    for tag,m in product(tags,range(256)):
        V=enter(tag,m);x=V[7];a=V[6];child=mul(x,a)
        stranger=mul(mul(x,a),a)
        assert x==stranger and mul(stranger,a)==child
        assert grades([child])==grades([mul(x^256,a)]) and child!=mul(x^256,a)
        for early,d,f in product(range(2),repeat=3):
            born0=mul(x^(early<<8),a)^(f<<8)
            expected=mul(x^((d^early)<<8),a)
            assert mul(inv(born0),expected)==(d^f)<<8
        # Equal observed last states. Later discharge may change an original.
        assert roots(tag,m)!=roots(tag,m^128)
        W=V[:]+[child]
        for i,j in [(9,6),(7,9),(9,7),(6,9),(9,6)]:move(W,i,j)
        assert W==V[:7]+[child,V[8],child]
        # Two-write positive bypass on the actual terminal E and U panels.
        p=prepare(tag,7)
        for i,j in p['edges']:born(V,i,j)
        if tag=='U':
            for i in [6,6,8,1]:move(V,i,7)
            assert not hit(V[7],V[3])
        i,path=(6,[14,4])if tag=='E'else(1,[2,11])
        W=V[:];move(W,i,7)
        for j in path:move(V,j,7)
        assert i not in path and W==V
    for n in [2,16,44]:
        _,c,F,R=compile0(n)
        for u in language(n):
            l,r=c[u[:4]],c[u[:5]]
            assert l[0]==r[0] and l!=r and R[r]==(l,4)
            assert (r,4)not in F
    print('PASS 4369 short footprints, split/duplicate/missing/seam, 512 signed forks and bypasses, stationary refusal')
if __name__=='__main__':check()
