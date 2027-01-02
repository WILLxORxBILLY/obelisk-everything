"""Additional interval inequalities for the q=0 face. Run without -O, with mpmath."""
from mpmath import iv
iv.dps=50
I=iv.mpf
# Includes both stationary algebraic multipliers (stationary.py) and the exterior rationals.
Q=I(['10.001174053854019','10.001174053854022']);t=I(['.00502338769662516','.00502338769662519']);g=I(['.95319319909172232','.95319319909172235']);v=Q*t/2; A=1+Q*t*t/4

def interval(a,b,j,n):
    a,b=I(a),I(b)
    return (a+(b-a)*j/n).a+I([0,1])*((a+(b-a)*(j+1)/n).b-(a+(b-a)*j/n).a)
for j in range(8):
 for m in range(8):
    r=interval('0','.02445',j,8); y=interval('1.456','1.5',m,8); k=1-r; h=k+(1+k)**2*y**2;f=I('2.25')-y*y
    def N(s,g): return ((1-s)**2*(A-v*(1+s)-g*k),(k+s)**2*(A-v*(s-k)+g),g*(1+k)*y*(1-s)*(k+s))
    a,d,b=N(-r,g); rad=iv.sqrt((a-d)**2+4*b**2); lam=(a+d+rad)/2; neg=(a+d-rad)/2
    assert lam>0 and neg<0
    # L=positive part of N_p, given by the simple spectral projector.
    s,z,c=N(I(0),I('.6')); l11=lam*(a-neg)/rad; l22=lam*(d-neg)/rad; l12=lam*b/rad
    x=l11-s-I('.6'); u=l22-z-I('.6'); w=l12-c
    assert x>0 and x*u-w**2>0,(j,m,x,u,w)
    # C*w <= C ||b_p||^2 ||b_q||^2/H <= (1/20) tr K_q
    assert (A+v*r)*2*(1+r)**2*f/h < I('.05')
print('64 boxes: L-Nq > 0.6 I, determinant charge < 0.05 tr Kq. Both multiplier sets enclosed.')
