"""Check the history-dependent rigidity test and a family that evades it."""
import sympy as m
s,y,r,delta=m.symbols('s y r delta',positive=True)
H=m.Function('H')(y)
u=m.Function('u')(s)
A=m.Function('A')(y)
lam=m.Function('lambda')(s)
def D(a,y):
    return m.diff(a,y,2)/2-a/y**2
def eq(a,b):
    assert m.factor(m.simplify(a-b))==0
# v'(s) times the radial equation reads f_s = -A [lambda*s²/r - 2 s³/r²].
f=(s**2*H+u/y).subs(y,r/s)
eq((m.diff(f,s)*r/s**2).subs(r,s*y),2*y*H-y**2*m.diff(H,y)+(m.diff(u,s)+u/s)/s)
eq(D(f,r).subs(r,s*y),D(H,y))
eq((A*(lam*s**2/r-2*s**3/r**2)*r/s**2).subs(r,s*y),A*(lam-2/y))
print('Fixed-radius rescaling and angular operator checked')
def verify(H,A,B):
    eq(2*y*H-y*y*m.diff(H,y),-A*(1-2/y))
    eq(D(H,y),B)
T=-1/(3*y)+1/(2*y**2)
verify(T-1/(5*y**3)+1/(3*y**4),1+1/y**2,(1-1/y+3/y**2)/y**4)
b=m.Function('h')(y)
verify(T+delta*b,1-delta*(2*y*b-y*y*m.diff(b,y))/(1-2/y),1/y**4+delta*D(b,y))
print('Power-law and arbitrary bump counterexamples checked exactly')
