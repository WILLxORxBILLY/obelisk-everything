"""Independent readout of saved frames. No model code imported here."""
import json
from itertools import product
from functools import lru_cache
from pathlib import Path
import sympy as s

if not __debug__:
    raise RuntimeError("Assertions required")
axes = range(4)
basis = [s.eye(4)[:,i] for i in axes]


def quadratic(columns):
    A = s.Matrix([[s.Rational(z) for z in col] for col in columns]).T
    def norm(vec):
        a,b,p,q = A*vec
        return p*p+q*q-a*b
    return s.Matrix(4,4, lambda i,j:
        (norm(basis[i]+basis[j])-norm(basis[i])-norm(basis[j]))/2)


def metric(reading, step):
    r = step*s.sqrt(reading['addresses'])
    factors = s.diag(1,1,1/r,1/r)
    return (factors*quadratic(reading['symbol'])*factors).inv()


def measure(trial):
    h = s.Rational(1,trial['divisions'])
    lo,g,hi = [metric(layer,h) for layer in trial['layers']]
    ginv=g.inv()
    dg=(hi-lo)/(2*h)
    d2g=(hi+lo-2*g)/h**2
    # At the equator the first polar derivative vanishes. Only g_phi,phi
    # has sin^2(theta) dependence in the spherical reference chart.
    assert g[2,2]==g[3,3] and g[:2,2:]==s.zeros(2) and g[2,3]==0
    def d(a,b,i):
        return dg[a,b] if i==1 else 0
    def dd(a,b,i,j):
        if i==j==1:
            return d2g[a,b]
        if i==j==2 and a==b==3:
            return -2*g[3,3]
        return 0
    @lru_cache(None)
    def christ(a,b):
        return s.Matrix([(d(i,b,a)+d(i,a,b)-d(a,b,i))/s.Integer(2) for i in axes])
    @lru_cache(None)
    def R(a,b,c,d):
        return (dd(a,d,b,c)+dd(b,c,a,d)-dd(a,c,b,d)-dd(b,d,a,c))/s.Integer(2) + (
          christ(b,c).dot(ginv*christ(a,d))-christ(b,d).dot(ginv*christ(a,c)))
    def inner(u,v):
        return u.dot(g*v)
    def unit(u):
        return u/s.sqrt(abs(inner(u,u)))
    t=unit(basis[0])
    r=unit(basis[1]+inner(t,basis[1])*t)
    y,z=map(unit,basis[2:])
    frame=s.Matrix.hstack(t,r,y,z)
    assert s.simplify(frame.T*g*frame)==s.diag(-1,1,1,1)
    def projection(u,k):
        assert s.simplify(inner(k,k))==0 and s.simplify(inner(t,k))==-1
        assert s.simplify(inner(u,k))==0
        return s.simplify(sum(u[a]*k[b]*u[c]*k[d]*R(a,b,c,d)
           for a,b,c,d in product(axes,repeat=4) if u[a] and k[b] and u[c] and k[d]))
    return projection(r,t+z)-projection(y,t+z),projection(y,t+r)-projection(z,t+r)


def score(data):
    obs={}
    errors={4:[],8:[]}
    print("Rational samples. Columns: h, r, tangential contrast, radial contrast, relative error")
    for trial in data['grid']:
        r,b=trial['location'],trial['divisions']
        layers=trial['layers']
        assert [m['size'] for m in layers]==[r*b-1,r*b,r*b+1]
        assert all(m['addresses']==m['size']**2 and m['mode']=='square' for m in layers)
        assert len({m['events'] for m in layers})==1
        value,radial=measure(trial)
        assert radial==0
        key=b,r,layers[1]['events']
        assert key not in obs
        obs[key]=value
        if key[2]==0:
            assert value==0
            continue
        target=-s.Rational(3,r**3)
        error=abs(value/target-1)
        print(f"1/{b} {r} {value} {radial} {float(error):.9g}")
        errors[r].append(error)
    assert set(obs)=={(b,r,k) for b in (1,2,4,8,16) for r in (4,8) for k in (0,b)}
    for grid in errors.values():
        assert all(y<x for x,y in zip(grid,grid[1:])) and grid[-1]<s.Rational(1,1000)
    ratio=abs(obs[16,4,16]/obs[16,8,16])
    assert abs(ratio-8)<s.Rational(1,100)
    print("Magnitude ratio at h=1/16:",ratio,float(ratio))
    cones = [quadratic(a) for a in data['arms']]
    assert all(c==s.diag(-1,1,1,1) for c in cones)
    print("Two deterministic arms and their determinant-first mean: flat")
    def rate(item):
        # g^{rr} is the norm of the radial covector.
        return 1-quadratic(item['symbol'])[1,1]
    assert data['permuted']==data['controls'][0]
    print("Relabeled and reindexed table: identical")
    for trial in data['controls']:
        print(f"Response after four events on eight labels ({trial['mode']}): {rate(trial)}")
    assert list(map(rate,data['controls']))==[s.Rational(1,2),s.Rational(1,16),s.Rational(8,9),0]
    velocities=[]
    for trial in data['threshold']:
        g=quadratic(trial['symbol']).inv()
        x=s.Symbol('x')
        tangent=s.Matrix([1,x,0,0])
        roots=s.solve(tangent.dot(g*tangent),x)
        assert -1 in roots and len(roots)==2
        velocities.append(max(roots))
    print("Outgoing dr/dt for 7,8,9 events, eight labels:",velocities)
    assert velocities==[s.Rational(1,15),0,-s.Rational(1,17)]
    print("PASS: all predeclared finite thresholds and controls")


if __name__=='__main__':
    score(json.loads(Path('readings.json').read_text()))

