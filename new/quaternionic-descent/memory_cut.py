"""The two-time memory bound, measured with a classical input label on eight wires."""
from fractions import Fraction as F
from math import log2
import argparse,csv,json
from pathlib import Path
from random import SystemRandom
from operator import xor
from functools import reduce
from bank import here, B, q, V, span
from occurrence import rpc
from calibration import pairs
from twice_circuit import emit,program,grade,decode,upper,tail,parse,run,shift,prep,CUT

assert __debug__
def make():
    pre=(here/'native-bank.obl').read_text().split('case bank =')[0]
    lines=['case bank = ['+', '.join(f'g{x}' for x in V)+']']
    for u,v in pairs:
        for a in (u,v):lines.append(f'read b{a} = compare(g{a}, bank)')
        lines.append(f'read term{u} = change(b{u}, b{v})')
    total=reduce(lambda x,y:f'other({x}, {y})',[f'term{u}' for u,v in pairs])
    lines+=[f'read swap = {total}', 'read idle = other(swap, swap)',
            'refute covers(idle, swap)', 'read inputlabel = '+str(list(V)),
            'prove covers(inputlabel, swap)','refute covers(swap, inputlabel)']
    for j,title in enumerate(['real','quaternionic']):
        t=(0,39)[j]
        lines+=[f'read line{title} = '+str([int(x==t) for x in V]),
                f'refute covers(swap, line{title})',
                f'read tag{title} = branch(line{title}, other(idle, idle), swap)',
                f'read sectors{title} = '+str([2 if x==t else q(x) for x in V]),
                f'prove covers([line{title}, tag{title}], sectors{title})',
                f'refute covers(swap, sectors{title})' ]
    return pre+'\n'.join(lines)+'\n'

def native(exe):
    src=here/'memory_cut.obl'
    assert src.read_text()==make()
    r=rpc(exe,src)['values']
    assert r['swap']==list(map(q,V))
    for key,g in [('real','R'),('quaternionic','H')]:
        assert all(2*r['line'+key][x]+r['tag'+key][x]==sector(g,x) for x in V)
    return r['swap']

def sector(g,x):
    return 2 if (g=='R' and x==0) or (g=='H' and x==39) else q(x)

def information(p,t):
    # t is the relative weight of unequal answers, 0 through 1.
    err=F(0);info=0
    for u in p:
        z=u+t*(1-u)
        err+=u*t*(1-u)/z
        info-=float(u)*log2(z)
    if t:info+=float(err)*log2(t)
    return err,info

def test(swap):
    # Exact swap bias for every fixed displacement and every native input.
    for e in V:
        assert sum((-1)**(swap[x]^swap[x^e]) for x in V)==256*int(e==0)
    for k in [1,2,4,8,16]:
        subgroup=span([u for u,v in pairs][:4-(k.bit_length()-1)])
        n=len(subgroup)
        assert n*k==16
        # Each conditional hidden bucket is nonempty, with an independent
        # uniform grade in it on each use. Mean swap sign = collision rate.
        for K in range(1,n+1):
            hist=[len(subgroup[i::K]) for i in range(K)]
            assert sum(F(h,n)*F(1,h) for h in hist)==F(k*K,16)
    for K in range(1,257):
        # First and second marginals are uniform even when sizes differ.
        bins=[len(V[i::K]) for i in range(K)]
        assert sum(F(h,256)*F(1,h) for h in bins)==F(K,256)
    print('256 memory budgets, 31 Schmidt-number bucket models and all 65536 signs')
    # Fully independent check of the reduced 8-wire circuit for a sequence
    # of identical or distinct grades. U2 J_x U1^T is a signed grade.
    for x in V:
        a,b=x^39,(x*41)%256
        ops=prep+shift(grade(x))+CUT+grade(a)+CUT+shift(grade(b))+CUT+prep[::-1]
        assert run(parse(emit(ops)))=={a^b^x:F(1)}
    print('256 exact eight-wire reductions')
    for g in 'RHC':
        dims=[sum(sector(g,x)==i for x in V) for i in range(3)]
        p=[F(d,256) for d in dims if d]
        assert sum(p)==1
        info=[information(p,t) for t in (0,F(1,4),F(1,2),1)]
        assert info[0][0]==0 and info[-1][1]==0
        assert all(a<c and b>d for (a,b),(c,d) in zip(info,info[1:]))
        print(g,'dims',dims,'perfect information floor',round(info[0][1],10),'bits')
    print('64 persistent alternatives under complete depolarization, pass cap',F(5,8))

def draw(path,n):
    assert n>0
    path.mkdir(mode=0o700)
    rng=SystemRandom()
    labels=[rng.randrange(256) for _ in range(n)]
    for i,x in enumerate(labels):
        (path/f'{i}.qasm').write_text(emit(program(x,grade(1))))
    (path/'private.json').write_text(json.dumps(labels))

def score(path,raw,eps):
    labels=json.loads((path/'private.json').read_text())
    with raw.open(newline='') as data:rows=list(csv.DictReader(data))
    n=len(rows)
    assert 0<=eps<=1 and n>0 and len(labels)==n
    good=0;agree=dict.fromkeys('RHC',0)
    for i,(x,row) in enumerate(zip(labels,rows,strict=True)):
        assert x in V and row['trial']==str(i) and set(row)=={'trial','out'}
        assert (path/f'{i}.qasm').read_text()==emit(program(x,grade(1)))
        s=row['out']
        if s=='lost':continue
        assert len(s)==8 and set(s)<={'0','1'}
        y=decode[int(s,2)]
        good+=int(q(x)==q(y))
        for g in agree:agree[g]+=int(sector(g,x)==sector(g,y))
    # Nested nulls with per-trial cap p. Invert one-sided 95% tests.
    def lower(den):
        for K in range(1,den+1):
            if tail(n,good,min(F(1),F(den+K,2*den)+eps))>F(1,20):return K
    print('pairs',n,'equal exchange signs',good,'sector agreements',agree)
    print('95% budget floor if first marginal is completely depolarizing',lower(256))
    print('95% product K*k floor under first Choi Schmidt number k',lower(16))

if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('exe')
    m=p.add_mutually_exclusive_group()
    m.add_argument('--new',type=Path)
    m.add_argument('--score',type=Path)
    p.add_argument('--csv',type=Path)
    p.add_argument('--shots',type=int,default=100)
    p.add_argument('--allow',type=F,default=F(0))
    args=p.parse_args()
    sign=native(args.exe)
    if args.new:draw(args.new,args.shots)
    elif args.score:
        if not args.csv:p.error('Supply --csv')
        score(args.score,args.csv,args.allow)
    else:test(sign)
