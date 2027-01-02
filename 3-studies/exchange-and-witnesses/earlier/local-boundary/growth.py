"""Construct arbitrarily large minimal failures of the floor test."""
from frontier import *

def split(M,i,t):
    a,b,c=M.pop(i)
    assert not B(a,t) and not B(b,t)
    assert fresh(M+[(a,b,c)],a,b,t)
    M.extend([(a,t,a^t),(b,t,b^t),(c,a^t,b^t)])

def fresh(M,a,b,t):
    return {t,a^t,b^t}.isdisjoint({x for l in M for x in l}|{0})

def seed():
    M=[(1,4,5),(2,8,10),(6,9,15),(1,8,9),(2,4,6),(5,10,15)]
    for i,t in [[2,41],[2,144],[0,197],[4,143],[9,209],[5,128],[6,113],
                [4,131],[16,103],[15,66],[22,64],[16,204],[3,29]]:
        split(M,i,t)
    return M

def check(M,n):
    r=2*n
    for t in M:canonical(t,r)
    assert set(Counter(x for l in M for x in l).values())=={2}
    assert reduce_rows(map(line_mask,M))[1]==[(1<<len(M))-1]
    assert rank(wedge(a,b) for a,b,c in M)==n*(r-1)-1
    assert sum(phase(a,b) for a,b,c in M)%4==2

def spanning(M,r):
    G=[];used=[]
    while rank(G)<r:
        l=max(M,key=lambda t:rank(G+list(t)))
        assert rank(G+list(l))>rank(G)
        G.extend(l);used.append(l)
    return used

def lift(M,n):
    r=2*n;u=1<<r;v=u*2
    U=spanning(M,r);assert len(U)<=r-3
    V=spanning([l for l in M if l not in U],r)
    for e,lines in [(u,U),(v,V)]:
        for l in lines:
            a,b,c=l
            x=next(e+i for i in range(1,u) if i not in l and not B(a,i) and not B(b,i)
                   and fresh(M,a,b,e+i))
            split(M,M.index(l),x)
            if l==U[0]:first=M[-3]
    a,b,c=first
    t=next(v+i for i in range(u) if not B(a,v+i) and not B(b,v+i) and fresh(M,a,b,v+i))
    split(M,M.index(first),t)

def stretch(M,n):
    while 12*len(M)<4**n-8:
        a,b,c=M[0]
        used={x for l in M for x in l}|{0}
        t=next(x for x in range(1,4**n) if x not in used and x^a not in used and
               x^b not in used and not B(a,x) and not B(b,x))
        split(M,0,t)

if __name__=='__main__':
    assert __debug__
    M=seed()
    for n in range(4,8):
        if n>4:lift(M,n-1)
        check(M,n);before=len(M)
        stretch(M,n);check(M,n)
        print(n,'cells, before stretching',before,'after',len(M),'lines, unique odd dependency, wedge rank',n*(2*n-1)-1)
