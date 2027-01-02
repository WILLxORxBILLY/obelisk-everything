"""Exact fractional edge load at D. No optimizer or float path in verification."""
from itertools import combinations, permutations
from fractions import Fraction as F
from collections import Counter
import json, sys
from pathlib import Path

assert __debug__
V = [i for i in range(32) if i.bit_count() % 2 == 0]
E = [e for e in combinations(V, 2) if (e[0]^e[1]).bit_count() == 2]
G = [{i:z^sum(1<<p[r] for r in range(5) if i>>r&1) for i in V}
     for p in permutations(range(5)) if max(p[:2]) < 2 for z in (0,3)]
def orb(b):
    return sorted(set(tuple(sorted(g[i] for i in b)) for g in G))
def reps(points):
    return [e for e in points if e == orb(e)[0]]
def expand(points, quantities, total=False):
    keys = reps(points)
    assert len(keys) == len(quantities)
    res = {f:F(x)/(len(orb(e)) if total else 1)
           for e,x in zip(keys,quantities) for f in orb(e)}
    assert sorted(res) == points
    return res
assert len(V)==16 and len(E)==80 and len(G)==24
U = reps(E)
W = [(i,) for i in V]
theta = F(67,150)
minimum = F(4541,27275)
M = expand(E,[853,1932,0,0,0,1254,318,0,288,102,41],True)
fees = expand(W,[512,1032,354,59],True)
# The dual prices and the concrete velocity are in units with denominator 1091 omitted.
def code(i,r):
    row = ((i & 28).bit_count())
    return [(3412,-413), (0,423 - 846*((i>>r)&1)),
            (0,-29 + 442*((i>>r)&1)), (164,1)][row][int(r>=2)]
x = {i:tuple(F(code(i,r),16) for r in range(5)) for i in V}
def endpoint(i,r):
    return [e for e in E if i in e and (e[0]^e[1])>>r&1]
for (i,j) in E:
    assert M[i,j] == sum(x[i][r]+x[j][r] for r in range(5) if (i^j)>>r&1)
assert sum(M.values()) == 4788 and sum(fees.values()) == 1957
assert (theta*sum(M.values())-sum(fees.values()))/1091==minimum
def slack(b):
    return 1091*(0 in b and 3 in b)+sum(fees[i,] for i in b)-sum(
            M.get(e,0) for e in combinations(b,2))
seed = {
    (12,20,24,29,30): F(1181,10910),
    (0,3,5,6,9,10,12): F(4433,490950),
    (0,3,5,6,9,10,17): F(919,49095),
    (0,5,6,9,10,12,15): F(1753,98190),
    (0,5,6,9,12,15,20): F(2489,1963800),
    (0,5,6,9,12,15,23): F(6779,392760),
    (0,5,6,9,12,15,29): F(38099,981900),
    (0,5,9,12,20,24,29): F(1673,109100),
    (5,12,15,20,23,24,29): F(11731,981900),
    (5,12,15,20,23,29,30): F(12617,490950),
}
a = {c:w for b,w in seed.items() for c in orb(b)}
A = {e:sum(w for b,w in a.items() if set(e)<=set(b)) for e in E}
t = expand(E,[F(i,490950) for i in (81738,265142,173440,115156,173440,248433,
                                   206858,148574,206858,231724,181992)])
def equilibrium(t):
    return all(sum(t[e] for e in endpoint(i,r))==4*theta for i in V for r in range(5))
