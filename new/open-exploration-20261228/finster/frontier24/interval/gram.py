"""Report 149. Exact Q(sqrt2) charges in separate Gram blocks."""
import sys,runpy,csv
from pathlib import Path
from fractions import Fraction as Q
h=runpy.run_path('../../contact22/kernel/check.py')
k=h['k']; Z=h['Z']
k.angular()
a,b=[h['read'](Path(sys.argv[1]),p) for p in ('23/200','1/8')]
T={l:{ij:(a[l].get(ij,Z)+b[l].get(ij,Z))*Q(1,2) for ij in set(a[l])|set(b[l])} for l in a}
price='3/25'
if len(sys.argv)>3:
    price=sys.argv[3]
    assert price=='23/200'
    T=a
for lev,key in [(15,('X',0,0,0)),(84,('U',0,0,0))]:
    g={ij:x for ij,x in k.blocks(T)[lev].items() if x!=Z}
    assert (key,key) in g
    rows=sorted({i for i,j in g})
    print('channel',key)
    m,n=h['inverse_charge'](g,rows,{key:k.ONE})
    # F and D affect other levels too if changed at source.
    # Remove the payment only from this individual projected block.
    if lev==15: pay=[(lev,key,Q(m,n))]
    else: pay.append((lev,key,Q(m,n)))
orig=k.blocks
def reduced(t):
    u=orig(t)
    for l,i,v in pay:
        u[l][i,i]-=v
    return u
k.blocks=reduced
with open(sys.argv[2],'w') as f:
    class Rows:
        def writerow(self,x):
            c=next((v for l,i,v in pay if l==x[1]),Q(x[-1],10**14))
            w.writerow(x[:-1]+[c])
    w=csv.writer(f,lineterminator='\n')
    w.writerow('price level size rank checks paid'.split())
    h['check'](price,T,Rows())
