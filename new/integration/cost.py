"""Lower certificates by erasing everything outside one pendant arm."""
from collections import deque
from swapcheck import W,U,run,dot,r,h,col

def arm(k):
    # Arm site 0 is nearest the centre. -1 means anywhere outside.
    initial = tuple(range(k)),0
    queue = deque([initial])
    witnesses = {initial:()}
    while queue:
        pos,mask = state = queue.popleft()
        path = witnesses[state]
        if pos==initial[0] and mask==(1<<k)-1:
            return path
        for a in range(k):
            for enter in ([-2]+[i for i,p in enumerate(pos) if p==-1] if a==0 else [-2]):
                def after(i,p):
                    if p==a:
                        return a-1
                    if (a>0 and p==a-1) or i==enter:
                        return a
                    return p
                new = tuple(after(i,p) for i,p in enumerate(pos))
                out = sum(1<<i for i,p in enumerate(new) if p==-1)
                dest = new,mask|out
                if dest not in witnesses:
                    witnesses[dest] = path+(a,)
                    queue.append(dest)
    raise AssertionError(k)

for k in (1,2):
    path = arm(k)
    assert len(path)==(2 if k==1 else 6)
    print('relaxed minimum, arm length',k,len(path),path)
# For an equal-action commutator, counts are even and the two blocks
# must both use each leaf edge if their union uses it just once.
assert 8+2*len(arm(1))+2*len(arm(2)) == 24
assert 8 + 4*4 + 2*4 == 32
for X,Y,n in [(W,U,24),(W,W+U,32)]:
    assert len(X+Y+Y+X)==n
    for f in range(256):
        assert run(X+Y+(Y+X)[::-1],f)==(dot(f,r)*h ^ dot(f,h)*r)
        if n==32:
            assert col(run(X,col(f)))==col(run(Y,col(f)))
    print('attainment',X,Y,n)
