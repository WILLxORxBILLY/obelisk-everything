"""One invocation, S and E plus four retained Bell wires. Mixer section 5."""
from fractions import Fraction as F
from argparse import ArgumentParser
from pathlib import Path
import csv,json,re
from secrets import randbelow

from bank import B,V,here
from calibration import X,Z,J,theta
from circuit import grade,pulse,CUT
from locator_circuit import parse,assembly,swap,sparse
from circuit_score import tail,upper

assert __debug__
ROOT=here/'mixer-fixtures'
BELL=[('h',i) for i in range(4,8)]+[('cx',i,i+4) for i in range(4,8)]
READ=list(range(4,12))


def flips(offset,width,x):
    return [('x',offset+i) for i in range(width) if (x>>i)&1]


def twist_two():
    # Enable the same J_1 on the 11 subspace of E wires 4 and 5.
    result=[]
    for gate in grade(1,True):
        kind,control,j=gate
        assert control==4 and kind in ('cx','cz')
        wrap=[('h',j)] if kind=='cz' else []
        result+=wrap+[('ccx',4,5,j)]+wrap
    return result


CHANGE={'same':pulse(1),'split':swap(),'twist':grade(1,True),
        'partial':twist_two(),'moved':grade(1,True)}


def program(y,kind='same',vec=0,mask=0):
    U=CHANGE[kind]
    # B_y occupies a single window. No intermediate probe sees the orientation.
    body=U[::-1]+grade(y)+U
    moved=U if kind=='moved' else []
    return (flips(0,4,vec)+BELL+moved+CUT+body+CUT+moved[::-1]+BELL[::-1]
            +flips(4,8,mask))


def source(*args):
    return assembly(12,program(*args),READ)


def law(ops,basis=0):
    state,k=sparse(ops,basis)
    hist={}
    for x,a in state.items():
        key=x>>4
        hist[key]=hist.get(key,F(0))+F(a*a,1<<k)
    assert sum(hist.values())==1
    return hist


def check():
    for kind in CHANGE:
        total=F(0)
        for y in range(1,256):
            src=source(y,kind)
            n,ops,read=parse(src)
            assert (n,ops,read)==(12,program(y,kind),READ)
            if y==2:
                assert (ROOT/(kind+'.qasm')).read_text()==src
            if kind in ('twist','partial'):
                left,right=[i for i,op in enumerate(ops) if op==CUT[0]]
                body=ops[left+1:right]
                assert all(i<6 for g,*bits in body for i in bits)
                # Verify every basis column on S plus the two used E bits.
                # The omitted scalar of the uncontrolled J_y is common.
                for col in range(64):
                    state,scale=sparse(body,col)
                    enabled=(col&16)==16 if kind=='twist' else (col&48)==48
                    index,sign=J[y][col&15]
                    sign*=(-1)**(theta(y)^(enabled*B(1,y)))
                    assert scale%2==0 and state=={(col&48)|index:sign*(1<<(scale//2))}
            want={0:F(1)}
            if kind=='split':want={Z[y]|(X[y]<<4):F(1)}
            if kind=='twist' and B(1,y):want={1:F(1)}
            if kind=='partial' and B(1,y):want={k:F(1,4) for k in range(4)}
            # Vary the computational input on S before the Bell gates.
            assert law(ops,y%16)==want
            total+=1-want.get(0,0)
            if y in (1,2):
                for v in range(16):
                    a,b,c=parse(source(y,kind,v,167))
                    assert law(b)=={x^167:p for x,p in want.items()}
        target={'same':0,'split':255,'twist':128,'partial':96,'moved':0}[kind]
        assert total==target
        print(kind,'255 settings, mean rejection',total/255,'inferred p',1-total/256)
    # Cross signs see J_y on S even when the E component is nontrivial.
    assert sum(B(1,y) for y in V)==128
    for x in V:
        for y in V:
            expected=(-1)**B(x,y)
            for col in range(16):
                i,s=J[x][col]
                j,t=J[y][col]
                a,u=J[y][i]
                b,v=J[x][j]
                assert (a,s*u)==(b,expected*t*v)
    print('Both hidden twists preserve all 65536 cross signs')


def draw(path,n):
    assert n>0
    path.mkdir(mode=0o700)
    settings=[]
    for i in range(n):
        y=1+randbelow(255)
        v=randbelow(16)
        mask=randbelow(256)
        settings.append([y,v,mask])
        (path/f'{i}.qasm').write_text(source(y,'same',v,mask))
    (path/'private.json').write_text(json.dumps(settings))


def score(path,csvfile,delta,allow):
    assert 0<=delta<=F(255,256) and 0<=allow<=1
    settings=json.loads((path/'private.json').read_text())
    with csvfile.open(newline='') as f:
        reader=csv.DictReader(f)
        assert reader.fieldnames==['trial','out']
        rows=list(reader)
    n=len(rows)
    assert n==len(settings) and n>0
    yes=no=0
    for j,((y,v,m),record) in enumerate(zip(settings,rows,strict=True)):
        assert 0<y<256 and 0<=v<16 and m in V
        assert (path/f'{j}.qasm').read_text()==source(y,'same',v,m)
        assert set(record)=={'trial','out'} and record['trial']==str(j)
        raw=record['out']
        assert re.fullmatch('lost|[01]{8}',raw)
        if raw=='lost':continue
        if int(raw,2)==m:yes+=1
        else:no+=1
    r=F(256,255)*delta
    print('passes',yes,'rejects',no,'lost',n-yes-no)
    print('upper tail under defect at most',delta,upper(tail(n,no,min(F(1),r+allow))))
    print('upper tail under defect at least',delta,upper(tail(n,yes,min(F(1),1-r+allow))))


if __name__=='__main__':
    p=ArgumentParser()
    mode=p.add_mutually_exclusive_group()
    mode.add_argument('--new',type=Path)
    mode.add_argument('--score',type=Path)
    p.add_argument('--csv',type=Path)
    p.add_argument('--shots',type=int,default=100)
    p.add_argument('--delta',type=F,default=F(1,2))
    p.add_argument('--allow',type=F,default=F(0))
    args=p.parse_args()
    if args.new:draw(args.new,args.shots)
    elif args.score:
        if not args.csv:p.error('--score needs --csv')
        score(args.score,args.csv,args.delta,args.allow)
    else:check()
