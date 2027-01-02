"""Propose exact supporting lines using paid rows. Certificates must price all policies."""
from fractions import Fraction as Q
from pathlib import Path
from math import lcm
import os,json
D=Path(os.environ['OUT'])
base=json.loads(Path('../discovery-exact/evidence/verified.json').read_text())
cap=json.loads((D/'verified.json').read_text())
R=list(base['counts'])[1:]
def row(z,i):
    v=z['joint'][i]
    return z['counts'][i]+[sum(n*t for r,t,n in v),sum(n for r,t,n in v if t>=8)]
A=[row(base,i) for i in R];B=[row(cap,i) for i in R]
assert [R[j] for j in range(len(R)) if A[j]!=B[j]]==['759','2936']
M=[b if i=='2936' else a for i,a,b in zip(R,A,B)]
def evaluate(rows):
    n=len(rows)
    z=[[270]+[270*int(i==j)-r[j] for j in range(1,n)]+r[n:] for i,r in enumerate(rows)]
    den=1
    for i in range(n):
        k=next(k for k in range(i,n) if z[k][i])
        z[k],z[i]=z[i],z[k]
        for j in range(i+1,n):
            for h in range(i+1,n+2):
                x=z[i][i]*z[j][h]-z[j][i]*z[i][h]
                assert x%den==0
                z[j][h]=x//den
        den=z[i][i]
    def back(col):
        x=[Q(0)]*n
        for i in reversed(range(n)):x[i]=(Q(z[i][col])-sum(z[i][k]*x[k] for k in range(i+1,n)))/z[i][i]
        gain=x[0];x[0]=Q(0)
        for i,r in enumerate(rows):
            assert 270*(gain+x[i])==r[col]+sum(b*v for b,v in zip(x,r))
        return [gain]+x
    return back(-2),back(-1)
def lines(rows):
    values=[evaluate(p) for p in rows]
    summary={'points':[],'prices':[]}
    for g,p in values:
        print('point',float(g[0]),float(p[0]*10**6))
        summary['points'].append([str(g[0]),str(p[0])])
    for j,((g,p),(G,P)) in enumerate(zip(values,values[1:]),1):
        q=(G[0]-g[0])/(p[0]-P[0])
        assert q>0
        v=[a+q*b for a,b in zip(g,p)]
        assert v==[a+q*b for a,b in zip(G,P)]
        d=lcm(q.denominator,*(x.denominator for x in v))
        f=f'price{j}'
        (D/f).write_text(f'{v[0]} {d} {int(q*d)}\n'+''.join(f'{i} {int(b*d)}\n' for i,b in zip(R,v[1:])))
        print('toll',j,float(q),'spread',float(max(v[1:])-min(v[1:])))
        summary['prices'].append([str(q),str(v[0])])
    (D/'frontier.json').write_text(json.dumps(summary,indent=2)+'\n')
if __name__=='__main__':lines([A,M,B])
