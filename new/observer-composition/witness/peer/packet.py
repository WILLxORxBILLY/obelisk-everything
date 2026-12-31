"""From this folder run python3 -I packet.py. No add-ons."""
from pathlib import Path
import sys,json
sys.path.insert(0,str(Path(__file__).resolve().parent))
from pairfold import *
assert __debug__
def pair(n,a,b):
    T=n-2
    u,v=[trace(prep(n,a,b,k),T) for k in range(2)]
    z=[[x-y for x,y in zip(l,r)]for l,r in zip(u,v)]
    assert next(t for t,row in enumerate(z) if any(row))==b-a
    return dict(n=n,a=a,b=b,aligned=u,crossed=v,gap=z,installed=[z[t][i] for t,i in plan(n-1)])
P=plan(5)
A=rows(5,P)
B=physical(5,P)
J=cells(5)
W=[pair(6,*p) for p in J]
for k,w in enumerate(W):
    assert w['installed']==[row[k]/2 for row in B]
    assert decode(5,w['installed'])==[F(i==k,2) for i in range(10)]
x=list(range(1,11))
y=[dot(row,x) for row in B]
assert decode(5,y)==x
unit=[[int(i==j) for i in range(10)] for j in range(10)]
inverse=list(map(list,zip(*(solve(B,v) for v in unit))))
print(json.dumps(dict(schema='PairFold-6-v1',rho='1/4',coordinate='X=2H off diagonal',column_ab=J,row_ti=P,
    integer_rows=A,tick_denominators=[4**t for t,i in P],physical_inverse=inverse,
    signed_test=dict(X=x,y=y),six_bin_controls=W,original_I_II=pair(4,1,2),last_four=pair(4,0,2)),
    default=str,indent=2))
