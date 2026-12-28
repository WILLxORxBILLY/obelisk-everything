"""Symbolic and numerical checks for simultaneous compression of two opposite phase records."""
from itertools import product
from math import pi,cos,sin,acos,sqrt,ceil
from fractions import Fraction
import sympy as sy
import numpy as np

def symbolic():
    a,b,c,d=sy.symbols('a b c d', real=True)
    f=sy.Matrix([a,b]); slow=sy.Matrix([-b,a])
    assert f.dot(slow)==0
    assert a*f+b*slow==sy.Matrix([a*a-b*b,2*a*b])
    assert (a*c*f+b*d*slow)[0]==a*a*c-b*b*d
    p=sy.symbols('p',real=True)
    assert sy.simplify((1+p)/2*(1-p)/(1+p)-(1-p)/2)==0
    print('Exact fast/slow orthogonality, initial decomposition and cancellation verified.')

def diamond():
    # All equal-step 1D closed null walks with equal durations.
    for n in range(2,17,2):
        values=[]
        for path in product((-1,1),repeat=n):
            if sum(path):continue
            pos=area=0
            for step in path:
                area+=2*pos+step
                pos+=step
            values.append(area)
        assert Fraction(max(values)-min(values),2*n*n)==Fraction(1,2)
    print('Causal time-space area 1/2 attained for 8 finite walk grids.')

def threshold(p,m):
    if m%2==0:
        return acos((1-p)/(1+p))/m
    lo=0.; hi=pi/(2*m)
    for _ in range(65):
        x=(lo+hi)/2
        if cos(m*x)>(1-p)/(1+p)*cos(x):lo=x
        else:hi=x
    return hi

def witness():
    cases=0
    for D in range(2,10):
        for k in range(1,D):
            p=sqrt(1-k/D)
            a,b=sqrt((1+p)/2),sqrt((1-p)/2)
            # A, inaccessible reference R, two auxiliary binary labels.
            n=D*D*4
            good=np.zeros(n); bad=np.zeros(n)
            for j in range(D):
                if j<k: good[(D+1)*4*j]=1/sqrt(k)
                else: bad[(D+1)*4*j]=1/sqrt(D-k)
            f=a*bad+b*good; slow=-b*bad+a*good
            g1=np.zeros(n); g2=np.zeros(n)
            g1[1]=1; g2[2]=1
            basis=np.column_stack((f,slow,g1,g2))
            assert np.allclose(basis.T@basis,np.eye(4),atol=1e-13)
            start=(a*f+b*slow).reshape(D,-1)
            assert np.allclose(start@start.T,np.eye(D)/D,atol=1e-13)
            for m in range(1,10):
                y=threshold(p,m)
                if m>=2:
                    allowed={m-2*j for j in range(m+1)}
                    assert {m,-m,m%2,-(m%2)}<=allowed
                assert (1+p)*cos(m*y*.99)>(1-p)*cos((m%2)*y*.99)
                for t in (1,-1):
                    end=a*(cos(m*y)*f+t*sin(m*y)*g1)+b*(cos((m%2)*y)*slow+t*sin((m%2)*y)*g2)
                    assert abs(end@end-1)<1e-13
                    assert np.linalg.norm(end.reshape(D,-1)[k:])<1e-13
                    cases+=1
    print(cases,'pure-state reconstructions with a common leading k-dimensional subspace passed.')

def count():
    p=1/sqrt(2)
    L=acos((1-p)/(1+p))
    print('Unknown sign half-phase threshold for even layers:',L)
    print('Uniform |E|=1, one bit removed. Time, known sign, unknown sign, even-only, m*s²')
    for n in (1,2,4,8,16,32,64):
        s=1/n
        m=ceil(2*L/s**2)
        if threshold(p,m)>s*s/2:m+=1
        assert threshold(p,m)<=s*s/2<threshold(p,m-1)
        print('1/'+str(n),ceil(pi/2/s**2),m,2*ceil(L/s**2),m*s**2)
if __name__=='__main__':
    symbolic();diamond();witness();count()
