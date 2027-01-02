"""Finite command histories. Rank and matrix checks use exact integers or rationals."""
from pathlib import Path
import json,sys,subprocess,re,hashlib
from itertools import product
from fractions import Fraction as F
from math import comb
import sympy as S
assert __debug__
exe=Path(sys.argv[1]).resolve()
D=Path(sys.argv[2]);D.mkdir(parents=True,exist_ok=True)
def vec(a):return '['+','.join(map(str,a))+']'
def read(name,x):return f'read {name} = {x}\n'
def run(path,code):
    def launch():return subprocess.run([exe,'run',path],capture_output=True)
    r,s=launch(),launch()
    assert (r.stdout,r.stderr,r.returncode)==(s.stdout,s.stderr,s.returncode)
    assert r.returncode==code,(path,r.stderr[:500])
    p=json.loads(r.stdout)['payload']
    assert p['input']['source_sha256']==hashlib.sha256(path.read_bytes()).hexdigest()
    return p['result']
def native(chart):
    # Do not supply the transition table of the hidden command.
    # The response at address i is the native comparison of the root with the case offset.
    issued=Path('../../continuity/data/Source'+chart+'.obl')
    raw=issued.read_text().split('read r1 =')[0]
    assert 'produce(' in raw and 'case bank' in raw
    names=['bit'+str(i) for i in range(8)]
    for i,n in enumerate(names):raw+=read(n,f'compare(p{1<<i},bank)')
    raw+=read('one',vec([1]*256))+read('zero','other(one,one)')
    # Generate the increment transducer after each possible first contact.
    # Emit all horizons before selecting the first cover.
    offered=[]
    for i,name in enumerate(names):
        x,y,z=name,'zero','zero'
        for j in range(1,8):
            a='x'+str(i)+'y'+str(j)
            carry=a+'c'
            raw+=read(carry,f'change({x},{y})')+read(a,f'change({carry},{z})')
            offered.append((i,j,a))
            if j<7:
                raw+=read(a+'l',f'other({x},one)')+read(a+'m',f'other({y},{x})')+read(a+'h',f'other({z},{carry})')
                x,y,z=a+'l',a+'m',a+'h'
    # Nonconstant is a target over hidden tables, independent of the probe transcripts.
    g='zero'
    for i in range(1,8):
        a='diff'+str(i);t='fault'+str(i)
        raw+=read(a,f'other(bit0,bit{i})')+read(t,f'other(other({g},{a}),change({g},{a}))')
        g=t
    questions=[];menus=[]
    for horizon in range(2,16):
        menu=[a for i,j,a in offered if i+j+1<=horizon]
        menus.append(menu)
        questions.append(f'covers({vec(menu)},{g})')
    path=D/('Counter'+chart+'.obl')
    def issue():
        path.write_text(raw+''.join(f'prove {q}\n' for q in questions))
        return run(path,2)
    js=issue()['judgments']
    first=next(i for i,k in enumerate(js) if k['satisfied'])
    assert first==len(menus)-1
    a,b=js[first-1]['evidence']['collision']
    print(chart,'first successful horizon',first+2,'preceding native collision',a,b)
    # Greedy deletion using the interpreter's actual probes yields a minimal distinguishing set.
    full=menus[first]
    vals=issue()['values']
    kept=[a for a in full if len(set(vals[a]))>1]
    questions+=[f'covers({vec(kept)},{g})']
    questions+=[f'covers({vec(y for y in kept if y!=x)},{g})' for x in kept]
    questions+=[f'force({kept[0]},0,{g},"free")',f'derive({vec(kept)},{g})']
    v=issue();js=v['judgments']
    assert [j['satisfied'] for j in js]==[False]*13+[True,True]+[False]*8+[True,True]
    print(chart,'deletion witnesses',[j['evidence']['collision'] for j in js[15:23]])
    assert all((j['satisfied'] or j['verdict']=='refuted') for j in js)
    raw+=''.join(('prove' if j['satisfied'] else 'refute')+' '+q+'\n' for j,q in zip(js,questions))
    path.write_text(raw)
    assert all(j['satisfied'] for j in run(path,0)['judgments'])
    opp=D/('Counter'+chart+'Flip.obl')
    opp.write_text(re.sub('^(prove|refute) ',lambda m:'prove ' if m[1]=='refute' else 'refute ',raw,flags=re.M))
    assert not any(j['satisfied'] for j in run(opp,2)['judgments'])
    tables=list(zip(*(vals[n] for n in names)))
    assert len(set(tables))==256
    assert tables[a][:7]==tables[b][:7] and tables[a][7]!=tables[b][7]
    for i,j,k in offered:
        assert vals[k]==[int((t[i]+j)%8==0) for t in tables]
    print(chart,'kept',kept,'judgments both polarities',len(js),'each run twice')
    return tables
