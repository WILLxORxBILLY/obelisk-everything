"""Exact finite checks for the terminal continuity certificate. No quantum SDK."""
from collections import Counter
from fractions import Fraction as F
from hashlib import sha256
from itertools import combinations
import json
from pathlib import Path
from subprocess import check_output
import sys
from bank import V, B, q, axes, actors, eta, profile, span, here
assert __debug__

def native(exe):
    def run(file):
        pkt=json.loads(check_output([exe,'run',here/file]))
        p=pkt['payload']
        assert p['input']['source_sha256']==sha256((here/file).read_bytes()).hexdigest()
        packed=json.dumps(p,sort_keys=True,separators=(',',':'),ensure_ascii=False).encode()
        assert sha256(packed).hexdigest()==pkt['sha256']
        assert p['result']['all_satisfied'] and all(j['satisfied'] for j in p['result']['judgments'])
        return p['result']['values']
    out=run('native-bank.obl')
    compiled=out['whole']
    assert compiled['class_of']==list(V) and compiled['is_reversible']
    moves=dict(zip(actors,compiled['transitions'],strict=True))
    for a,T in moves.items():
        assert T==[x^a if B(a,x) else x for x in V]
        assert out[f'd{a}']==[B(a,x)*eta(a,x) for x in V]

    src=(here/'native-bank.obl').read_text().split('case bank =')[0]
    src+='case probes = ['+', '.join(f'g{x}' for x in V)+']\n'
    for x in V:src+=f'read mu{x} = compare(g{x}, probes)\n'
    src+='''# A compensating frame inserted at one location and removed at the next.
# The middle grade distinguishes the two histories exactly after a hit.
case before = [g0, g1]
case after = [turn(g2,g0), turn(g2,g1)]
read baseline = compare(g1,before)
read shown = compare(g1,after)
refute covers(baseline,shown)
refute force(baseline,0,shown)
prove covers([baseline,shown],shown)
'''
    for i,w in enumerate((A7,A6)):
        src+=f'case chain{i} = ['+', '.join(step(x,w) for x in V)+']\n'
        for a in axes:
            src+=f'read chain{i}x{a} = compare(g{a}, chain{i})\n'
    assert (here/'continuity.obl').read_text()==src
    v=run('continuity.obl')
    assert v['baseline']==[0,0] and v['shown']==[0,1]
    mu=[v[f'mu{x}'] for x in V]
    assert all(mu[x]==[B(x,c) for c in V] and sum(mu[x])==128*bool(x) for x in V)
    assert len(set(map(tuple,mu)))==256
    for i,w in enumerate((A7,A6)):
        T=compose(w,moves)
        for a in axes:assert v[f'chain{i}x{a}']==[B(a,x) for x in T]
    print('Native twin',v['baseline'],v['shown'],'all 65536 mask entries, both representative actions')
    return moves,mu,{a:out[f'd{a}'] for a in actors}

def step(x,w):
    s=f'g{x}'
    for a in w:s=f'turn(g{a},{s})'
    return s

def compose(w,moves):
    P=list(V)
    for a in w:P=[moves[a][x] for x in P]
    return P

Q=actors
S=[x for x in V if x and not q(x)]
A7=[140,43,211,162,141,157,64]
A6=[68,110,187,142,124,157]
designs=[
 [(1,[])],
 [(1,[224])],
 [(1,[68,2])],
 [(1,[140,176,64])],
 [(8,[203,78,230,202]),(9,[207,113,48,104])],
 [(6,[97,232,116,209,229]),(11,[49,94,5,200,103])],
 [(5,[68,76,104,197,34,113]),(12,[218,197,97,42,138,68])],
 [(1,A7),(1,A6)]]

def check_orbits(moves):
    for group,degree in ((Q,56),(S,64)):
        for key,count in [(0,len(group)-1-degree),(1,degree),(2,1)]:
            start=next((x,y) for x in group for y in group if (2 if x==y else B(x,y))==key)
            todo=[start]
            seen={start}
            for x,y in todo:
                for a in axes:
                    p=moves[a][x],moves[a][y]
                    if p not in seen:
                        seen.add(p)
                        todo.append(p)
            assert len(seen)==len(group)*count
    assert all(B(x,y)==B(y,x) and B(x,y)==(eta(x,y)^eta(y,x)) for x in V for y in V)
    assert len({a^b for a in Q for b in Q})==256
    assert all(sum((-1)**B(g,a) for a in Q)==(8 if q(g) else -8) for g in V if g)
    print('Six ordered pair orbits under original eight, masks reach every grade')

