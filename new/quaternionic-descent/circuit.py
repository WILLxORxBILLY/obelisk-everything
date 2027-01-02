"""OpenQASM 2.0 fixtures and exact integer simulation for the physical-slot tests.
Usage: python3 -B circuit.py /path/to/obelisk-lang [new-output-directory]
Optional --draw N adds fresh causal and process settings to that directory.
"""
import argparse
import json
import re
from collections import Counter
from fractions import Fraction
from hashlib import sha256
from pathlib import Path
from secrets import choice, randbelow

from bank import here, B, V, actors, axes, eta, q
from calibration import D, J, X, Z, theta
from enact import file as native

assert __debug__
ROUTE = 4
H = [('h', ROUTE)]
CUT = [('barrier',)]


def grade(t, control=False, bit=None):
    """Chronological gate list. Global scalar ignored only on unconditional calls."""
    gates = []
    sign = theta(t) if bit is None else theta(t)^bit
    if control and sign:
        gates.append(('z', ROUTE))
    for op, mask in [('z', Z[t]), ('x', X[t])]:
        for i in range(4):
            if mask>>i & 1:
                gates.append(('c'+op,ROUTE,i) if control else (op,i))
    return gates


def pulse(a):
    """Real positive R_a exactly, including the common sign convention."""
    assert a in actors
    j = next(i for i in range(4) if (X[a]&Z[a])>>i & 1)
    c = [(op,j,i) for op,m in [('cx',X[a]),('cz',Z[a])]
         for i in range(4) if i!=j and m>>i & 1]
    core = [('z',j),('h',j)]
    return c[::-1]+(core[::-1] if theta(a) else core)+c


def balanced(x, p=39, *, slip=0, record=False, displaced=False):
    """One coherent order comparison. x is used ONLY inside the barriers."""
    w = grade(p,True)
    source = pulse(x)+CUT+pulse(x) if not displaced else []
    arm = w + CUT + source + CUT + [('x',ROUTE)] + w + [('x',ROUTE)]
    return H+arm+([('cx',ROUTE,5)] if record else [])+([('z',ROUTE)] if slip else [])+H


def bracket(a, s, v, body, maps, signs):
    """J_v (J_s)^b to input, then inverted and transported after the source."""
    before = grade(s, True)+grade(v)
    transported = grade(maps[a][s], True, signs[a][s])+grade(maps[a][v])
    return before+ CUT +body+ CUT +transported[::-1]


def process(word, probes, baselines, maps, signs, bodies=None):
    if bodies is None:
        bodies = [pulse(a) for a in word]
    return H+sum((bracket(a,s,v,body,maps,signs)
                  for a,s,v,body in zip(word,probes,baselines,bodies,strict=True)),[])+H


def pad(ops,flip):
    """Blind the X readout by a trusted last-minute Z on the private route."""
    assert ops[-1:]==H and flip in (0,1)
    return ops[:-1]+CUT+[('z',ROUTE)]*flip+H


def wires(ops):
    return 1+max(i for op in ops for i in op[1:])


def assembly(ops):
    size = wires(ops)
    code = ['OPENQASM 2.0;', 'include "qelib1.inc";',f'qreg q[{size}];','creg result[1];']
    for op,*idx in ops:
        line = 'barrier q' if op=='barrier' else op+' '+','.join(f'q[{i}]' for i in idx)
        code.append(line+';')
    return '\n'.join(code+['measure q[4] -> result[0];',''])


def parse(src):
    """Parse the emitted subset independently. Includes all barriers and the measurement."""
    lines = src.splitlines()
    assert lines[:2] == ['OPENQASM 2.0;', 'include "qelib1.inc";']
    n = int(re.fullmatch(r'qreg q\[(\d+)\];',lines[2])[1])
    assert lines[3]=='creg result[1];' and lines[-1]=='measure q[4] -> result[0];'
    out=[]
    for line in lines[4:-1]:
        if line=='barrier q;':
            out+=CUT
        else:
            op,params=line[:-1].split()
            args=tuple(int(re.fullmatch(r'q\[(\d+)\]',arg)[1]) for arg in params.split(','))
            assert line.endswith(';') and op in ('h','z','x','cx','cz')
            assert len(args)==1+op.startswith('c') and len(set(args))==len(args) and max(args)<n
            out.append((op,*args))
    assert n==wires(out)
    return out


