"""Blinded balanced-order tester, single and grouped pulse cuts."""
import argparse
import csv
import json
from math import isqrt
from fractions import Fraction
from functools import cache
from hashlib import sha256
from itertools import product
from pathlib import Path
from secrets import choice, randbelow
from bank import B, V, actors, here
from circuit import (D, H, CUT, ROUTE, grade, pulse, pad, assembly, parse, simulate,
                     check_native, wires)
from circuit_score import tail, upper
assert __debug__
FLIP = [('x', ROUTE)]
MINUS = [('z', ROUTE)]
PHASE = [('cz', ROUTE, 5), ('cx', ROUTE, 5)]
PAIRS = [(a,b) for a in actors for b in actors if B(a,b)]
ZERO = [(0,0,0)]*6
TEST = [(6,39,1),(3,12,2),(245,235,3),(128,7,0),(19,41,2),(88,230,1)]


def orders(a,b,grouped=False):
    c=a^b
    assert a in actors and b in actors and c in actors and B(a,b)
    return [k for k in [(a,a),(b,c),(c,b)] for _ in range(1 if grouped else 2)]


def syndrome(a,b,settings):
    return sum(B(x,u)+B(y,v) for (x,y),(u,v,_) in
               zip(orders(a,b,True),settings,strict=True))%2


def readback(src):
    """Check qelib1 syntax in our subset, extending circuit.parse by ch."""
    tag=[line.startswith('ch ') for line in src.splitlines()[4:-1]]
    ops=parse(src.replace('ch ','cx '))
    return [('ch',*g[1:]) if ch else g for ch,g in zip(tag,ops,strict=True)]


# The extra bit encodes a coefficient times sqrt(2), not a physical wire.
ROOT=1<<10

def amplitudes(ops,basis=0):
    """Exact sparse amplitudes (a+b sqrt(2))/sqrt(2)^h. Bare keys carry a."""
    assert wires(ops)<=10 and basis<ROOT
    if not any(op[0]=='ch' for op in ops):
        return simulate(ops,basis)
    state={basis:1}
    h=0
    for gate in ops:
        name=gate[0]
        if name=='barrier':
            continue
        bit=1<<gate[-1]
        ctrl=1<<gate[1] if len(gate)==3 else 0
        out={}
        if name[-1]=='h':
            h+=1
            for i,c in state.items():
                if ctrl and not i&ctrl:
                    out[i^ROOT]=2*c if i&ROOT else c
                else:
                    lo=i&~bit
                    hi=i|bit
                    out[lo]=out.get(lo,0)+c
                    out[hi]=out.get(hi,0)+(-c if i&bit else c)
            state={i:c for i,c in out.items() if c}
        elif name[-1]=='z':
            state={i:-c if (not ctrl or i&ctrl) and i&bit else c for i,c in state.items()}
        else:
            assert name[-1]=='x'
            state={i^bit if not ctrl or i&ctrl else i:c for i,c in state.items()}
    assert sum(c*c*(2 if i&ROOT else 1) for i,c in state.items())==1<<h
    assert sum(c*state.get(i^ROOT,0) for i,c in state.items())==0
    return state,h


def passes(ops,basis=0):
    state,h=amplitudes(ops,basis)
    one={i:c for i,c in state.items() if i>>ROUTE&1}
    assert sum(c*one.get(i^ROOT,0) for i,c in one.items())==0
    return Fraction(sum(c*c*(2 if i&ROOT else 1) for i,c in one.items()),1<<h)


@cache
def controlled(a):
    # Keep the conjugating Cliffords unconditional. Only gate the pivot H and Z.
    return [('c'+op,ROUTE,*args) if op in ('h','z') else (op,*args)
            for op,*args in pulse(a)]


def mux(left,right):
    return FLIP+left+FLIP+right


@cache
def ideal(a,b):
    return mux(controlled(a),controlled(b))


def schedule(a,b,settings,maps,signs,mode='ideal',grouped=False):
    gates=H.copy()
    for j,((x,y),(u,v,m)) in enumerate(zip(orders(a,b,grouped),settings,strict=True)):
        assert u in V and v in V and m in range(4)
        pre=mux(grade(u,True),grade(v,True))
        post=pre if grouped else mux(grade(maps[x][u],True,signs[x][u]),
                                     grade(maps[y][v],True,signs[y][v]))
        body=ideal(x,y)*(2 if grouped else 1)
        if mode=='rogue':
            body=MINUS if j==0 else []
        elif mode=='idle':
            body=[]
        elif mode=='miss' and j==0:
            body=[]
        elif mode=='switch' and j<2:
            body=body+FLIP
        elif mode=='split' and j<2:
            body=body+H
        elif mode=='record' and j==0:
            body=body+[('cx',ROUTE,6)]
        else:
            assert mode in ('ideal','miss','switch','split','record')
        gates+=pre+PHASE*m+CUT+body+CUT+(PHASE*m)[::-1]+post[::-1]
    if wires(gates)==5:
        gates+=[('x',5)]*2
    return gates+H


