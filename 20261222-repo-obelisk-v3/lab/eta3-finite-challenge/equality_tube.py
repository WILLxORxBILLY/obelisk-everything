"""Check all three brightness gaps and the conservative uniform chart transfer thresholds."""
from fractions import Fraction as F
from all_insertions import base
from mpmath import iv
_,_,_,_,P,Es,_=base()
for E in Es:
    N=sum((E*P)[i,i].real for i in range(3));assert N>iv.mpf('.002');print('bright weight:',N)
eta=F('1e-100');cut=F('1e-20');delta=cut/2;curv=F('.015')*delta**3
move=1000*eta/cut
assert move<=F('1e-6')*curv/1600 and move**2<=F('1e-8')*curv/1600
assert cut+10**9*eta<F('1e-17') and 10**6*eta<F('1e-11')
assert (cut/2)*eta/((cut/2)*(cut/2-eta))<3*eta/cut
assert F('.5')*eta/((F('.5')-cut)*(F('.5')-cut-eta))<3*eta
assert 40*eta/(F('.001')-40*eta)<50000*eta
print('Uniform operator/frame tube radius 10^-100; split cutoff 10^-20; all transfer margins passed.')
