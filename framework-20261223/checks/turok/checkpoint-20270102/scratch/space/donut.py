"""The donut: all states go round a loop.  The count Z(tau) must not change under tau -> -1/tau (the donut has no preferred direction)."""
import numpy as np
q=lambda t:np.exp(2j*np.pi*t)
def prod(t,N=400): x=q(t); return np.prod(1-x**np.arange(1,N))
def eta(t): return np.exp(2j*np.pi*t/24)*prod(t)
def left(D,t):                                    # physical states of the string in D flat directions alone (checked against the tables: D=4 gives 2, 6, 13... )
    return q(-t)*(1-q(t))*prod(t)**(-(D-1)) if D<26 else q(-t)*prod(t)**(-24)
def flat(D,t): return t.imag**(1-D/2)*abs(left(D,t))**2
def full(D,t): return t.imag**(1-D/2)*abs(eta(t))**(-2*(D-2))      # D-2 sideways directions of a 26-dimensional string
def circle(R,t,N=40,even=True):                   # momentum n, winding w : p = (n/R +- wR)/2 , weight p^2
    n,w=np.meshgrid(np.arange(-N,N+1),np.arange(-N,N+1)); L=(n/R+w*R)/2; Q=(n/R-w*R)/2
    if even is not True: k=even(n,w); L,Q=L[k],Q[k]
    return (np.exp(2j*np.pi*t*L**2)*np.exp(-2j*np.pi*np.conj(t)*Q**2)).sum()/abs(eta(t))**2
if __name__=='__main__':
    T=[.13+.9j,.31+1.2j,-.22+.75j]; dev=lambda Z:max(abs(Z(-1/t)-Z(t))/abs(Z(t)) for t in T)
    c=np.zeros(8); 
    from numpy.polynomial import polynomial as P
    for D in (4,5):
        s=np.zeros(8); s[0]=1
        for k in range(1,8):
            for _ in range(D-1):
                for j in range(k,8): s[j]+=s[j-k]
        s=s-np.r_[0,s[:-1]]; print('states of the open string per level, D=%d:'%D,s[:5].astype(int),' (tables found',{4:'2, 6, 13',5:'3, 10'}[D]+')')
    print('1. how much Z changes when the donut is turned (0 = allowed)')
    for D in (4,10,25,26): print('   string in %2d flat directions and nothing else: %.0e'%(D,dev(lambda t:flat(D,t))))
    for R in (1.,1.3,np.pi): print('   4 flat directions + 22 circles of size %.2f   : %.0e'%(R,dev(lambda t:full(4,t)*circle(R,t)**22)))
    print('   circle with momentum but no winding            : %.0e'%dev(lambda t:circle(1.3,t,even=lambda n,w:w==0)))
    print('   circle with only even winding                  : %.0e'%dev(lambda t:circle(1.3,t,even=lambda n,w:w%2==0)))
    print('   circle with n+w even only                      : %.0e'%dev(lambda t:circle(1.3,t,even=lambda n,w:(n+w)%2==0)))
    print('2. size R against 1/R: largest difference %.0e'%max(abs(circle(R,t)-circle(1/R,t)) for R in (1.3,2.,np.pi) for t in T))
