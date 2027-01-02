"""Two kinds of things, odd and even (CHAIN step 514). Agent-written, Jan 2, 2027. Proofs: TwoKinds.lean.
1. A net with four points in a place and three directions, with both kept things at work (step 506), as a cube of 3 by 3 by 3 places with a middle. Turn it by a quarter about each direction, places and names together. Is the law the same after it? What are four quarter turns? Do half turns about two directions change places with a minus?
2. Worlds of links with one thing f at the border of three points (steps 482 and 486): all made things, as sets of points. Are two that have no point in common other to each other just if both are odd? And what sign does each get by one whole turn?
3. Worlds of links alone: is any made thing odd?"""
import itertools, os, sys
sys.dont_write_bytecode=True; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
import numpy as np
from WhyThreeScan import five
import ManyRecordsScan as M
one=lambda x: bin(x).count('1')
def cube(L,m1,m2):
    P=list(itertools.product(range(L),repeat=3)); at={p:i for i,p in enumerate(P)}; A=np.zeros((4*len(P),)*2)
    for p in P:
        i=at[p]; A[4*i:4*i+4,4*i:4*i+4]+=m1*five[3]+m2*five[4]
        for d in range(3):
            q=p[:d]+(p[d]+1,)+p[d+1:]
            if q in at: j=at[q]; A[4*i:4*i+4,4*j:4*j+4]+=five[d]; A[4*j:4*j+4,4*i:4*i+4]-=five[d].T
    return P,at,A
def turn(P,at,L,d): # a quarter turn about direction d: the next direction a goes to b, and b to minus a
    a,b=(d+1)%3,(d+2)%3; U=(np.eye(4)+five[b]@five[a])/2**.5; T=np.zeros((4*len(P),)*2)
    for p in P: q=list(p); q[b]=p[a]; q[a]=L-1-p[b]; i,j=at[tuple(q)],at[p]; T[4*i:4*i+4,4*j:4*j+4]=U
    return T
def made(S):
    got=set(S); new=set(S)
    while new: new={x^y for x in new for y in S if M.other(x,y)}-got; got|=new
    return got
if __name__=='__main__':
    L=3; P,at,A=cube(L,.3,.7); T=[turn(P,at,L,d) for d in range(3)]; E=np.eye(len(A)); R=np.linalg.solve(E-A,E+A); ok=lambda x,y: bool(abs(x-y).max()<1e-9)
    print('1. quarter turns about each direction : the law is the same after it',[ok(t@A,A@t) for t in T],', the round too',[ok(t@R,R@t) for t in T],', four of them are minus one',[ok(np.linalg.matrix_power(t,4),-E) for t in T],'; half turns about two directions change places with a minus',[ok(x@x@y@y,-y@y@x@x) for x,y in itertools.combinations(T,2)])
    for k in (3,4,5):
        n,S=M.grid_world(k); W=sorted(made(S)); odd=[x for x in W if one(x)&1]; apart=[(x,y) for x,y in itertools.combinations(W,2) if not x&y]; c={}
        for x,y in apart: key=(('even','odd')[one(x)&1],('even','odd')[one(y)&1]); key=tuple(sorted(key)); v=c.setdefault(key,[0,0]); v[0]+=1; v[1]+=M.other(x,y)
        print('2.',n,'points and f : made',len(W),', odd',len(odd),'; pairs with no point in common (all, other to each other)',c,'; sizes of made things',sorted({one(x) for x in W}))
        V=made(S[:-1]); print('3.',n,'points, links alone : made',len(V),', odd',sum(one(x)&1 for x in V))