def spectrum(w,moves):
    P=compose(w,moves)
    return tuple(sum(x==P[x] for x in u) for u in [Q,S])+tuple(sum(B(x,P[x]) for x in u) for u in [Q,S])

def check_designs(moves):
    lower=[F(1),F(8,15),F(4,15),F(2,15),F(1,17),F(7,255),F(1,85),F(1,120)]
    for k,weights in enumerate(designs):
        assert max(len(w) for n,w in weights)==k
        total=sum(n for n,w in weights)
        spec=[spectrum(w,moves) for n,w in weights]
        a,b,c,d=(sum(F(n,total)*h[i] for (n,w),h in zip(weights,spec)) for i in range(4))
        entry=[a/120,c/(120*56),(120-a-c)/(120*63),
               b/135,d/(135*64),(135-b-d)/(135*70)]
        assert max(entry)==lower[k]
        if k==7:
            assert entry==[F(1,120)]*3+[F(1,135)]*3
            assert [len(w) for n,w in weights]==[7,6]
        print('depth',k,'count tables',spec,'largest pair probability',str(max(entry)))
    for k in range(4):
        assert min((120+8*(2*(r+(r==3))-2**r+1))//2**r for r in range(k+1))==lower[k]*120

def check_attacks():
    # Tagged Pauli attacks with real dephasing and complex dephasing subspaces.
    real=span([6,9,105,151])
    complex_=span([6^33,9,105,151])
    for U,r in [(real,F(5,72)),(complex_,F(151,2160)),(list(V),F(3,256))]:
        if U!=list(V):
            assert len(U)==16 and not any(B(x,y) for x in U for y in U)
        val=sum(F(1,1 if x==0 else 120 if q(x) else 135) for x in U)/len(U)
        assert val==r
        print('tagged mask populations',len(U),sum(q(x) for x in U),'exact pass',str(val))

def coherent(moves,mu,signs):
    # Two coherent opposite memory kicks. The cross term survives without masking.
    x=1
    cases=Counter()
    for a,T in moves.items():
        z=T[x]
        for c in V:
            # Twice the two-wire action relative to the known ideal. Trace index
            # zero selects the ideal Choi vector, with the memory left untouched.
            flip=(-1)**(signs[a][x]^mu[x][c])
            weight=Counter()
            weight[(0,0)]+=1
            weight[(z,1)]+=flip
            weight[(x,1)]-=1
            weight[(x^z,0)]-=flip*(-1)**eta(x,z)
            assert sum(y*y for y in weight.values())==4
            cases[weight[0,0]**2]+=1
    result=F(sum(y*n for y,n in cases.items()),4*sum(cases.values()))
    assert result==(1+F(8,15))/4
    print('coherent two-slot memory score',str(result),'counts at four times probability',sorted(cases.items()))

def trial(rng):
    # Uniform static relabeling by a hyperbolic frame. Choose the same
    # number of available partners at every node of a given level.
    base=[6,33,9,18,105,106,151,255]
    image=[]
    rest=list(S)
    for left,right in [(135,64),(35,16),(9,4),(2,1)]:
        assert len(rest)==left
        u=rng.choice(rest)
        partners=[v for v in rest if B(u,v)]
        assert len(partners)==right
        v=rng.choice(partners)
        image += [u,v]
        rest=[x for x in rest if x not in (u,v) and not B(x,u) and not B(x,v)]
    change={0:0}
    for x,y in zip(base,image):
        change.update({a^x:b^y for a,b in change.items()})
    assert len(change)==len(set(change.values()))==256
    assert all(q(x)==q(change[x]) for x in V)
    c=rng.choice(V)
    if c==0: masks=[]
    elif q(c): masks=[c,c]
    else:
        a=next(a for a in Q if q(a^c))
        masks=[a,a,a^c,a^c]
    word=[change[x] for x in rng.choice([A6,A7])]
    return dict(mask_grade=c,mask_pulses=masks,rotation_pulses=word)

def sample_check(moves):
    from random import Random
    rng=Random(1337)
    data=[]
    for _ in range(64):
        u=trial(rng)
        w=u['mask_pulses']+u['rotation_pulses']
        assert set(w)<=set(Q) and len(w)<=11
        assert compose(w,moves)==compose(u['rotation_pulses'],moves)
        data.append(u)
    print('64 deterministic schedule fixtures, first',data[0])

if __name__=='__main__':
    moves,mu,signs=native(sys.argv[1])
    check_orbits(moves)
    check_designs(moves)
    check_attacks()
    coherent(moves,mu,signs)
    sample_check(moves)
