"""Independent solution by matrix exponential with jump-count rewards."""
import numpy as np
from scipy.linalg import expm
from math import sqrt,log,exp,tanh
import json
A,h,nu,t=log(81),log(3),sqrt(3),log(2)/4
s=1/(1+exp(-A))
data=[]
for theta in (.25,.75):
    W=np.array([0.,A,-A])
    P=np.array([1-theta,theta*s,theta*(1-s)])
    Q=np.array([1-theta,theta*(1-s),theta*s])
    work=0.
    prob=[]
    for x in (-1,1):
        a=nu*exp(x*h/2)*P
        b=nu*exp(-x*h/2)*Q
        np.testing.assert_allclose(np.log(a/b),x*h+W,atol=1e-13)
        np.testing.assert_allclose([a.sum(),b.sum()],[2+x,2-x])
        # Row-vector evolution of (p0,p1,mean jump work,mean jump count)
        G=np.array([[-a.sum(),a.sum(),a@W,a.sum()],
                    [b.sum(),-b.sum(),-b@W,b.sum()],[0]*4,[0]*4])
        p0,p1,jw,count=np.array([.5,.5,0,0])@expm(G*t)
        prob.append([p0/2,p1/2])
        work+=(jw+h*x*(p1-p0)/2)/2
        assert abs(count-3*log(2)/8-1/16)<1e-13
        assert abs((a[1:].sum()/a.sum())-theta)<1e-13
    p=np.array(prob)
    I=float((p*np.log(p/np.outer(p.sum(1),p.sum(0)))).sum())
    assert abs(p[0,1]+p[1,0]-3/8)<1e-13
    assert abs(work-(h/8+theta*A*tanh(A/2)*count))<1e-13
    assert work>I>0
    data.append(dict(theta=theta,probabilities=p.tolist(),I_nats=I,work_in_kBT=work,entropy_production_in_kB=work-I))
np.testing.assert_allclose(data[0]['probabilities'],data[1]['probabilities'])
print(json.dumps(data,indent=2))
