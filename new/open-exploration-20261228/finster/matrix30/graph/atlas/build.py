"""Deterministic atlas inputs. Sampled roots only for plotting."""
import numpy as np,json
from pathlib import Path
from itertools import product
D=dict(W=[[k*(i==j) for j in range(5)] for i in range(5) for k in (1,-1)],
       D=[v for v in product((1,-1),repeat=5) if np.prod(v)==1],
       cuts=[1.002397349,1.15165630529,1.96148989775],prices=[])
for code,deg in [('W',8),('D',10)]:
    r=np.array(D[code])
    assert all(np.count_nonzero(r@r.T==(code=='D'),axis=0)==deg)
for j in range(101):
    e=j/10000
    z=e**2
    S=1-6*z+z*z
    a=16.56+20.64*z+.56*z*z
    b=a
    if j:
        for P,d in [(1-2*z+z*z,16-32*z+12*z*z-z**3),(1+6*z-z*z,32-36*z+12*z*z-z**3)]:
            w=abs(np.roots([1,-4,8-2*P,-4*(1+z)**2,S*S]))
            a+=8*(.86*(w*w).mean()-.72*w.mean()**2)
            b+=8*(.5*(1+e*d**.5)-.36*(1+10*z+z*z))
        assert a>=b-1e-8 and b>18.8
    D['prices'].append([round(x,10) for x in (a/20 if j else .94,b/20 if j else .94,.94-.24*z+.14*z*z)])
a=2.25
z=1.2475
g2=z*z-.01
U=3.2525
D['arc']=(U-(U**2-2*(9.0325-4*(1+g2**.5)))**.5)/a
D['axes']=[v for v in product((1,-1),repeat=3) if np.prod(v)==1]
D['circles']=[]
for i in range(420,641):
    b=i/100000
    cost=.01+((U-a*b)**2+(a*b)**2/2-z*z)/4+.14*g2
    D['circles'].append([i,cost])
def pure(i,j):
    if i//5!=j//5:return .01
    return round((U-.0064*a*(1-np.cos((i-j)*2*np.pi/5)))**2+.01-z*z,12)
D['pure']=[[pure(i,j) for j in range(20)] for i in range(20)]
from fractions import Fraction as F
l=F(1,10000)
D['repairs']=[float(F(7,50)*(1-6*l+l*l)+1/(k/(8+12*l)+(10-k)/(8+6*l))-F(47,50)) for k in range(6)]
p=Path('data.json')
p.write_text(json.dumps(D,separators=(',',':'))+'\n')
s=Path('template.html').read_text()
for a,b in [('/*DATA*/','data.json'),('TABSHERE','tabs.js'),('BODYHERE','body.js')]:
    s=s.replace(a,Path(b).read_text())
Path('Population.html').write_text(s)