def sweep(maps,signs):
    for x in actors:
        for i in D:
            assert amplitudes(controlled(x),i)==({i|ROOT:1},1)
            assert amplitudes(controlled(x),i|16)==simulate(pulse(x),i|16)
    print('controlled pulse columns',len(actors)*32,flush=True)
    assert len(PAIRS)==6720
    for a,b in PAIRS:
        assert passes(schedule(a,b,TEST,maps,signs))==1
        assert passes(schedule(a,b,TEST[:3],maps,signs,grouped=True))==1^syndrome(a,b,TEST[:3])
    print('ideal ordered charged triples in both versions',len(PAIRS),flush=True)


def controls(maps,signs):
    def run(settings,mode):
        return schedule(1,2,settings,maps,signs,mode)
    for mode in ('ideal','rogue','switch','split','miss'):
        assert all(passes(run(ZERO,mode),i)==1 for i in D)
    # For an idle diagonal socket, a bracket reduces to I for B=0 and J for B=1.
    reps={}
    for a in (1,2,3):
        reps[a]=[next(v for v in V if B(v,a)==j) for j in range(2)]
        assert sum(B(v,a) for v in V)==128
        for v in V:
            ops=grade(v,True)+grade(maps[a][v],True,signs[a][v])[::-1]
            expected=grade(a,True) if B(a,v) else []
            for i in D:
                assert simulate(ops,i|16)==simulate(expected,i|16)
    # m cancels locally. The 12 balanced grade classes are independent.
    probs=[]
    for bits in product(range(2),repeat=12):
        settings=[(reps[x][bits[2*j]],reps[y][bits[2*j+1]],0)
                  for j,(x,y) in enumerate(orders(1,2))]
        probs.append(passes(run(settings,'rogue')))
    assert sum(probs)==2016
    print('idle with route minus, unscreened 1, screened pass',sum(probs)/4096,
          'score',2*sum(probs)/4096-1,flush=True)
    # One missing common pulse, all other slots ideal.
    lost=[]
    for u,v in product(reps[1],repeat=2):
        lost.append(passes(run([(u,v,3)]+TEST[1:],'miss')))
    assert sum(lost)/4==Fraction(3,4)
    print('missing first pulse, pass',sum(lost)/4)
    # Only slots zero and one can switch routes. All other phase masks cancel.
    for mode,expected in [('switch',0),('split',Fraction(1,4))]:
        for pattern in (TEST,ZERO):
            samples=[]
            for m,n in product(range(4),repeat=2):
                settings=[(u,v,(m,n)[j] if j<2 else r)
                          for j,(u,v,r) in enumerate(pattern)]
                samples.append(passes(run(settings,mode)))
            assert 2*sum(samples)/16-1==expected
        print(mode,'two phase masks, averaged score',expected)
    assert all(passes(run(TEST,'record'),i)==Fraction(1,2) for i in D)
    assert all(passes(run([(0,0,m),(0,0,n)]+ZERO[2:],'switch'))==1
               for m,n in product([0,2],repeat=2))
    print('double switch with signs alone, no data masks, pass 1')
    print('complete branch record, pass 1/2')
    grouped=[(u,39,2) for u in V]
    raw=[passes(schedule(1,2,[s]+TEST[1:3],maps,signs,'rogue',True)) for s in grouped]
    assert set(raw)=={1}
    assert sum(syndrome(1,2,[s]+TEST[1:3]) for s in grouped)==128
    print('grouped direct minus, raw one 1, scored pass 1/2')


def examples(maps,signs):
    cases=[
        ('ordered', 2, TEST,'ideal',False,1),
        ('drive-minus',2,ZERO,'rogue',False,1),
        ('drive-minus-tested',2,TEST,'rogue',False,0),
        ('switch',2,TEST,'switch',False,0),
        ('split',2,TEST,'split',False,Fraction(1,2)),
        ('record',2,TEST,'record',False,Fraction(1,2)),
        ('double',2,TEST[:3],'ideal',True,1),
        ('double-reverse',3,TEST[:3],'ideal',True,0),
    ]
    previous=None
    for name,b,settings,mode,grouped,result in cases:
        ops=schedule(1,b,settings,maps,signs,mode,grouped)
        src=assembly(ops)
        read=readback(src)
        assert read==ops and passes(read)==result
        assert passes(readback(assembly(pad(ops,1))))==1-result
        if grouped:
            split=src.split('barrier q;')
            assert len(split)==7
            if previous is not None:
                assert previous==split[::2]
            previous=split[::2]
        assert (here/'balanced-fixtures'/(name+'.qasm')).read_text()==src
        print(name,'wires',wires(ops),'gates',sum(o[0]!='barrier' for o in ops),
              'raw one',result,sha256(src.encode()).hexdigest())


