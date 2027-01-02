"""Numerical cross-check only. Compare the rational two-plane reduction to all 256 modes."""
import io,contextlib
with contextlib.redirect_stdout(io.StringIO()):
    from operators import *
D=get('orbit')
t=int(D['peer'],16)
R=(3*I+sum((-1)**(t>>x&1)*G[x]for x in V if x and not q[x]))/48
v=np.linalg.eigh(R)[1][:,-1]
bell=G.reshape(256,-1).T/4
U=np.kron(v[:,None],I)
C=bell.T@U
c=np.array([sum((-1)**B(x,y)for y in H) for x in V])
assert np.max(abs(U.T@U-I))<1e-13
res=[]
for z in (100.01,101,110,150,200,500,1000,5000,20000):
    l=lambda h:1/(z-h)
    M=C.T@((1/(z-c))[:,None]*C)
    lam,Y=np.linalg.eigh(M)
    coeff=(C@Y[:,-1])/(z-c)
    coeff/=np.linalg.norm(coeff)
    fidelity=np.linalg.norm(C.T@coeff)**2
    pay=(coeff**2)@c
    a=l(4)+(l(100)-l(4))/16+5*(l(20)-l(4))/72
    b=l(4)+(l(-4)-l(4))/2+4*(l(20)-l(4))/72
    h=(l(20)-l(4))*np.sqrt(5)/36
    mu=(a+b+np.hypot(a-b,2*h))/2
    assert abs(lam[-1]-mu)<1e-11 and abs(z-fidelity/mu-pay)<1e-9
    res.append([z,round(float(fidelity),9),round(float(.5+pay/200),9)])
print(json.dumps(dict(numerical=res)))
