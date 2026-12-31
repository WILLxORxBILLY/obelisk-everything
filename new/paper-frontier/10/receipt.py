"""Numerical construction of the actual effects, independent of the plot."""
import numpy as np
from math import sqrt
def test(m,e):
    I=np.eye(m);J=np.ones_like(I)
    a,b=sqrt(1-e),sqrt(e)
    q=(m-2)/(m-1)
    z=a*b+q*e/2
    r=z+sqrt(max(0,z*z-q*e))
    def ck(u,v):
        assert np.max(np.abs(u-v))<2e-10
    joint=a*I+b*(J-I)/sqrt(m-1)
    ck((joint**2).sum(axis=1),1)
    ck(joint**2,(1-e)*I+e*(J-I)/(m-1))
    s=lambda x: np.linalg.norm(x.mean(axis=0))**2
    ck(s(joint),(a+sqrt(m-1)*b)**2/m)
    early=np.array([[a,b]]+[[b,a]]*(m-1))
    ck(s(early),1-2*(m-1)*(1-2*a*b)/m**2)
    if e==0 or e==.5:
        ck(r,2*e)
        return
    x=np.linalg.cholesky((1-r)*I+r*J)
    ck(s(x),(1+(m-1)*r)/m)
    # Solve for the yes axes from the desired amplitudes on every label.
    W=np.linalg.solve(x,(a-b)*I+b*J)
    ck((W**2).sum(axis=0),1)
    for i,w in enumerate(W.T):
        P=np.outer(w,w)
        ck(P@P,P)
        ck(np.diag(x@P@x.T),e+(1-2*e)*I[i])
    assert s(early)+1e-10>=s(x)>=s(joint)-1e-10
    if m>2:assert s(x)>s(joint)
for m in range(2,17):
    for j in range(101):test(m,j/200)
print("1,515 receipt settings passed, numerical tolerance 2e-10")