# The controller has no reset primitive. The S contact itself issues each output.
def actual(T,start):
    s=start;cost=0;calls=0
    def step():
        nonlocal s,cost
        cost+=1
        out=int(s==7);s=(s+1)%8
        return out
    def contact():
        nonlocal s,cost,calls
        s=T[s];cost+=1;calls+=1
    estimate=7
    for k in range(7):
        if step():
            estimate=0;break
    unseen=set(range(8));ans={}
    while unseen:
        i=7 if estimate==7 and 7 in unseen else min(unseen)
        for _ in range((i-estimate)%8):step()
        contact()
        obs=[step() for _ in range(7)]
        assert not any(obs[:-1])
        b=obs[-1];estimate=0 if b else 7
        unseen.remove(i);ans[i]=b
    assert calls==8 and tuple(ans[i] for i in range(8))==T
    return cost
for chart in 'EU':
    tabs=native(chart)
    totals=[actual(t,i) for t in tabs for i in range(8)]
    assert max(totals)==99
    print(chart,'continuous actual histories',len(totals),'commands min/max',min(totals),max(totals))
from functools import lru_cache
@lru_cache(None)
def extra(mask,start):
    if not mask:return 0
    return min((i-start)%8+max(extra(mask^(1<<i),j) for j in [0,7])
               for i in range(8) if (mask>>i)&1)
assert extra(255,0)==28 and extra(127,7)==28
print('known start exact minimax extra movement',extra(255,0))
# Full-dimensional completely positive hidden instruments. Coordinates use Pauli products.
def quantum(n):
    d=2**n;r=d*d;m=r-1
    I=S.eye(2);X=S.Matrix([[0,1],[1,0]]);Z=S.diag(1,-1);Y=S.I*X*Z
    P=[S.kronecker_product(*w) for w in product((I,X,Y,Z),repeat=n)]
    assert all(t.is_hermitian and t*t==S.eye(d) for t in P)
    # Choi matrices multiplied by known positive factors. Strict dominance proves positivity.
    A=2*r*S.eye(r);T=S.kronecker_product
    D0=sum((T(P[i].T,P[i+1]) for i in range(m)),S.zeros(r))
    U=T(P[m].T,P[0]);C=T(P[m].T,P[1])
    for M in (A+D0+U,A+D0-U,A+C,A):
        assert M.is_hermitian
        assert all(M[i,i]>sum(abs(M[i,j]) for j in range(r) if i!=j) for i in range(r))
    # column-state convention, rows and columns exchanged relative to text
    E0=S.eye(r)[:,0];E=E0*E0.T
    eta=S.Rational(1,2*r)
    plus=E.copy();minus=E.copy()
    for k in range(m):plus[k+1,k]=minus[k+1,k]=eta
    plus[0,m]=eta;minus[0,m]=-eta
    plus/=2;minus/=2
    fault=E.copy();fault[1,m]=eta
    R=S.Matrix.hstack(*[plus**i*E0 for i in range(r)])
    O=S.Matrix.vstack(*[E0.T*plus**i for i in range(r)])
    assert (O*R).rank()==r
    D=O*(fault-E)*R
    assert D==S.diag(*([0]*m+[eta**(2*m+1)/2**(2*m)]))
    if d==2:
        def law(w,c):
            x=E0
            for a in w:x=(plus,minus,c)[a]*x
            return x[0]
        for n0 in range(2*m+2):
            different=sum(law(w,E)!=law(w,fault) for w in product(range(3),repeat=n0))
            if n0<=2*m:assert not different
            else:assert different==2**(2*m)
        print('all command/outcome words length 0..7, separating at 7',different)
    print('strict Choi tests, dimension',d,'rank',r,'first positive branch gap',D[-1,-1])
for j in [1,2]:quantum(j)
for t in range(1,100):
    p=F(1,1000)
    assert sum(p*(1-p)**j for j in range(t))==1-(1-p)**t<=t*p
print('rare exposure controls PASS')
