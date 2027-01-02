"""Eight-wire real Clifford verifier with two marked windows and one Bell read."""
import argparse,csv,json,re
from fractions import Fraction as F
from pathlib import Path
from random import SystemRandom
from bank import here,actors,V,q,B
from calibration import X,Z
from circuit import grade,pulse,CUT
from circuit_score import tail,upper

assert __debug__
decode={X[x]<<4|Z[x]:x for x in V}
assert len(decode)==256
prep=[('h',i) for i in range(4)]+[('cx',i,i+4) for i in range(4)]
def shift(operations):
    return [(op,*(i+4 for i in bits)) for op,*bits in operations]

def program(x,body):
    return prep+shift(grade(x))+CUT+body+CUT+shift(body)+CUT+prep[::-1]

header=['OPENQASM 2.0;','include "qelib1.inc";','qreg q[8];','creg out[8];']
read='measure q -> out;'

def emit(ops):
    lines=header.copy()
    for op,*bits in ops:
        lines.append('barrier q;' if op=='barrier' else op+' '+','.join('q[%d]'%i for i in bits)+';')
    return '\n'.join(lines+[read,''])

def parse(text):
    lines=text.splitlines()
    assert lines[:4]==header and lines[-1]==read
    ops=[]
    for line in lines[4:-1]:
        if line=='barrier q;':
            ops+=CUT
            continue
        op,p=line[:-1].split()
        assert op in ('x','z','h','cx','cz','s')
        bits=[int(re.fullmatch(r'q\[([0-7])\]',a)[1]) for a in p.split(',')]
        assert len(bits)==1+int(op.startswith('c'))
        ops.append((op,*bits))
    return ops

def run(ops):
    # Gaussian integer numerator and a common power of sqrt(2).
    state={0:(1,0)}
    h=0
    for op,*bits in ops:
        if op=='barrier':continue
        dst={}
        def add(j,a,b):
            u,v=dst.get(j,(0,0))
            dst[j]=u+a,v+b
        m=1<<bits[-1]
        for x,(a,b) in state.items():
            if len(bits)==2 and not (x>>bits[0]&1):
                add(x,a,b)
            elif op[-1]=='x':add(x^m,a,b)
            elif op=='h':
                add(x&~m,a,b)
                sign=-1 if x&m else 1
                add(x|m,sign*a,sign*b)
            elif op[-1]=='z':
                sign=-1 if x&m else 1
                add(x,sign*a,sign*b)
            elif op=='s':
                if x&m:add(x,-b,a)
                else:add(x,a,b)
            else:raise ValueError(op)
        h+=op=='h'
        state={k:v for k,v in dst.items() if v!=(0,0)}
    assert sum(a*a+b*b for a,b in state.values())==1<<h
    return {decode[k]:F(a*a+b*b,1<<h) for k,(a,b) in state.items()}

def accepted(test,y):
    return {'real':y==0,'symplectic':y==39,'exterior':q(y)==1}[test]

def setting(group,rng):
    if group=='R' and rng.randrange(9)<8:return 'real',0
    if group=='H':return 'symplectic',39
    return 'exterior',rng.choice(actors)

# S = exp(i pi J_33/4) up to scalar. Pulse 4 need not preserve J_39.
real=pulse(1)
sym=[('s',0)]
fixtures={'real-line':('real',0,real),'real-lost':('real',0,sym),
          'protected':('symplectic',39,sym),'exterior':('exterior',2,sym+real)}

def tests():
    for name,(test,x,body) in fixtures.items():
        src=emit(program(x,body))
        assert src==(here/'twice-fixtures'/(name+'.qasm')).read_text()
        parsed=parse(src)
        assert parsed==program(x,body)
        result=run(parsed)
        print(name,'bell grade',result,'accept',sum(p for y,p in result.items() if accepted(test,y)))
    for g in V:
        assert run(program(g,[]))=={g:1}
        assert run(program(g,sym))=={g if B(33,g) else g^33:1}
        assert run(program(g,real))=={g^1 if B(1,g) else g:1}
    print('768 basis and paired turn checks, two identical use windows')

def draw(path,n,group):
    assert n>0
    path.mkdir(mode=0o700)
    rng=SystemRandom()
    items=[]
    for i in range(n):
        mode,x=setting(group,rng)
        # Illustrative common ideal. Replace both bodies in the actual lab.
        body={'R':real,'H':sym,'C':sym+real}[group]
        src=emit(program(x,body))
        (path/f'{i}.qasm').write_text(src)
        items.append((mode,x))
    (path/'plan.json').write_text(json.dumps(dict(group=group,n=n,items=items)))

def score(path,csvpath,eps):
    # Tests the replacement null on all trials. No hidden-contact claim.
    info=json.loads((path/'plan.json').read_text())
    n,group=info['n'],info['group']
    with csvpath.open(newline='') as f:
        rows=list(csv.DictReader(f))
    assert len(rows)==n and 0<=eps<=1 and n>0
    good=0
    for j,(row,(mode,x)) in enumerate(zip(rows,info['items'],strict=True)):
        assert set(row)=={'trial','out'} and row['trial']==str(j)
        assert re.fullmatch('lost|[01]{8}',row['out'])
        assert mode in {'R':['real','exterior'],'H':['symplectic'],'C':['exterior']}[group]
        assert x in V and accepted(mode,x)
        assert (path/f'{j}.qasm').read_text()==emit(program(x,{'R':real,'H':sym,'C':sym+real}[group]))
        if row['out']!='lost':
            good+=accepted(mode,decode[int(row['out'],2)])
    cap={'R':F(1,18),'H':F(1,32),'C':F(15,32)}[group]
    print('accepts',good,'of',n,'conditional complete-replacement tail upper',upper(tail(n,good,min(1,cap+eps))))

if __name__=='__main__':
    p=argparse.ArgumentParser()
    m=p.add_mutually_exclusive_group()
    m.add_argument('--new',type=Path)
    m.add_argument('--score',type=Path)
    p.add_argument('--csv',type=Path)
    p.add_argument('--group',choices=list('RHC'),default='H')
    p.add_argument('--shots',type=int,default=100)
    p.add_argument('--allow',type=F,default=F(0))
    args=p.parse_args()
    if args.new:draw(args.new,args.shots,args.group)
    elif args.score:
        if not args.csv:p.error('Supply --csv with --score')
        score(args.score,args.csv,args.allow)
    else:tests()
