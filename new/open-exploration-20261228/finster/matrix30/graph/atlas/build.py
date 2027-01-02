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
p=Path('data.json')
p.write_text(json.dumps(D,separators=(',',':'))+'\n')
s=Path('template.html').read_text()
for a,b in [('/*DATA*/','data.json'),('TABSHERE','tabs.js'),('BODYHERE','body.js')]:
    s=s.replace(a,Path(b).read_text())
Path('Population.html').write_text(s)
