"""One private route, one score bit, fresh source command at every slot."""
from fractions import Fraction as F
from pathlib import Path
from secrets import choice,randbelow
from collections import defaultdict
import argparse,csv,json
from bank import actors,V,B,here
from occurrence import rpc
from circuit import H,CUT,assembly,parse,pulse,grade,pad,simulate,prob1,X,Z

assert __debug__

def transport(exe):
    r=rpc(exe,here/'native-bank.obl')['values']
    T=dict(zip(actors,r['whole']['transitions'],strict=True))
    for a in actors:
        assert r[f'b{a}']==[B(a,x) for x in V]
    return T,{a:r[f'd{a}'] for a in actors}

def arms(l,r):
    flip=[('x',4)]
    return flip+l+flip+r

def run(data,params,T,s,flip,single,wrong=None):
    ops=H.copy()
    for x,(u,v),a in zip(data,params,wrong if wrong is not None else data,strict=True):
        pre=arms(grade(u,True),grade(v,True))
        post=arms(*(grade(T[x][t],True,s[x][t]) for t in (u,v))) if single else pre
        ops+=pre+CUT+pulse(a)*(1 if single else 2)+CUT+post[::-1]
    return pad(ops+H,flip)

def prediction(data,params,flip,single):
    return flip if single else flip^(sum(B(x,u^v) for x,(u,v) in zip(data,params,strict=True))%2)

def weight(t):
    return t if t=='mix' else F(t)

def count(n,f,single,t,allow):
    c=min(F(1),(F(361,480) if single else F(121,240))+allow)
    weights=([(F(9,10),F(0))]+[(F(1,50),F(q)) for q in ('1/8','1/4','1/2','3/4','7/8')]
             if t=='mix' else [(F(1),t)])
    parts=[(a*w**f,c+(1-c)*w) for a,w in weights]
    left,right=0,n+1
    while right>left+1:
        mid=(right+left)//2
        if sum(a/g**mid for a,g in parts)>=20:right=mid
        else:left=mid
    return n-left

def flag_control():
    # Actual input controls a retained flag on wire 5. Flag 1 bypasses the first
    # command. Both future choices and success are then correlated with that flag.
    zz=next(t for t in V if X[t]==0 and Z[t]==1)
    sub=next(x for x in actors if x^zz in actors)
    def onflag(x):
        return [tuple(5 if i==4 else i for i in op) for op in grade(x,True)]
    def block(x):
        return [('cx',0,5),('x',5)]+onflag(x)+[('x',5)]+onflag(sub)
    # On flag zero use a further grade error. Use
    # a controlled residual grade J_1, whose projected coefficient is zero.
    z=2
    later=grade(z)+[('x',5)]+onflag(1)+[('x',5)]
    def avg(ops,x,state):
        nxt=defaultdict(F)
        for u in V:
            w=grade(u)
            for j,amp in state.items():
                out,h=simulate(w+ops+w[::-1],j)
                assert h==0
                for k,v in out.items():
                    nxt[k]+=amp*v*(-1)**B(u,x)/256
        return {k:v for k,v in nxt.items() if v}
    for x in [sub,sub^zz,next(a for a in actors if a not in (sub,sub^zz))]:
        first=avg(block(x),x,{0:F(1)})
        second=avg(later,z,first)
        assert sum(a*a for k,a in second.items() if k&32)==F(int(x in (sub,sub^zz)),4)
        assert not any(k<32 for k in second)
        # Direct screen frequencies of the retained flag, with route traced.
        assert sum(next(iter(simulate(grade(u)+block(x))[0]))>>5 for u in V)==128
    assert {sub,sub^zz}<=set(actors)
    print('retained flag Z grade',zz,'miss substitutes',sub,'two correct terms, signed conditional average',F(2,4*120)*2)