assert all(w>0 and slack(b)==0 for b,w in a.items())
assert all(sum(w for b,w in a.items() if i in b)==1 for i in V)
assert A[0,3]==minimum and equilibrium(t)
assert all(0<t[e]<=A[e] and (A[e]-t[e])*M[e]==0 for e in E)
def interp():
    # Solve symmetrized incidence equations after fixing the two singleton edge orbits.
    rows = []
    for i in V:
        for r in range(5):
            rows.append([F(len(set(orb(e)) & set(endpoint(i,r)))) for e in U]+[4*theta, F(0)])
    rows.append([F(e==(0,3)) for e in U]+[minimum,F(0)])
    rows.append([F(e==(29,30)) for e in U]+[F(0),F(1)])
    for k in range(len(U)):
        i = next(i for i in range(k,len(rows)) if rows[i][k])
        rows[i],rows[k] = rows[k],rows[i]
        rows[k] = [v/rows[k][k] for v in rows[k]]
        for i in range(len(rows)):
            if i!=k:
                rows[i] = [w-rows[i][k]*v for v,w in zip(rows[k],rows[i])]
    assert all(not any(row) for row in rows[len(U):])
    return [row[-2:] for row in rows[:len(U)]]
def terms():
    # v and u here scaled by sqrt(2)
    v={i:tuple(1-2*((i>>k)&1) for k in range(5)) for i in V}
    u={i:tuple(-s*h for s,h in zip(v[i],x[i])) for i in V}
    dot=lambda a,b:sum(F(s*t,2) for s,t in zip(a,b))
    r={i:dot(v[i],u[i]) for i in V}
    d={i:dot(u[i],u[i]) for i in V}
    w={(i[0]):v for i,v in expand(W,[5,-2,F(1,4),F(1,4)]).items()}
    assert sum(w.values())==0
    z={}
    for e in E:
        i,j=e
        h=dot(v[i],u[j])+dot(v[j],u[i])
        assert h-r[i]-r[j]==M[e]
        z[e]=h*h+3*dot(u[i],u[j])-4*r[i]*r[j]-F(3,2)*(d[i]+d[j])
        assert z[e]<=0
    base=F(67,100)*sum(d.values())/16+F(14,25)*(sum(r.values())/16)**2
    base+=sum(F(46,25)*r[i]*w[i]+10*w[i]**2 for i in V)
    coeff={e:F(1,128)*z[e]+F(3,8)*(w[e[0]]+w[e[1]])*M[e] if M[e] else F(0)
           for e in E}
    return base,coeff,z
def test():
    blocks=Counter()
    for k in range(1,8):
        for b in combinations(V,k):
            h=slack(b)
            assert h>=0
            blocks[k, h==0]+=1
    assert sum(blocks.values())==26332
    print('Exact load dual. All',sum(blocks.values()),'nonempty blocks. Tight by size',
          [blocks[k,True] for k in range(1,8)])
    print('Threshold',minimum,'attained at first order by',len(a),'blocks')
    # Unphysical relaxation after symmetrizing. The two endpoints suffice by affinity.
    T=interp()
    base,coeff,z=terms()
    values=[]
    for xi in (0,1):
        y=expand(E,[q+xi*l for q,l in T])
        assert equilibrium(y)
        val=base+sum(coeff[e]*y[e] for e in E)
        assert val < -843
        values.append(val)
    print('Trial h^2 coefficients at auxiliary endpoints', *values)
    # Orbit average of an exact seven-label star. All ordered contact copayments are 18/35.
    star = (0,10,12,18,20,24,30)
    assert sum(e in E for e in combinations(star,2))==18
    assert F(18,35)>theta
    # The sharp tilted Hessian bound uses the 3/10 average of the bivector projection.
    loss=32*F(9,4)*F(5,8)*theta*F(3,10)
    assert loss==F(603,100) and F(1557,100)-loss==F(477,50)
    print('Uniform D coefficient 1557/100. Full tilt loss <=',loss,'leaves',F(477,50))
    data={'vertices':V,'threshold':str(minimum),'blocks':[[list(b),str(c)] for b,c in a.items()],
          'edges':[[i,j,str(A[i,j]),str(t[i,j]),str(M[i,j])] for i,j in E],
          'columns':['i','j','coverage','equilibrium','velocity'],
          'velocity_coefficients':{i:list(map(str,x[i])) for i in V},
          'endpoint_second_coefficients':list(map(str,values))}
    out=json.dumps(data,indent=1)+'\n'
    path=Path('stencil.json')
    if '--write' in sys.argv: path.write_text(out)
    assert path.read_text()==out
if __name__=='__main__':test()
