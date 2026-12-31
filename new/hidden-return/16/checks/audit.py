"""No constructor imports. Recompute cyclic prices, interpolants and selective labels."""
import json
from fractions import Fraction as Q
from itertools import product
from collections import Counter
def load(n):return json.load(open('data/'+n+'.json'))
def verify(d,period,truth):
    w=[Q(0)]*(10+period);mass=0
    for s,a,c,b in d:
        n=len(a);assert n==len(c)==len(b) and period%n==0
        def p(u,v,h):return Q(sum(1 if u[i]==v[(i+h)%n] else -1 for i in range(n)),n)
        z=[p(a,c,0),p(a,b,0),p(b,c,0)]
        z+=[p(u,v,1) for u,v in ((b,b),(a,a),(c,c),(a,b),(c,b),(b,a),(b,c))]
        z+=[p(a,c,j) for j in range(period)]
        mass+=Q(s);assert Q(s)>0
        w=[x+y*Q(s) for x,y in zip(w,z)]
    assert mass==1 and w==list(map(Q,truth))+[Q(truth[0])]*period
v=load('residual')
for key,rs in v['bernstein'].items():
    for r in rs:
        verify(r['plan'],12,r['x'])
        assert all((c*3)[2:2+len(c)]==c for _,a,c,b in r['plan'])
for r in v['samples']:
    p=r['p'];u=Q(5,p)
    verify(r['plan'],2*p,r['x'])
    y=list(map(Q,r['x']));z=list(map(Q,r['no']))
    assert y[9]-z[9]==Q(1,p*p)
    BC={}
    for key,rs in v['bernstein'].items():
        BC[key]=[sum(Q(a['x'][i])*b for a,b in zip(rs,[(1-u)**2,2*u*(1-u),u**2])) for i in range(10)]
    assert all(BC['ci'][j]==y[j] and BC['minus'][j]==z[j] for j in range(10) if j!=7)
    h=Q(1,4*(p-1))
    assert all((1-h)*y[j]+h*BC['g'][j]==z[j] for j in range(10) if j!=2)
    assert BC['g'][7]==BC['g'][9]==y[7]
print('Every lag verified. All three pairs of residual entries lift separately on the impossible targets.')
A=load('aperture')
for k,a in A.items():
    for m in [a,a['select']]:
        G=m['gates'];n=m['total']
        for row in G.values():assert sorted(row)==list(range(n))
        d=[];reached={0};bad=set()
        for j in m['jobs']:
            d.append(len(reached))
            bad={G[l][x] for x in bad for l in G}|{G['!'][x] for x in reached}
            reached={G[l][x] for x in reached for l in ('F' if j<0 else '01')}
            assert not reached&bad
        d.append(len(reached));assert d==m['levels'] and sum(d)==n
        assert sum(sum(d[:i+1]) for i in range(len(d)))==m['autonomous']
        vals={}
        for x in product([0,1],repeat=10):
            e=0
            for j in m['jobs']:e=G['F' if j<0 else str(x[j])][e]
            v=tuple(sum(b*u for b,u in zip(row,x)) for row in m['rows'])
            vals.setdefault(e,[]).append((x,v))
        assert all(len(set(v for x,v in w))==1 for w in vals.values())
        assert len({w[0][1] for w in vals.values()})==d[-1]
        assert sum(len(w)**2 for w in vals.values())==Q(m['score'])*1024**2
        B=Counter(str(Q(sum(1-2*x[0]*x[8]*x[9] for x,v in w),len(w))) for w in vals.values())
        assert dict(B)==m['bias']
print('16 gate sets, 16384 forward readings, arbitrary junk suffixes, signed leaves and reference overlaps verified')

# Build the autonomous machine independently on age-tagged copies.
for row in A.values():
    for a in [row,row['select']]:
        d=a['levels'];T=len(d)-1
        states=[(i,j) for i in range(T+1) for j in range(sum(d[:i+1]))]
        assert len(states)==a['autonomous']
        index={v:j for j,v in enumerate(states)}
        maps={}
        for l in 'F01!':
            D={}
            for s,(i,j) in enumerate(states):
                if i==T:continue
                if j<sum(d[:i]) or l=='!':k=j
                elif l in ('F' if a['jobs'][i]<0 else '01'):k=a['gates'][l][j]
                else:continue
                D[s]=index[i+1,k]
            assert len(set(D.values()))==len(D)
            D.update(zip(sorted(set(range(len(states)))-D.keys()),sorted(set(range(len(states)))-set(D.values()))))
            assert sorted(D.values())==list(range(len(states)))
            maps[l]=D
        clean={0};failed=set()
        for i,j in enumerate(a['jobs']):
            failed={M[x] for x in failed for M in maps.values()}|{maps['!'][x] for x in clean}
            clean={maps[l][x] for x in clean for l in ('F' if j<0 else '01')}
            assert not failed&clean and len(clean)==d[i+1] and len(failed)==sum(d[:i+1])
            assert all(states[x][0]==i+1 for x in failed|clean)
print('All 16 self-stopping carriers complete to permutations and attain the age lower bound')
