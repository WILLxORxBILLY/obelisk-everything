"""Exact normal ordering of the two differential identities.
All rational-function identities are checked after clearing denominators.
The proof in FORCE.md reduces arbitrary arity to two and three sites."""
from sympy import Rational as R, diff, symbols, cancel, Poly
a,h=R(5,2),R(-1,5)

def identities(n,w=h):
    x=symbols('x:'+str(n))
    y=symbols('y:'+str(n))
    def B(i):
        return sum(y[j]/(x[i]-x[j])+w/(x[i]-x[j])**2 for j in range(n) if j!=i)
    def D(i):return a*y[i]**2-B(i)
    def H(i):return B(i)*y[i]+h*diff(B(i),x[i])
    def comm(A,B):
        # Full normal symbols, order at most two on each side
        def mix(P,Q):
            return sum(diff(P,u)*diff(Q,z) for u,z in zip(y,x))+sum(
                diff(P,u,v)*diff(Q,z,t)/2 for u,z in zip(y,x) for v,t in zip(y,x))
        return mix(A,B)-mix(B,A)
    r=x[1]-x[0]
    level2=comm(D(1),D(0))+2/r**2*(D(1)-D(0))
    level3=(comm(D(1),H(0))-3/r**2*H(0)-2/r**2*(y[0]*D(1)+diff(D(1),x[0]))
            +4/(5*r**3)*D(1)-6/(5*r**3)*D(0))
    return [all(cancel(c)==0 for c in Poly(A.subs(x[0],0),*y,domain="EX").coeffs()) for A in (level2,level3)]

if __name__=='__main__':
    for n in [2,3]:
        assert identities(n)==[True,True]
        assert identities(n,R(-1,4))==[False,False]
        print('Normal symbols, sites',n,'two brackets exact, perturbed potential fails both.')
