"""Check literal head moves against their normalized effects and local witnesses."""
from itertools import product

actions=tuple(product((-1,1),(0,1)))
def run(n,L,w):
    for d,b in w:
        if b:
            L=L^{max(n,n+d)}
        n+=d
    return n,L
def visit(j,flip=False):
    w=((1 if j>0 else -1,0),)*abs(j)
    return w+(((-1,1),(1,0)) if flip else ())
def undo(w):
    return tuple((-d,b) for d,b in reversed(w))
def touch(j):
    return visit(j,True)+undo(visit(j))
def sensor(state):
    n,L=state
    return n>=0 and n in L
def check():
    total=0
    for k in range(7):
        for w in product(actions,repeat=k):
            d,T=run(0,set(),w)
            for n in (-2,0,3):
                L={-2,0,4}
                p=run(n,L,w)
                assert p==(n+d,L^{x+n for x in T})
                assert run(*p,undo(w))==(n,L)
                total+=1
    changes=0
    for n in range(-6,7):
        for lamp in (set(),{-3,0,2}):
            for action in actions:
                m,next_lamp=run(n,lamp,[action])
                i=-max(n,m)
                def difference(h,L):
                    w=touch(i)
                    assert run(h,L,w)==(h,L^{h+i})
                    return sensor(run(h,L,visit(i)))!=sensor(run(h,L,w+visit(i)))
                assert difference(n,lamp)==(n>m)
                assert difference(m,next_lamp)==(m>n)
                changes+=1
    print('literal motion and inverse checks',total,'gains or losses',changes)

if __name__=='__main__':
    check()
