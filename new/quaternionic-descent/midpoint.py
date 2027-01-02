"""A two-socket midpoint test with only real Clifford controls outside the site."""
from math import sqrt,exp
from random import Random,SystemRandom
from argparse import ArgumentParser
from pathlib import Path
from collections import defaultdict
import json
from bank import V,here,axes,rows,eta,B
from occurrence import rpc
from contacts import H,CUT,arms,grade,pad,assembly
from circuit import pulse,prob1
from route import pulse as physical

U=[230,217,185,118,110,157,155,103]
assert __debug__

def generate(R):
    src=['model Midpoint {','port ['+', '.join(f'p{x}' for x in axes)+']',
         'compare = '+str([[(x&y).bit_count()%2 for y in axes] for x in R]),'}',
         'g0 = other(p1, p1)']
    for x in V[1:]:
        t=x&-x
        src.append(f'g{x} = other(p{t}, g{x^t})' if x!=5 else 'g5 = produce(g4, g1)')
    src+=['case basis = ['+', '.join(f'g{x}' for x in V)+']',
          'case pair = [turn(g4,g1), g5]',
          'read check = compare(g4, pair)',
          'prove covers(check, [0, 0])']
    src.extend(f'read b{a} = compare(g{a}, basis)' for a in axes+[5])
    # Direct equality in all eight comparison columns witnesses the target grade.
    for a in axes:
        src+=[f'read col{a} = compare(g{a}, pair)', f'prove covers([0, 0], col{a})']
    return '\n'.join(src)+'\n'

def circuit_check(setting,kind):
    from fractions import Fraction as F
    from circuit import simulate,parse
    ops=program(setting,kind)
    # Parse the emitted Clifford portion. Ry terms use their exact two-term expansion.
    idx=[j for j,op in enumerate(ops) if op[0].startswith('ry')]
    mult={'split':[1,1],'early':[2,0],'late':[0,2]}[kind]
    turns=[]
    for j,arm in enumerate(setting):
        turns.append([(mult[j]-4*b)*(-1)**B(v,1) for v,b in arm])
    diff=sum(x-y for x,y in turns)%16
    assert diff%2==0
    # 1/2 times X expectation subtracted from 1/2, in Q(sqrt(2)).
    co=[(2,0),(0,1),(0,0),(0,-1),(-2,0),(0,-1),(0,0),(0,1)][diff//2]
    want=(F(2-co[0],4),F(-co[1],4))
    if not idx:
        assert parse(assembly(ops))==ops and want==(prob1(ops),0)
        return
    assert len(idx)==2
    amps=defaultdict(lambda:[0,0])
    for mask in range(4):
        branch=ops.copy()
        sign=1
        for i in reversed(range(2)):
            j=idx[i]
            op,q=ops[j]
            assert op in ('ry(pi/4)','ry(-pi/4)')
            if mask>>i & 1:
                if '-' in op:sign*=-1
                branch[j:j+1]=[('z',q),('x',q)]
            else:branch[j:j+1]=[]
        out,h=simulate(parse(assembly(branch)))
        assert h==2
        a,b=[(2,1),(0,1),(2,-1)][mask.bit_count()]
        for k,v in out.items():
            amps[k][0]+=v*sign*a
            amps[k][1]+=v*sign*b
    def prob(bit):
        ab=[(a,b) for k,(a,b) in amps.items() if (k>>4)&1==bit]
        return F(sum(a*a+2*b*b for a,b in ab),64),F(sum(2*a*b for a,b in ab),64)
    assert prob(1)==want and prob(0)==(1-want[0],-want[1])

def replay(exe):
    for name,R in [('E',rows),('U',U)]:
        path=here/f'midpoint-{name}.obl'
        assert path.read_text()==generate(R)
        v=rpc(exe,path)['values']
        assert v['check']==[1,1]
        # Signed section on this native polar table.
        def e(x,y):
            return sum((y&((row&(a-1))|a)).bit_count() for row,a in zip(R,axes) if a&x)%2
        assert e(4,1)==1 and e(1,4)==0 and e(5,5)==1
        mu=[sum(((x&y).bit_count()%2)<<j for j,x in enumerate(R)) for y in V]
        assert len(set(mu))==256
        for a in [1,5]:
            mask=v[f'b{a}']
            assert mask==[(e(a,x)^e(x,a)) for x in V] and sum(mask)==128
            # 2 times the unnormalized mixture of inverse corrections.
            # Silent and hit contributions on input J_g give I/J_a coefficients
            # proportional to J_g and J_a J_g (left multiplication).
            for g in V:
                s,h=0,0
                for x in V:
                    t=(-1)**(e(x,g)^e(g,x))
                    if mask[x]: h+=t
                    else:s+=t
                assert (s,h)==((128,128) if g==0 else (128,-128) if g==a else (0,0))
            print(name,'axis',a,'all 256 coefficient pairs, hot and silent, product sign',e(4,1))
    rng=Random(1048)
    for kind in ['split','early','late']:
        setting=draw(rng)
        path=here/'midpoint-fixtures'/(kind+'.qasm')
        assert path.read_text()==assembly(program(setting,kind))
        circuit_check(setting,kind)
    for _ in range(64):
        setting=draw(rng)
        for kind in ['split','late','early']:circuit_check(setting,kind)
    print('195 exact circuit checks against relative angle')
    d=((1+sqrt(2))/2)**4
    p0=(1+(3+2*sqrt(2))/(8*d))/2
    p1=(1+1/d)/2
    print('two-slot predicted pass, stabilizer ceiling and ideal',p0,p1)
    assert exp(-4096*(1445/2048-p0)**2)<.009 and exp(-4096*(p1-1444/2048)**2)<.023

def hot(rng):
    # Compare a uniform binary real to 2−sqrt(2), using only integer inequalities.
    x,n=0,1
    while True:
        x=2*x+rng.randrange(2)
        n*=2
        if (2*n-x-1)**2>=2*n*n:return 1
        if (2*n-x)**2<=2*n*n:return 0

menus=[[t for t in V if B(1,t)==h] for h in range(2)]
def draw(rng):
    def arm():
        h=hot(rng)
        return (rng.choice(menus[h]),rng.randrange(2) if h else 0)
    return [(arm(),arm()) for j in range(2)]

def program(setting,kind='split',flip=0):
    mid=[(op.replace('/2','/4'),*idx) for op,*idx in physical(1)]
    ops=H.copy()
    for j,armspec in enumerate(setting):
        pre=arms(*(grade(v,True) for v,b in armspec))
        post=arms(*((grade(v,True)+grade(1,True)*b)[::-1] for v,b in armspec))
        body=mid if kind=='split' else pulse(1)*int(j==(kind=='late'))
        ops+=pre+CUT+body+CUT+post
    return pad(ops+H,flip)

if __name__=='__main__':
    parser=ArgumentParser()
    parser.add_argument('exe')
    parser.add_argument('--new',type=Path)
    parser.add_argument('--shots',type=int,default=2048)
    args=parser.parse_args()
    replay(args.exe)
    if args.new:
        assert args.shots>0
        args.new.mkdir(mode=0o700)
        r=SystemRandom()
        record=[]
        for j in range(args.shots):
            plan=draw(r)
            b=r.randrange(2)
            (args.new/f'{j}.qasm').write_text(assembly(program(plan,flip=b)))
            record.append(dict(masks=plan,expected=b))
        (args.new/'private.json').write_text(json.dumps(record))