def selftest(T,s):
    for single in [False,True]:
        xs=[1,7,2]
        pars=[(6,39),(23,2),(254,255)]
        for flip in [0,1]:
            ops=run(xs,pars,T,s,flip,single)
            src=assembly(ops)
            assert parse(src)==ops and prob1(ops)==prediction(xs,pars,flip,single)
            name=('single' if single else 'double')+str(flip)+'.qasm'
            assert (here/'contact-fixtures'/name).read_text()==src
    # Exhaust all 120x256 target and relative mask effects for one physical miss.
    # Sign of J_sub through the tester is the only contribution on an idle command path.
    for x in actors:
        assert sum((-1)**(B(x,v)^B(1,v)) for v in V)==256*int(x==1)
    for v in V:
        assert prob1(run([7],[(0,v)],T,s,0,False,[1]))==B(1,v)
    flag_control()
    for single,k in [(False,5),(True,11)]:
        assert count(100,0,single,F(0),F(0))==101-k
        assert count(100,1,single,F(0),F(0))==0
        assert count(100,1,single,F(1,4),F(0))>0
        assert count(100,0,single,'mix',F(0))==101-k
        curve=[count(100,f,single,'mix',F(0)) for f in range(101)]
        assert curve==sorted(curve,reverse=True) and curve[1]>0 and curve[-1]==0
        print('single' if single else 'double','first excluded at 100/100',k,'mixture lower counts 0..5 failures',curve[:6])

def generate(args,T,s):
    assert args.shots>0 and args.slots>0 and (args.weight=="mix" or 0<=args.weight<1) and 0<=args.allow<=1
    path=args.new
    path.mkdir(mode=0o700)
    commands=[]
    draws=[]
    for j in range(args.shots):
        xs=[choice(actors) for _ in range(args.slots)]
        pars=[[randbelow(256),randbelow(256)] for _ in xs]
        flip=randbelow(2)
        ops=run(xs,pars,T,s,flip,args.single)
        (path/f'{j}.qasm').write_text(assembly(ops))
        commands.append(xs)
        draws.append([pars,flip])
    (path/'commands.json').write_text(json.dumps(commands))
    manifest=dict(shots=args.shots,slots=args.slots,weight=str(args.weight),
                  allow=str(args.allow),single=args.single,draws=draws)
    (path/'tester.json').write_text(json.dumps(manifest))
    print(args.shots,'private plans. Release only the current command at each trigger.')

def score(args,T,s):
    path=args.score
    info=json.loads((path/'tester.json').read_text())
    commands=json.loads((path/'commands.json').read_text())
    n,m=info['shots'],info['slots']
    t,eps=weight(info['weight']),F(info['allow'])
    single=info['single']
    assert isinstance(single,bool) and n>0 and m>0 and (t=="mix" or 0<=t<1) and 0<=eps<=1
    with args.csv.open(newline='') as f:
        reader=csv.DictReader(f)
        assert reader.fieldnames==['trial','bit']
        rows=list(reader)
    assert len(rows)==n
    fail=0
    for j,(row,xs,(pars,flip)) in enumerate(zip(rows,commands,info['draws'],strict=True)):
        assert set(row)=={'trial','bit'} and row['trial']==str(j) and row['bit'] in ('0','1','lost')
        assert len(xs)==len(pars)==m and all(a in actors for a in xs)
        assert flip in (0,1) and all(u in V and v in V for u,v in pars)
        ops=run(xs,pars,T,s,flip,single)
        assert (path/f'{j}.qasm').read_text()==assembly(ops)
        fail+=int(row['bit']!=str(prediction(xs,pars,flip,single)))
    print(n-fail,'passes of',n,'conditional allowance',eps,'precommitted weight',t)
    print('95% lower count of fully reached trials under CONTACT.md',count(n,fail,single,t,eps))

if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('exe')
    mode=p.add_mutually_exclusive_group()
    mode.add_argument('--new',type=Path)
    mode.add_argument('--score',type=Path)
    p.add_argument('--csv',type=Path)
    p.add_argument('--shots',type=int,default=100)
    p.add_argument('--slots',type=int,default=3)
    p.add_argument('--weight',type=weight,default='mix')
    p.add_argument('--allow',type=F,default=F(0))
    p.add_argument('--single',action='store_true')
    args=p.parse_args()
    T,s=transport(args.exe)
    if args.new: generate(args,T,s)
    elif args.score:
        if not args.csv:p.error('--score needs --csv')
        score(args,T,s)
    else:selftest(T,s)
