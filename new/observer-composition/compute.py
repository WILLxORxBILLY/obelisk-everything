"""Exact checks for Report 01. All permutation products append on the right."""
from itertools import combinations, product, permutations
from fractions import Fraction as F
from math import comb
import sys
from pathlib import Path
import json
from sympy import Matrix, eye, zeros, I, sqrt, trace, kronecker_product as kron

ix = range(5)
ident = tuple(ix)
def mul(p,q): return tuple(p[j] for j in q)
def swap(i,j): return tuple(j if x==i else i if x==j else x for x in ix)
def parity(p): return sum(p[i]>p[j] for i,j in combinations(ix,2))%2
def frame():
    v = [1,2,7,11,15]
    def b(x,y):return (((x&5)<<1 | (x&10)>>1)&y).bit_count()%2
    assert all(b(x,y)==(x!=y) for x,y in product(v,repeat=2))
    for i,j in combinations(ix,2):
        a=v[i]^v[j]
        assert [x^(a*b(a,x)) for x in v]==[v[k] for k in swap(i,j)]
    letters = {mul(swap(0,i),swap(0,j)):(i,j) for i,j in permutations(range(1,5),2)}
    group={ident:[]}
    frontier=[ident]
    while frontier:
        x=frontier.pop(0)
        for g,word in letters.items():
            y=mul(x,g)
            if y not in group: group[y]=group[x]+[word];frontier.append(y)
    assert set(group)=={p for p in permutations(ix) if not parity(p)}
    assert len(group)==60
    assert len({p[:3] for p in group})==60
    for signs in product([-1,1],repeat=5):
        assert len({mul(signs,g) for g in group})==comb(5,signs.count(1))
    return group,letters

def classical():
    rows=[]
    for k in range(6):
        values=[w for w in product((-1,1),repeat=5) if w.count(1)==k]
        n=len(values)
        m=F(2*k-5,5); c=F((2*k-5)**2-5,20)
        for i,j in combinations(ix,2):
            assert F(sum(z[i] for z in values),n)==m
            assert F(sum(z[i]*z[j] for z in values),n)==c
        rows.append(dict(k=k,states=n,mean=m,r=c))
    # Intersect each nonempty subset of the six orbits with zero mean.
    # Endpoints mix one negative and one positive orbit.
    data=[]
    for mask in range(1,64):
        sub=[r for i,r in enumerate(rows) if mask>>i&1]
        R=[(b['mean']*a['r']-a['mean']*b['r'])/(b['mean']-a['mean'])
           for a,b in combinations(sub,2) if a['mean']<0<b['mean']]
        if R:data.append(dict(ks=[r['k'] for r in sub],n=sum(r['states'] for r in sub),
                              lo=min(R),hi=max(R)))
    assert len(data)==49
    cuts=sorted({row[k] for k in ('lo','hi') for row in data})
    prices=[]
    for a,b in zip(cuts,cuts[1:]+[None]):
        for p in [a]+([] if b is None else [(a+b)/2]):
            best=min((q['n'],q['ks']) for q in data if q['lo']<=p<=q['hi'])
            prices.append(dict(p=p,n=best[0],ks=best[1],point=p==a))
    # Check the complete pair distribution for the eleven-state apparatus.
    plus=[(w,F({1:25,4:20,5:15}[w.count(1)],240))
          for w in product((-1,1),repeat=5) if w.count(1) in [1,4,5]]
    assert sum(w for z,w in plus)==1
    for i,j in product(ix,repeat=2):
        target=F(1) if i==j else F(1,4)
        for x,y in product([-1,1],repeat=2):
            assert sum(w for z,w in plus if z[i]==x and z[j]==y)==(1+x*y*target)/4
    local=[]
    for skip in ix:
        keep=[i for i in ix if i!=skip]
        dist=[(z,F(9,64) if sum(z)==0 else F(1,64)) for z in product((-1,1),repeat=4)]
        assert sum(w for _,w in dist)==1
        for i,j in combinations(range(4),2):
            for x,y in product((-1,1),repeat=2):
                assert sum(w for z,w in dist if z[i]==x and z[j]==y)==F(4-x*y,16)
        local.append(keep)
    return rows,data,prices,plus,local

def quantum(letters):
    X=Matrix([[0,1],[1,0]]); Y=Matrix([[0,-I],[I,0]]); Z=Matrix.diag(1,-1)
    G=[kron(X,eye(2)),kron(Y,eye(2)),kron(Z,X),kron(Z,Y),kron(Z,Z)]
    E=eye(4); center=sum(G,zeros(4))/5
    for i,j in product(ix,repeat=2):
        assert G[i]*G[j]+G[j]*G[i]==2*int(i==j)*E
    U={g:(G[0]-G[j])*(G[0]-G[i])/2 for g,(i,j) in letters.items()}
    for g,u in U.items():
        assert (u.H*u).expand()==E
        assert all((u.H*G[k]*u).expand()==G[g[k]] for k in ix)
    # The generator convention in the report is Heisenberg pullback.
    tests=[]
    for r in [F(-1,4), F(-1,5), F(0), F(1,4), F(1)]:
        Q=[(sqrt(1-r)*(g-center)+sqrt(1+4*r)*center).expand() for g in G]
        assert all(q.H==q and trace(q)==0 for q in Q)
        for i,j in product(ix,repeat=2):
            corr=F(1) if i==j else r
            assert (Q[i]*Q[j]+Q[j]*Q[i]).expand()==2*corr*E
            for x,y in product([-1,1],repeat=2):
                P=(E+x*Q[i])/2
                R=(E+y*Q[j])/2
                # By cyclicity and P²=P, R²=R, Tr(R P P R)=Tr(R P).
                assert (trace(R*P)/4-(1+x*y*corr)/4).expand()==0
        tests.append(r)
    return tests

if __name__=='__main__':
    assert __debug__
    group,letters=frame()
    rows,subsets,prices,plus,local=classical()
    checks=quantum(letters)
    data=dict(frame=[1,2,7,11,15],commands=[dict(pair=a,p=g) for g,a in letters.items()],
              group=[dict(p=g,word=w) for g,w in group.items()],orbits=rows,plans=subsets,
              prices=prices,positive=plus,omitted_checks=local,quantum_r=checks)
    Path(sys.argv[1] if len(sys.argv)>1 else 'data.json').write_text(json.dumps(data,indent=1,default=str)+'\n')
    print('frame 10 swaps, 12 generators, group',len(group),'words, 60 ordered triples')
    print('classical subsets 63, fair feasible',len(subsets),'all 5 deletions, all 11-state pairs')
    print('quantum exact: 12 conjugations x 5 axes, 5 x 25 x 4 sequential cells')
    for p in prices:print('point' if p['point'] else 'sample',p['p'],p['n'],p['ks'])
