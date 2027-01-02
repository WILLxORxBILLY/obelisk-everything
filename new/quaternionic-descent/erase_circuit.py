"""Two private grade erasures on a common specimen, exact local replay."""
import argparse
import csv
from fractions import Fraction as F
import json
from pathlib import Path
import re
from secrets import randbelow
from tempfile import TemporaryDirectory

from bank import here,V
from calibration import X,Z,J,theta
from circuit import grade,CUT
from circuit_score import tail
from locator_circuit import assembly,parse,swap,sparse
from mixer_circuit import flips,twist_two

assert __debug__
ROOT=here/'erase-fixtures'
BELL=[('h',i) for i in range(4)]+[('cx',i,i+4) for i in range(4)]
READ=list(range(8))
U={'same':[],'split':swap(),'twist':grade(1,True),
   'partial':twist_two(),'moved':grade(1,True),'bare':[]}


def offset(ops):
    return [(g,*(i+4 for i in bits)) for g,*bits in ops]


def program(x,y,kind,mask=0):
    u=U[kind]
    move=u if kind=='moved' else []
    store=[] if kind=='bare' else swap()
    enc=store+move
    a=move[::-1]+grade(x)+move
    b=u[::-1]+grade(y)+u
    dec=u[::-1]+store[::-1]
    return BELL+CUT+offset(enc)+CUT+offset(a)+CUT+offset(b)+CUT+offset(dec)+CUT+BELL[::-1]+flips(0,8,mask)


def source(x,y,kind,mask=0):
    n=8 if kind=='bare' else 12
    return assembly(n,program(x,y,kind,mask),READ)


def checked(src,x,y,kind,mask=0):
    n,ops,read=parse(src)
    assert n==(8 if kind=='bare' else 12) and read==READ
    assert ops==program(x,y,kind,mask)
    assert sum(g==CUT[0] for g in ops)==5
    return ops


def law(ops):
    state,h=sparse(ops,0)
    out={}
    for col,amp in state.items():
        key=col&255
        out[key]=out.get(key,F(0))+F(amp*amp,1<<h)
    assert sum(out.values())==1
    return out


def raw(t):return Z[t]|(X[t]<<4)


def expected(x,y,kind):
    if kind=='split':return dict.fromkeys(V,F(1,256))
    if kind=='twist':return {0:F(1,2),1:F(1,2)}
    if kind=='partial':return {0:F(5,8),1:F(1,8),2:F(1,8),3:F(1,8)}
    if kind=='bare':return {raw(x^y):F(1)}
    return {0:F(1)}


def examples():
    return {k:(1,2,k) for k in U}|{'reused':(1,1,'bare')}


def lower(n,k,alpha,allow):
    # Round down at a dyadic grid for a conservative probability bound.
    assert 0<=k<=n and n>0 and 0<alpha<1 and 0<=allow<=1
    lo,hi=0,1<<24
    while hi-lo>1:
        m=(lo+hi)//2
        if tail(n,k,F(m,1<<24))<=alpha:lo=m
        else:hi=m
    f=max(F(0),F(lo,1<<24)-allow)
    p=(1+max(F(0),256*f-1)**2/255)/256
    m=next(u for u in range(1,17) if u*u>=256*f)
    return f,p,m


def draw(path,n,kind):
    assert n>0 and kind in U
    path.mkdir(mode=0o700)
    schedule=[]
    for i in range(n):
        x,y,m=randbelow(256),randbelow(256),randbelow(256)
        schedule.append([x,y,m])
        (path/f'{i}.qasm').write_text(source(x,y,kind,m))
    (path/'private.json').write_text(json.dumps({'kind':kind,'trials':schedule}))


def score(path,records,alpha,allow):
    plan=json.loads((path/'private.json').read_text())
    kind,schedule=plan['kind'],plan['trials']
    assert kind in U and len(schedule)>0
    with records.open(newline='') as data:
        reader=csv.DictReader(data)
        assert reader.fieldnames==['trial','out']
        rows=list(reader)
    yes=lost=0
    for j,((x,y,m),row) in enumerate(zip(schedule,rows,strict=True)):
        assert all(type(v) is int and v in V for v in (x,y,m))
        assert (path/f'{j}.qasm').read_text()==source(x,y,kind,m)
        assert set(row)=={'trial','out'} and row['trial']==str(j)
        val=row['out']
        assert re.fullmatch(r'lost|[01]{8}',val)
        if val=='lost':lost+=1
        elif int(val,2)==m:yes+=1
    return yes,len(rows),lost,*lower(len(rows),yes,alpha,allow)


