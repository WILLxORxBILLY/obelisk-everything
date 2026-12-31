"""Generate echo expressions using two calls to the same eight-port fixture.
The real-valued walk and the comparison against integer thresholds are external."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from core import *
pins=E+U[:4]
names=['p'+str(i)for i in range(len(pins))]
print('model Borrow {\n port ['+','.join(names)+']\n compare =',[[hit(v,w)for w in pins]for v in pins]);print('}')
def term(f):
    out=[]
    for v in f:
        a=names[pins.index(v)]
        out.append(f'other(turn({a},turn(p4,turn({a},p5))),p5)')
    while len(out)>1:out=[f'other({j},{k})'for j,k in zip(out[::2],out[1::2])]
    return out[0]
for i,x in enumerate('ab'):
    print('case echo'+x+' = ['+','.join(term([E,U][w[i]])for w in worlds)+']')
    print('read '+x+' = compare(p6,echo'+x+')')
print('read secret = other(a,b)')
R=numerators()
for name,t in [('even',8),('odd',9)]:
    values=R[t][1]
    print('read '+name+' =',[int((2*z>min(values)+max(values))==(t%2==0)) for z in values])
print('prove force([0,0,0,0],0,other(even,a),0)')
print('prove force([0,0,0,0],0,other(odd,b),0)')
print('refute derive([even],b)')
print('refute derive([odd],a)')
print('prove derive([secret,even],b)')
print('prove derive([secret,odd],a)')