def simulate(ops, basis=0):
    """Return integer state amplitudes, denominator sqrt(2^h)."""
    v={basis:1}
    h=0
    for gate in ops:
        if gate[0]=='barrier':
            continue
        r = {}
        op = gate[0][-1]
        t = 1<<gate[-1]
        for i,c in v.items():
            if len(gate)==3 and not i>>gate[1]&1:
                r[i]=c
            elif op=='h':
                r[i&~t]=r.get(i&~t,0)+c
                r[i|t]=r.get(i|t,0)+(-c if i&t else c)
            elif op=='z':
                r[i]=-c if i&t else c
            else:
                assert op=='x'
                r[i^t]=c
        h+=int(op=='h')
        v={i:c for i,c in r.items() if c}
    assert sum(c*c for c in v.values())==1<<h
    return v,h


def prob1(ops, basis=0):
    v,h=simulate(ops,basis)
    return Fraction(sum(c*c for i,c in v.items() if i>>ROUTE&1),1<<h)


def check_native(exe):
    raw=native(exe,'native-bank.obl')
    maps=dict(zip(actors,raw['whole']['transitions'],strict=True))
    signs={a:raw[f'd{a}'] for a in actors}
    for t in V:
        for i,(j,s) in enumerate(J[t]):
            assert simulate(grade(t,True),i|16)==({j|16:s},0)
    for a in actors:
        for i,(j,s) in enumerate(J[a]):
            assert i!=j and simulate(pulse(a),i)==({i:1,j:s},1)
        for t in V:
            assert raw[f'b{a}'][t]==B(a,t)
            assert maps[a][t]==t^(a if B(a,t) else 0)
            assert signs[a][t]==B(a,t)*eta(a,t)
    # Native comparator determines the random test, not expected simulated output.
    hist=Counter()
    for x in actors:
        for p in actors:
            result=prob1(balanced(x,p))
            assert result==raw[f'b{p}'][x]
            hist[int(result)]+=1
    print('balanced ordered pairs',sorted(hist.items()))
    for x in (1,7):
        for i in D:
            assert prob1(balanced(x,record=True),i)==Fraction(1,2)
            assert prob1(balanced(x,displaced=True),i)==0
            assert prob1(balanced(x,displaced=True,slip=B(x,39)),i)==B(x,39)
            assert prob1(balanced(x,slip=True),i)==1-B(x,39)
    print('route record, empty socket and phase reversal on 32 basis tests each')
    counts=Counter(sum(raw[f'b{a}'][g] for a in actors) for g in V if g)
    assert counts=={56:120,64:135}
    assert all(sum(raw[f'b{a}'][g] for a in actors)==64-8*q(g) for g in V if g)
    print('native one-fault detection counts',sorted(counts.items()))
    # Two probe menus decode the three one-position masses for every pure fault.
    for g in V:
        c=Fraction(sum(1-2*raw[f'b{a}'][g] for a in actors),120)
        u=Fraction(sum(1-2*B(g,a) for a in V),256)
        assert (u,(1-u+15*(c-u))/2,(1-u-15*(c-u))/2)==(int(g==0),q(g),int(g!=0 and not q(g)))
    return maps, signs


