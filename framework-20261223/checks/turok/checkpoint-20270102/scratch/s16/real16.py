"""The two real spaces of size 16, E8+E8 and D16+, blurred by Gaussian noise.  Order n of the entropy reads n-1 vectors together.
Count of g vectors: E8: 2^-g sum over m of t_m^8 ; D16+: 2^-g sum over m of t_m^16 (m = even characteristics)."""
import numpy as np, itertools
def th(A,t,N):   # t_m for tau = i t A
    g=len(A); z=np.array(list(itertools.product(range(-N,N+1),repeat=g)),float); out=[]
    for a in itertools.product((0,1),repeat=g):
        v=z+np.array(a)/2; w=np.exp(-np.pi*t*np.einsum('ij,jk,ik->i',v,A,v)); 
        for b in itertools.product((0,1),repeat=g):
            if np.dot(a,b)%2==0: out.append((w*(1-2*((z@np.array(b)).astype(int)%2))).sum())   # phase i^(a.b) is a sign, killed by the 8th power
    return np.array(out)
for n in (2,3,4,5,6):
    g=n-1; A=np.eye(g)-np.ones((g,g))/n
    for t in ((.6,.8,1.,1.25,1.6,2.) if n<6 else (1.,1.4)):
        v=th(A,t,{1:9,2:7,3:6,4:5,5:3}[g]); e=(v**8).sum()**2/4.**g; d=(v**16).sum()/2.**g; print('order',n,' blur t=%.2f'%t,' E8+E8: %.10f  D16+: %.10f  relative difference %+.2e'%(e,d,e/d-1))
print('the same numbers as wide16.py, from the closed formula: E8+E8 minus D16+, mean of (density)^5')
A=np.eye(4)-np.ones((4,4))/5
for s in (.36,.40,.45):
    t=1/(2*np.pi*s*s); v=th(A,t,5); e=(v**8).sum()**2/4.**4; d=(v**16).sum()/2.**4; c=(s*np.sqrt(2*np.pi))**(-16*4)*5**-8.   # makes the mean density 1
    print('   blur %.2f  mean of density^5: %.8f   difference %+.3e'%(s,d*c,(e-d)*c))
