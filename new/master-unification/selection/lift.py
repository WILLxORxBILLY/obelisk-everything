"""Integral reconstruction independent of the peer code. Uses stock.py results."""
from pair import *
from collections import deque
from sympy import Matrix
from math import prod
phi=(1,2,7,39,29,97,148,46)
L=np.eye(8,dtype=np.int64)
M=2*L
for i,j in [(0,1),(1,2),(2,3),(3,4),(4,5),(5,6),(2,7)]:M[i,j]=M[j,i]=-1
assert all(Matrix(M[:i,:i]).det()>0 for i in range(1,9))
def red(r):return int(np.bitwise_xor.reduce(np.array(phi)*(r%2)))
def reflection(r):return L-np.outer(r,r@M)
def orbit():
    seen=set(map(tuple,L));todo=deque(seen)
    while todo:
        r=np.array(todo.popleft())
        for i in range(8):
            s=tuple(r-(M[i]@r)*L[i])
            if s not in seen:seen.add(s);todo.append(s)
    return seen
roots=orbit()
R={red(np.array(x)):np.array(x) for x in sorted(roots)}
assert len(roots)==240 and set(R)==set(E['charged'])
assert all(tuple(-x) in roots and x@M@x==2 for x in R.values())
assert all((x@M@y)%2==B[i,j] and (i==j or abs(x@M@y)<=1)
           for i,x in R.items() for j,y in R.items())
ref={i:reflection(x) for i,x in R.items()}
def lift(w):
    m=L
    for g in w:m=ref[g]@m
    return m
def minimal():
    orig=tuple(1<<i for i in range(8))
    P=Matrix(np.column_stack([R[x] for x in orig]))
    assert abs(P.det())==1
    C=np.array(P.inv(),dtype=np.int64)@np.column_stack([R[i] for i in E['charged']])
    # Use the actual three-row determinants for a sharp constant.
    maxima=[int(np.max(abs(C)))]
    for k in [2,3]:
        mx=0
        for inds in combinations(range(8),k):
            a,b=C[list(inds[:2])]
            D=np.outer(a,b)-np.outer(b,a)
            if k==3:
                v=C[inds[-1]]
                D=D[:,:,None]*v[None,None,:]-D[:,None,:]*v[None,:,None]+D[None,:,:]*v[:,None,None]
            mx=max(mx,int(np.max(abs(D))))
        maxima.append(mx)
    assert maxima==[2,4,8]
    # Hurwitz neighbors of Core CIII's positive word preserve its integral product.
    seed=(252,250,238,64,32,23,8,1)
    A=lift(seed)
    assert np.array_equal(A,-lift(orig)) and np.array_equal(A@A@A,L)
    Q=deque([seed]);seen={seed}
    while Q:
        w=Q.popleft()
        if len(set(orig)&set(w))==4 and set(w)<=set(E['common']) and np.array_equal(gate(w),gate(orig)):
            assert np.array_equal(lift(w),A)
            assert not np.array_equal(gate(w,K),gate(orig,K))
            print('minors',maxima,'matched original E',w,'U differs')
            return w
        for i,(a,b) in enumerate(zip(w,w[1:])):
            for v in ((b,int(a^b*B[a,b])),(int(b^a*B[a,b]),a)):
                r=w[:i]+v+w[i+2:]
                if r not in seen:seen.add(r);Q.append(r)
    raise AssertionError
if __name__=='__main__':minimal()