def fixtures(maps, signs):
    for s in actors:
        # Distinguish two individually wrong pulses which cancel at the endpoint.
        for v in (0,6,39):
            check=process([1,1],[s,s],[v,v],maps,signs)
            assert prob1(check)==0
    source=[pulse(1)+grade(1),grade(1)[::-1]+pulse(1)]
    assert [B(s,1) for s in [1,2]]==[0,1]
    for i in D:
        assert simulate(sum(source,[]),i)==simulate(pulse(1)*2,i)
        assert prob1(process([1,1],[1,2],[6,39],maps,signs,source),i)==1
    for checks in ([2,0],[0,2]):
        assert prob1(process([1,1],checks,[6,39],maps,signs,source))==1
    print('endpoint twins separated on 16 basis inputs')
    # Replace the pair of opposite slips by one coherent memory bit. With no
    # intervention the memory returns to blank and even the joint unitary agrees.
    slipped=[tuple(5 if i==ROUTE else i for i in op) for op in grade(1,True)]
    pairmem=[[('h',5)]+pulse(1)+slipped,slipped[::-1]+pulse(1)+[('h',5)]]
    for i in D:
        left,h=simulate(sum(pairmem,[]),i)
        right,k=simulate(pulse(1)*2,i)
        assert h==k+2 and left=={j:2*x for j,x in right.items()}
    for s in (1,2):
        for t in (1,2):
            pr=prob1(process([1,1],[s,t],[6,39],maps,signs,pairmem))
            assert pr==Fraction(B(1,s)^B(1,t),2)
    # Omission in a one-pulse socket is a coherent identity/actor error in the
    # interaction picture. Twirling gives loss 28/120 when the actor is charged.
    lost=sum(prob1(process([1],[s],[0],maps,signs,[[]])) for s in actors)
    assert lost==28
    print('omitted positive pulse, mean loss',lost/120)
    for a in actors:
        assert prob1(process([a],[39],[6],maps,signs))==0
    examples={'cold':balanced(1), 'hot':balanced(7), 'record':balanced(7,record=True),
              'clean':process([1,1],[1,2],[6,39],maps,signs),
              'twins':process([1,1],[1,2],[6,39],maps,signs,source),
              'memory':process([1,1],[1,2],[6,39],maps,signs,pairmem),
              'eight':process(axes,actors[:8],[7,4,0,34,65,216,42,101],maps,signs)}
    for name,ops in examples.items():
        src=assembly(ops)
        readback=parse(src)
        assert readback==ops
        result=prob1(readback)
        assert result=={'cold':0,'hot':1,'record':Fraction(1,2),'clean':0,'twins':1,'memory':Fraction(1,2),'eight':0}[name]
        assert prob1(parse(assembly(pad(ops,0))))==result
        assert prob1(parse(assembly(pad(ops,1))))==1-result
        assert (here/'circuit-fixtures'/(name+'.qasm')).read_text()==src
        print(name,'qubits',wires(ops),'gates',len([g for g in ops if g[0]!='barrier']),
              'P(1)',result,sha256(src.encode()).hexdigest())


def draw(out,n,maps,signs):
    # Offline settings for a test facility, never a physical transcript.
    out.mkdir()
    key=[]
    for i in range(n):
        x=choice((1,7))
        pair_flip,word_flip=randbelow(2),randbelow(2)
        (out/f'pair-{i}.qasm').write_text(assembly(pad(balanced(x),pair_flip)))
        probes=[choice(actors) for _ in axes]
        baseline=[randbelow(256) for _ in axes]
        (out/f'word-{i}.qasm').write_text(assembly(pad(process(axes,probes,baseline,maps,signs),word_flip)))
        key.append(dict(pair=x,expected=B(x,39),word=axes,checks=probes,masks=baseline,
                        pair_flip=pair_flip,word_flip=word_flip))
    (out/'settings.json').write_text(json.dumps(key,indent=2)+'\n')


if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('exe')
    p.add_argument('output',type=Path,nargs='?')
    p.add_argument('--draw',type=int,default=1)
    args=p.parse_args()
    maps,signs=check_native(args.exe)
    fixtures(maps,signs)
    if args.output:
        assert args.draw>0
        draw(args.output,args.draw,maps,signs)
