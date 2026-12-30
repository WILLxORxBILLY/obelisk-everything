"""Outward dyadic/decimal certificates of the 16 assignment costs and six-flag constructions."""
from itertools import product
from pathlib import Path
import json, sys
from flint import arb as R, arb_mat, ctx
ctx.prec=200
Y=list(product([1,-1],repeat=2))
I=range(2)
t=(R(2)/3).sqrt()
def h(x):
    if x==0:return R(0)
    assert x>0
    return -x*x.log()/R(2).log()
def H(q): return sum(h(x) for x in q)
def bracket(x):
    scale=10**13
    k=int((x*scale).mid().floor().unique_fmpz())
    assert x*scale>k-1 and x*scale<k+2
    return [k-1,k+2]
p=[(1+t*(a+c)/2)/4 for a,c in Y]
r=[(1+t*z[0])/(8*w) for z,w in zip(Y,p)]
def eta(f):
    return 1-H(p)+H([sum((p[j] for j in range(4) if f[j]==i and Y[j][i]==s),R(0))
                     for i,s in product(I,[1,-1])])
C=3-H(p)
A=eta((0,0,0,0))
B=eta((0,0,1,1))
# Nontrivial inequalities follow solely from a positive separation of three scales.
assert R(0)<A<B and B<R(1)/2
assignments=[]
for f in product(I,repeat=4):
    d=f[2]-f[1]
    val=eta(f)
    lo=A+(B-A)*d
    hi=1+(B-1)*d
    assert lo<=val+R('1e-40') and hi>=val-R('1e-40')
    # Exact entropy identities by comparing multisets of grouped probability weights.
    group=[tuple(sorted([j if j!=2 else 1 for j in range(4) if f[j]==i and Y[j][i]==s]))
           for i,s in product(I,[1,-1])]
    assert max(map(len,group))<=2
    bonus=R(0)
    pairs=[]
    for g in group:
        if len(g)==2:
            assert g in [(0,1),(1,3)]
            a,b=g; pairs.append(g)
            bonus+=h(p[a])+h(p[b])-h(p[a]+p[b])
    assert abs(1-bonus-val)<R('1e-40')
    assignments.append(dict(rule=''.join(map(str,f)),d=d,eta=bracket(val),pairs=pairs))
low=A+(B-A)*t
high=1+(B-1)*t
for seq in [(0,15),(6,9)]:
    for k in range(4):
        marginal=sum((1-t)/2*(1-int(assignments[i]['rule'][k])) for i in seq)
        marginal+=t/2*sum(1-int(assignments[i]['rule'][k]) for i in (3,10))
        assert abs(marginal-r[k])<R('1e-40')
assert low>R('.30539') and high<R('.46045') and C>R('1.278855')
def spectrum(w):
    nz=[i for i,x in enumerate(w) if x>0]
    assert all(x==0 or x>0 for x in w)
    if not nz:return []
    # Pure product Gram on nonzero columns, with positive overlaps.
    m=arb_mat([[(w[i]*w[j]).sqrt()/5**sum(x!=y for x,y in zip(Y[i],Y[j])) for j in nz] for i in nz])
    eig=m.eig(algorithm='rump',multiple=True)
    assert all(x.imag.contains(0) and x.real>0 for x in eig)
    return sorted([x.real for x in eig],key=float)
def flags(q):
    data={}
    for i,z in product(I,Y):
        w=[[R(0) for _ in Y] for _ in range(6)]
        for idx,y in enumerate(Y):
            s=z[i]*y[i]; l=z[1-i]*y[1-i]
            prob=(1+t*s)/4
            frac=R(q[0] if s==l==1 else q[1] if s==l==-1 else q[2] if s==1 else 1000)/1000
            w[i][idx]=prob*frac
            for g,j in [(2+int(y[0]<0),int(z[0]*y[0]<0)),(4+int(y[1]<0),int(z[1]*y[1]>0))]:
                if i==j:w[g][idx]+=prob*(1-frac)/(1 if s==l else 2)
            assert abs(sum(v[idx] for v in w)-prob)<R('1e-40')
        data[i,z]=w
    for z in Y:
        for g in range(6):
            assert sum(data[0,z][g])==0 or sum(data[1,z][g])==0
    def spec(keys):
        return sorted([x for g in range(6) for x in spectrum([sum(data[key][g][j] for key in keys)/len(keys) for j in range(4)])],key=float)
    individual=[spec([k]) for k in data]
    row=[spec([(i,z) for z in Y if z[i]==s]) for i,s in product(I,[1,-1])]
    mean=spec(list(data))
    for v in individual+row+[mean]:assert abs(sum(v)-1)<R('1e-40')
    for block in [individual,row]:
        assert all(abs(H(v)-H(block[0]))<R('1e-30') for v in block)
    base=sum(map(H,individual))/8
    cost=H(mean)-base
    leak=sum(map(H,row))/4-base
    return dict(q=q,C=bracket(cost),eta=bracket(leak),spectra=[[bracket(z) for z in v] for v in (individual[0],row[0],mean)])
grid=[[186,180,102],[203,226,118],[224,274,136],[240,300,150],[278,381,182],
      [402,562,291],[602,760,489],[780,900,700],[950,985,910],[1000,1000,1000]]
points=[flags(q) for q in grid]
for pt in points:print(pt['q'],pt['C'],pt['eta'])
assert points[2]['C'][1]<12761*10**9 and points[2]['eta'][1]<283*10**10
info=dict(scale=10**13,assignments=assignments,A=bracket(A),B=bracket(B),classic=bracket(C),
          optimumEta=[bracket(low),bracket(high)],points=points)
file=Path('certificates/frontier.json')
s=json.dumps(info,indent=1,sort_keys=True)+'\n'
if '--write' in sys.argv:file.write_text(s)
assert file.read_text()==s
print('Classical optimum and exact endpoint range',info['classic'],info['optimumEta'])
