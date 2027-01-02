"""Audit both faces against the three independent signed replays. Derive a one-row regulator."""
from fractions import Fraction as Q
from pathlib import Path
import os,json
out=Path(os.environ['OUT'])
E=Path('evidence')
def read(path,name):
    return json.loads((path/(name+'.json')).read_text())
z=read(E,'frontier')
points=[tuple(map(Q,row)) for row in z['points']]
prices=[tuple(map(Q,row)) for row in z['prices']]
paths=[Path('../discovery-exact/evidence'), Path('middle'), E]
replays=[read(p,'verified') for p in paths]
mass=[{i:Q(v) for i,v in read(p,'study')['pi'].items()} for p in paths]
roots=list(mass[0])
def rows(w):
    result={}
    for i in roots:
        joint=w['joint'][i]
        assert all(t+r<=24 for r,t,n in joint) and sum(n for r,t,n in joint)==270
        result[i]=(sum(t*n for r,t,n in joint),sum(n for r,t,n in joint if t>=8),
                   {j:n for j,n in zip(roots,w['counts'][i],strict=True) if n})
    return result
R=list(map(rows,replays))
for j,(w,m,p,u) in enumerate(zip(replays,mass,points,R)):
    assert list(w['counts'])[1:]==roots and list(m)==roots and sum(m.values())==1 and min(m.values())>=0
    assert Q(w['gain'])==p[0] and p[1]==sum(m[i]*u[i][1] for i in roots)/270
    for k in roots:
        assert 270*m[k]==sum(m[i]*u[i][2].get(k,0) for i in roots)
def residual(row,k,b,g,i):
    return (row[k]+sum(n*b[j] for j,n in row[2].items()))/270-b[i]-g
def weight(a,l,r):
    return a*r/((1-a)*l+a*r)
def step(acc,u,v):
    hit,acc=divmod(acc+u,v)
    return hit,acc
result=[]
for j,(q,h) in enumerate(prices):
    lines=(E/f'price{j+1}').read_text().splitlines()
    y,d,w=lines[0].split();d=int(d)
    assert Q(y)==h and Q(int(w),d)==q
    b={i:Q(int(v),d) for i,v in map(str.split,lines[1:])}
    assert list(b)==roots and max(b.values())-min(b.values())<1
    L,H=R[j:j+2]
    s,=[i for i in roots if L[i]!=H[i]]
    l,r=mass[j][s],mass[j+1][s]
    assert l>0 and r>0 and l!=r
    for k,(a,t) in enumerate(points):
        assert (a+t*q==h) if k in (j,j+1) else (a+t*q>h)
    bounds=[]
    for k in (0,1):
        def bias(ix):
            u={i:Q(replays[ix]['bias'][i]) for i in roots}
            return u if k==0 else {i:(b[i]-u[i])/q for i in roots}
        x,y=bias(j),bias(j+1)
        g,G=points[j][k],points[j+1][k];delta=G-g
        for i in roots:
            assert residual(L[i],k,x,g,i)==0 and residual(H[i],k,y,G,i)==0
            assert residual(H[i],k,x,g,i)==(delta/r if i==s else 0)
            assert residual(L[i],k,y,G,i)==(-delta/l if i==s else 0)
        bounds.append(max(max(v.values())-min(v.values()) for v in (x,y))+abs(delta)/min(l,r))
    for a in (Q(1,7),Q(1,2),Q(12,13)):
        p=weight(a,l,r)
        assert p*(1-a)/r==(1-p)*a/l
        assert a*(1-a)/r!=(1-a)*a/l  # naive visit fraction has nonzero drift
        n=acc=0
        for z in range(1,10001):
            hit,acc=step(acc,p.numerator,p.denominator)
            n+=hit
            assert 0<=z*p.numerator-n*p.denominator==acc<p.denominator
    half=weight(Q(1,2),l,r)
    print('switch',s,'midpoint visit share',float(half),'accumulator bits',(half.denominator-1).bit_length(),'uniform discrepancy bounds',*map(float,bounds))
    result.append(dict(root=s,leftMass=str(l),rightMass=str(r),midpointShare=str(half),bounds=list(map(str,bounds))))
(out/'regulator.json').write_text(json.dumps(result,indent=2)+'\n')