def draw(root,n,maps,signs,grouped):
    assert n>0
    root.mkdir(mode=0o700)
    key=[]
    verifier=[]
    commands=[]
    for j in range(n):
        a,b=choice(PAIRS)
        settings=[(randbelow(256),randbelow(256),randbelow(4)) for _ in orders(a,b,grouped)]
        flip=randbelow(2)
        ops=pad(schedule(a,b,settings,maps,signs,grouped=grouped),flip)
        src=assembly(ops)
        assert passes(readback(src))==(1^flip^(syndrome(a,b,settings) if grouped else 0))
        (root/f'trial-{j}.qasm').write_text(src)
        commands.append(dict(trial=j,a=a,b=b))
        # Alternating QASM fragments delimit the chronological tester and slots.
        # No inner pulse schedule or source label reaches the tester packet.
        fragments=src.split('barrier q;')
        assert len(fragments)==2*len(settings)+2
        segments=fragments[:-1:2]+[fragments[-1]]
        if grouped:
            other=assembly(pad(schedule(1,2,settings,None,None,grouped=True),flip))
            blocks=other.split('barrier q;')
            assert segments==blocks[:-1:2]+[blocks[-1]]
        verifier.append(dict(trial=j,segments=segments))
        key.append(dict(a=a,b=b,settings=settings,flip=flip))
    (root/'source.json').write_text(json.dumps(dict(grouped=grouped,commands=commands),indent=2)+'\n')
    (root/'verifier.json').write_text(json.dumps(dict(grouped=grouped,shots=verifier),indent=2)+'\n')
    (root/'settings.json').write_text(json.dumps(dict(grouped=grouped,trials=key),indent=2)+'\n')


def message_lower(n,k,tv,alpha):
    """Invert nested grouped one-message nulls under a per-shot dimension bound."""
    assert 0<alpha<1 and 0<=tv<=1 and 0<=k<=n and n
    size=len(PAIRS)
    lo,hi=1,size
    while lo<hi:
        m=(lo+hi)//2
        cap=min(Fraction(1),Fraction(size+m,2*size)+tv)
        if tail(n,k,cap)<=alpha:
            lo=m+1
        else:
            hi=m
    return lo


def score(root,path,tv,alpha=None):
    design=json.loads((root/'settings.json').read_text())
    grouped=design['grouped']
    assert type(grouped)==bool and design['trials'] and 0<=tv<=1
    with path.open(newline='') as stream:
        rows=list(csv.DictReader(stream))
    n=len(rows)
    k=0
    for i,(config,row) in enumerate(zip(design['trials'],rows,strict=True)):
        assert set(row)=={'trial','bit'} and row['trial']==str(i) and row['bit'] in ('0','1','lost')
        a,b,settings,flip=(config[name] for name in ('a','b','settings','flip'))
        assert flip in (0,1) and len(settings)==len(orders(a,b,grouped))
        assert all(u in V and v in V and m in range(4) for u,v,m in settings)
        bit=1^flip^(syndrome(a,b,settings) if grouped else 0)
        k+=int(row['bit']==str(bit))
    caps=[0,Fraction(1,6720),0] if grouped else [Fraction(1,64),Fraction(1213,71680),Fraction(1,2)]
    print('Grouped' if grouped else 'Individual',k,'of',n,'model-conditional successes')
    if alpha is not None:
        assert grouped, 'Dimension inference needs grouped commands'
        lower=message_lower(n,k,tv,alpha)
        print('Separate one-sided confidence',1-alpha,'lower limit for classical or unassisted dimension',
              lower,'or entanglement-assisted dimension',1+isqrt(lower-1))
    for name,c in zip(('data idle','detached command','specified idle slot'),caps,strict=True):
        p=min(Fraction(1),(Fraction(1)+c)/2+tv)
        value=tail(n,k,p)
        print(name,'conditional cap',p,'tail ≤',upper(value),'Bonferroni ≤',upper(min(3*value,1)))


if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('exe')
    parser.add_argument('directory',nargs='?',type=Path)
    parser.add_argument('--draw',type=int)
    parser.add_argument('--grouped',action='store_true')
    parser.add_argument('--score',type=Path)
    parser.add_argument('--alpha',type=Fraction)
    parser.add_argument('--tv',type=Fraction,default=Fraction(0))
    args=parser.parse_args()
    maps,signs=check_native(args.exe)
    if args.score:
        assert args.directory and not args.draw and not args.grouped
        score(args.directory,args.score,args.tv,args.alpha)
    elif args.draw is not None:
        assert args.directory
        draw(args.directory,args.draw,maps,signs,args.grouped)
    else:
        assert not args.directory and not args.grouped
        sweep(maps,signs)
        controls(maps,signs)
        examples(maps,signs)
        p=Fraction(169,210)
        alpha=Fraction(1,20)
        assert p**14<alpha<p**13
        assert message_lower(14,14,0,alpha)==4131
        assert message_lower(40,40,0,alpha)==5751
        assert message_lower(40,0,0,alpha)==message_lower(40,40,1,alpha)==1