def check():
    for name,(x,y,k) in examples().items():
        text=(ROOT/(name+'.qasm')).read_text()
        assert text==source(x,y,k)
        assert law(checked(text,x,y,k))==expected(x,y,k)
    # Verify every issued x,y word in each window after parsing.
    for kind,u in U.items():
        for t in V:
            ops=checked(source(t,t,kind),t,t,kind)
            cuts=[i for i,g in enumerate(ops) if g==CUT[0]]
            for i,v in [(1,u if kind=='moved' else []),(2,u)]:
                assert ops[cuts[i]+1:cuts[i+1]]==offset(v[::-1]+grade(t)+v)
    # Check action of each parsed word, including scalar convention.
    for t in V:
        ops=checked(source(t,0,'same'),t,0,'same')
        c=[i for i,g in enumerate(ops) if g==CUT[0]]
        for j,(z,s) in enumerate(J[t]):
            assert sparse(ops[c[1]+1:c[2]],j<<4)==({z<<4:s*(-1)**theta(t)},0)
    assert X[1]!=0 and len({raw(t) for t in V})==256
    samples=[next(x for x in V if X[x]==i) for i in range(16)]
    for kind in U:
        if kind=='bare':continue
        f=F(0)
        for i,x in enumerate(samples):
            y=(39+117*i)%256
            m=167 if i%2 else 0
            actual=law(checked(source(x,y,kind,m),x,y,kind,m))
            assert actual=={t^m:p for t,p in expected(x,y,kind).items()}
            f+=actual.get(m,0)/16
        assert f=={'same':1,'split':F(1,256),'twist':F(1,2),
                   'partial':F(5,8),'moved':1}[kind]
        print(kind,'16 input representatives, exact independent mean',f)
    assert sum(raw(x^y)==0 for x in V for y in V)==256
    for x in V:
        for y in (x,x^39):
            assert law(checked(source(x,y,'bare'),x,y,'bare'))==expected(x,y,'bare')
    print('bare m=1, independent 1/256, reused 1')
    # Fixed synthetic receipt, including a lost trial. No random score in logs.
    with TemporaryDirectory() as tmp:
        path=Path(tmp)/'plan'
        draw(path,12,'same')
        trials=json.loads((path/'private.json').read_text())['trials']
        records=path/'results.csv'
        with records.open('w') as data:
            data.write('trial,out\n')
            for i,(x,y,m) in enumerate(trials):
                assert law(checked((path/f'{i}.qasm').read_text(),x,y,'same',m))=={m:F(1)}
                data.write(f'{i},'+('lost' if i==1 else f'{m:08b}')+'\n')
        a=F(1,20)
        yes,n,lost,f,p,w=score(path,records,a,F(0))
        assert (yes,n,lost)==(11,12,1) and p>F(1,256) and (w-1)**2<256*f<=w*w
        assert tail(n,yes,f)<=a<tail(n,yes,f+F(1,1<<24))
        assert lower(12,0,a,F(0))==(0,F(1,256),1)
        assert lower(12,12,a,F(1))==(0,F(1,256),1)
    assert F(225,256)**24 < F(1,20) < F(225,256)**23
    assert [lower(n,n,a,F(0))[2] for n in (23,24)]==[15,16]
    print('7 fixtures, 3072 parsed window checks, masked scoring and loss replay')


if __name__=='__main__':
    p=argparse.ArgumentParser()
    mode=p.add_mutually_exclusive_group()
    mode.add_argument('--new',type=Path)
    mode.add_argument('--score',type=Path)
    p.add_argument('--kind',choices=tuple(U),default='same')
    p.add_argument('--shots',type=int,default=100)
    p.add_argument('--csv',type=Path)
    p.add_argument('--alpha',type=F,default=F(1,20))
    p.add_argument('--allow',type=F,default=F(0))
    args=p.parse_args()
    if args.new:draw(args.new,args.shots,args.kind)
    elif args.score:
        if not args.csv:p.error('--csv required for scoring')
        yes,n,lost,f,bound,m=score(args.score,args.csv,args.alpha,args.allow)
        print('passes',yes,'trials',n,'lost',lost,'confidence',1-args.alpha)
        print('f lower',f,'dimension m lower (no extra link)',m)
        if json.loads((args.score/'private.json').read_text())['kind']!='bare':
            print('p lower (requires m=16 and fixed consecutive erasures)',bound)
    else:check()
