"""Run with python3 check.py /path/to/lab/eta3-finite-challenge. Needs mpmath."""
import sys, runpy
from pathlib import Path
from fractions import Fraction as F
from mpmath import iv

root=Path(sys.argv[1]); captures={}
def capture(frame,event,arg):
    if event=='return' and frame.f_code.co_name=='jet':
        captures.update(frame.f_locals)
for name in ('interior','endpoint'):
    jet=runpy.run_path(str(root/f'{name}_jet.py'))['jet']; sys.setprofile(capture)
    try: jet()
    finally: sys.setprofile(None)
    m,r,A,B,c,d,p,s=(captures[key] for key in ('m','r','hard','loose','cr','ci','profile','slope'))
    assert iv.mpf('.30')<m<iv.mpf('.33') and iv.mpf('.0045')<r<iv.mpf('.0046')
    if name=='interior':
        assert -42<A<-41 and iv.mpf('-.050')<B<iv.mpf('-.049') and p<iv.mpf('-.008107')
    else:
        assert A<-90 and B<0 and c*c+d*d<29**2 and s<iv.mpf('-6.013')
a,e,t,M=F('1e-4'),F('1e-17'),F('1e-11'),100
# exp(x)-1 <= x/(1-x) on 0<=x<1.
x=2*a*(1+a)
assert 2*a+(F('1.415')+2*a)*x/(1-x)<5*a
assert (5*a+8*a*F('.47'))/(1-8*a)<10*a
err=M/a**2*((e/a)+(t/a)**2/(1-(t/a)**2))/(1-e/a)
slope_err=M/a*(1/(1-e/a)**3-1)
assert err<F('.0012') and slope_err<F('.001')
assert 41*F('.008107')-F('.007')*F('42.05')>0
assert F(29**2,50)<17
print('Uniform quadratic remainder/t² <=',float(err),'  endpoint slope drift <=',float(slope_err))
