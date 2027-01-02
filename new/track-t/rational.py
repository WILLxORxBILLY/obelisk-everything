"""Construct an observable rational neighbour with a provable noise penalty."""
from arena import custom,exact,staircase,root
import json
from fractions import Fraction as F
z=list(map(F,json.loads((root/'boxes.json').read_text())['3']))
ratio=z[12:14]
D=10**24
x,y=[F(int(v*D)+1,D) for v in ratio]
assert all(0<t-c-F(1,10**55) and t-c+F(1,10**55)<F(1,D)
           for t,c in zip((x,y),ratio))
assert z[14]+F(1,10**55)<-3
r=[1/(x*y),1/y,F(1)]
L,R=exact(custom(r))
assert staircase(L,R)==[3,5,7,9,11,12]
print('rational ratios',x,y,'full rank, T=1 inverse gain > 10^23')
