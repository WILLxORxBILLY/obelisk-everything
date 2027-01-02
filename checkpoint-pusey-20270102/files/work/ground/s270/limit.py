import numpy as np, math
th=np.arange(6)*np.pi/3
def ratio(v,rot=0.):       # long strings: each way by chance, as free as the sum allows; ways six, the sum along the angle rot
    c=np.cos(th-rot); s=np.sin(th-rot)
    from math import exp
    a,b=0.,0.
    for _ in range(200):   # weights exp(a c + b s), mean c = v, mean s = 0
        w=np.exp(a*c+b*s); w/=w.sum(); F=np.array([w@c-v,w@s]); H=np.array([[w@(c*c)-(w@c)**2,w@(c*s)-(w@c)*(w@s)],[0,w@(s*s)-(w@s)**2]]); H[1,0]=H[0,1]; d=np.linalg.solve(H,F); a-=d[0]; b-=d[1]
        if abs(d).max()<1e-13: break
    g=1/math.sqrt(1-v*v); return math.sqrt(2*g*(w@(c*c)-v*v)),math.sqrt(2*g*(w@(s*s)))
for v in (.1,.2,.3,.385,.5,.6,.7,.8): print(v,'along %.4f across %.4f root %.4f'%(*ratio(v),math.sqrt(1-v*v)),'| between two ways: %.4f %.4f'%ratio(v,np.pi/6) if v<.8 else '')
