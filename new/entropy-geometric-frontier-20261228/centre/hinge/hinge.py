"""§4.1. Ordered cases, independent finite decoder, exact tape matching and native AST."""
from collections import Counter
from itertools import combinations,permutations,product
from pathlib import Path
from math import prod
import os,sys,runpy,json
assert __debug__
here=Path(__file__).resolve().parent
os.chdir(here)
D=runpy.run_path('../../rollback/native/build.py')
os.chdir(here)
A,B,H,G,Program,install,pack,vec=(D[k] for k in ('A','B','H','G','Program','install','pack','vec'))
letters=A[:4]
C=json.loads(Path('../../gate/centre.json').read_text())
routes=C['words'];tape=[r[2]for r in C['phases']]
par=lambda x:x.bit_count()%2
assert [tape.count(i)for i in range(16)]==C['counts'] and len(tape)==512
def edge(m):
    y=m^5
    assert y.bit_count() in (1,2)
    return y+16*(y.bit_count()==1)
edges=sorted(edge(m)for m in range(16)if (m^5).bit_count()in(1,2))
masks=[(e&15)^5 for e in edges]
states=[(x,b)for x in masks for b in (0,1)]
def grade(x):
    return D['base']['reduce'](int.__xor__,(H[j]for j in range(4) if x>>j&1),128)
def swap(e,i):
    return e^((1<<i)|16) if ((e>>i)^(e>>4))&1 else e
def orient(e,i):
    a,b=(j for j in range(5)if e>>j&1)
    trans=lambda k:4 if k==i else i if k==4 else k
    return int(trans(a)>trans(b))^int(e==16+(1<<i))
def gauge(x):return par(x&3)
def act(s,i):
    x,b=s
    if not B(H[i],grade(x)):return s
    return x^(1<<i),b^par(x>>(i+1))
def run(s,w):
    for i in w:s=act(s,i)
    return s
for x,b in states:
    for i in range(4):
        y,c=act((x,b),i)
        assert edge(y)==swap(edge(x),i)
        assert c^gauge(y)==b^gauge(x)^orient(edge(x),i)
assert {run((0,0),map(letters.index,w[:k]))for w in routes for k in range(9)}==set(states)
assert all(run((0,0),map(letters.index,w))==(0,par(x))for x,w in enumerate(routes))
def lift(w):return tuple(states.index(run(s,w))for s in states)
gens=[lift([i])for i in range(4)]
I=tuple(range(20))
seen={I};front={I};kernel={I};short=None;shells=[1]
while front:
    front={tuple(g[p[i]]for i in I)for g in gens for p in front}-seen
    if not front:break
    seen|=front;shells.append(len(front))
    new={p for p in front if all(p[i]//2==i//2 for i in I)}
    if new and short is None:short=len(shells)-1
    kernel|=new
cycle=lambda mask:par(mask)==0 and all(not par(sum(1<<k for k,e in enumerate(edges)if e>>i&1)&mask)for i in range(5))
assert {sum((p[2*k]&1)<<k for k in range(10))for p in kernel}=={m for m in range(1024)if cycle(m)}
assert len(seen)==3840 and len(kernel)==32 and short==8
loop=[run((x,0),[0,1,0,2]*2)[1]for x in masks]
assert [e for e,b in zip(edges,loop)if b]==[5,6,17,18]
zhist=Counter()
for mask in range(1024):
    if mask>>edges.index(5)&1:continue
    view=[b^((mask>>(i//2))&1) for i,(x,b)in enumerate(states)]
    widths=[]
    while True:
        widths.append(len(set(view)))
        classes={}
        view=[classes.setdefault((view[i],*(view[g[i]]for g in gens)),len(classes))for i in I]
        if len(classes)==widths[-1]:break
    assert widths[-1]==20
    zhist[tuple(widths)]+=1
print('signed group, kernel, shortest nontrivial kernel word',len(seen),len(kernel),short)
print('sections',sorted(zhist.items()))
# Shortest exchanges inside the fixed 16-word family.
def reverse(w,i):return w[:i]+w[i:i+3][::-1]+w[i+3:]
for x,w in enumerate(routes):
    assert {routes.index(reverse(w,i)) for i in range(6)if reverse(w,i)in routes and reverse(w,i)!=w}=={x^s for s in (1,2,4,8)}
    assert all(reverse(w,i)==routes[x^s] for s,i in zip((1,2,4,8),(0,1,5,4)))
c=C['counts'];left=[x for x in range(16)if not par(x)]
flows=[];cert=[]
for mask in range(1,16):
    def deficit(z):
        S={x for i,x in enumerate(left)if z>>i&1}
        T={x^k for x in S for k in (1,2,4,8)if mask&k}
        return sum(c[x]for x in S)-sum(c[y]for y in T)
    loss,z=max((deficit(z),z)for z in range(256))
    flows.append([mask,loss]);cert.append([x for i,x in enumerate(left)if z>>i&1])
    assert (loss==0)==(mask&6==6)
print('menu, Hall deficit',flows)
# Choose maximal use of the return swap 4, keeping all possible first halves.
bins=[[i for i,x in enumerate(tape)if x==k]for k in range(16)]
mates=[None]*512
for s in (4,2):
    for x in left:
        while bins[x]and bins[x^s]:
            i=bins[x].pop();j=bins[x^s].pop()
            mates[i]=j;mates[j]=i
assert all(j!=i and mates[j]==i for i,j in enumerate(mates))
assert Counter(tape[i]^tape[j] for i,j in enumerate(mates))=={2:32,4:480}
switch=[int(tape[i]^tape[j]==2)for i,j in enumerate(mates)]
assert len({x for x in tape if len({switch[i] for i,y in enumerate(tape) if y==x})>1})==8
# Feasible 2x2 count tables and split-route lower bound.
squares=[]
for base in (0,1,8,9):
    a,b,d,e=[c[base^s]for s in (0,6,2,4)]
    assert a+b==d+e and {a,b}.isdisjoint([d,e])
    squares.append([a,b,d,e,max(0,d-b),min(a,d)])
print('matching',squares,'count tables',prod(hi-lo+1 for *_,lo,hi in squares))
def file(name,s):
    if '--build'in sys.argv:Path(name).write_text(s)
    assert Path(name).read_text()==s,name
from fractions import Fraction as F
globalword='ABDACBACDBCD'
opposite=tuple(i^1 for i in I)
assert lift(tuple(map(letters.index,globalword)))==opposite
parents={I:''};todo=[I]
for p in todo:
    for char,g in zip(letters,gens):
        j=tuple(g[p[i]]for i in I)
        if j in parents:continue
        parents[j]=parents[p]+char;todo.append(j)
assert set(parents)==seen and len(parents[opposite])==len(globalword)==12
checks=sorted([(parents[p],[(-1)**(p[k]&1)for k in I[::2]])for p in kernel],key=lambda k:(len(k[0]),k[0]))
T=list(zip(*(c for w,c in checks)))
assert all(sum(t*u for t,u in zip(x,y))==32*int(i==j)for i,x in enumerate(T)for j,y in enumerate(T))
pivots={};chosen=[]
for w,col0 in checks:
    v=list(map(F,col0))
    for i in range(10):
        if not v[i]:continue
        if i in pivots:v=[x-v[i]*y for x,y in zip(v,pivots[i])]
        else:
            chosen.append([w,col0]);pivots[i]=[x/v[i]for x in v];break
assert len(chosen)==10 and max(len(w) for w,x in chosen)==8
visits=Counter(run((0,0),map(letters.index,routes[x][:t]))for x in tape for t in (0,1,2,3,4,4,5,6,7,8))
cells=[(visits[x,0],visits[x,1])for x in masks]
mass=sum(visits.values())
bias=F(sum(p-q for p,q in cells),mass)
U=sum(F(4*p*q,mass*(p+q))for p,q in cells)
assert (mass,bias,U,U+bias*bias)==(5120,F(163,640),F(17381,20480),F(374189,409600))
totals=[sum((p-q)*v for (p,q),v in zip(cells,col0)) for w,col0 in checks]
assert sum(z*z for z in totals)==32*sum((p-q)**2 for p,q in cells)
print('first independent charge loops',[w for w,c0 in chosen],'shortest global flip',len(globalword))
print('pooled cuts',cells,'bias U r2',bias,U,U+bias*bias)
file('hinge.json',pack(dict(edges=edges,loop=loop,flows=flows,obstructions=cert,mates=mates,
    zhist=sorted(zhist.items()),shells=shells,squares=squares,checks=checks,chosen=chosen,cells=cells,totals=totals))+'\n')
# Signed guard, evaluated from each installed bank, for every attained state.
P=Program();P.s[0]='# 10 grades with 2 signed representatives, on the original two installations.'
def read(k,v):
    P.s.append(f'read {k} = {v}');return k
def col(k,v):return read(k,pack(list(v)))
def ck(e):P.s.append(e)
def equal(x,y,name):
    err=read(name,f'other({x},{y})');ck(f'prove force(other({x},{x}),0,{err},0)')
def lit(w):
    return P.sig(w)
reach={}
for (x,b) in states:
    reach[x,b]=next(w[:k] for w in routes for k in range(9)if run((0,0),map(letters.index,w[:k]))==(x,b))
for tag in ('E','U'):
    a,w,held,ref=install(P,tag)
    def step(gradeN,word,letter):
        bg,bw=held[letter]
        G2=P.reg(P.G[gradeN]^(P.G[bg]*B(P.G[bg],P.G[gradeN])),f'turn({bg},{gradeN})')
        if B(P.G[bg],P.G[gradeN]):word=P.mult(word,bw)
        return G2,word
    def walk(g,w,calls):
        for char in calls:g,w=step(g,w,char)
        return g,w
    def charge(g,w):
        y=P.mult(P.inverse(ref),w)
        for char in D['residual'](P.G[g])[::-1]:y=P.mult(y,P.inverse(held[char][1]))
        y=P.mult(y,held['A'][1])
        assert P.S[y][0]==0
        return lit(y)
    bank=[walk(a,w,reach[s])for s in states]
    def view(suffix,seq):
        values=[]
        for (g,t),s in zip(bank,states):
            y=walk(g,t,seq)
            assert P.G[y[0]]==grade(run(s,map(letters.index,seq))[0])
            values.append(charge(*y))
        return read('z'+tag+suffix,vec(values))
    prior=view('Now','')
    equal(prior,col('old'+tag,[b for x,b in states]),'oldError'+tag)
    one=[view(u,u)for u in letters]
    if tag=='E':
        P.s.append('case ten = '+vec([g for g,v in bank[::2]]))
        P.s.append('case twenty = '+vec([g for g,v in bank]))
        args=vec(['turn('+held[c][0]+')'for c in letters])
        seen10=[read('on'+c,'compare('+held[c][0]+',ten)')for c in letters]
        seen20=[read('at'+c,'compare('+held[c][0]+',twenty)')for c in letters]
        ck(f'refute reuse(ten,onA,{args})')
        ck(f'prove reuse(ten,{vec(seen10)},{args})')
        ck(f'prove compile(ten,onA,{args},10)')
        ck(f'prove reversible(ten,{vec(seen10)},onA,{args})')
        ck(f'refute perp({vec(seen20)})')
        ck(f'prove perp({vec(seen20+[prior])})')
        ck(f'refute covers({vec(seen20)},{prior})')
        ck(f'refute derive({vec(seen20)},{prior})')
        ck(f'prove force({vec(seen20)},0,{prior},"free")')
        ck(f'prove force({vec(seen20)},10,{prior},"infeasible")')
        ck(f'refute covers({prior},zEB)')
        ck(f'prove derive({vec(seen20+[prior])},zEB)')
        ck(f'refute perp({vec([prior]+one)})')
        two=[view(u+v,u+v)for u,v in product(letters,repeat=2)if u!=v]
        ck(f'prove perp({vec([prior]+one+two)})')
    l=view('L','ABAC');r=view('R','CABA')
    bit=read('diff'+tag,f'other({l},{r})')
    equal(bit,col('loop'+tag,[y for y in loop for _ in range(2)]),'crossError'+tag)
    # Compare the guarded signature against a direct conditional response.
    for j,c in enumerate(letters):
        gb,wb=held[c]
        applied=[P.mult(t,wb)for g,t in bank]
        if j==0:
            P.s.append('case signedGrades'+tag+' = '+vec([g for g,t in bank]))
            P.s.append('case live'+tag+' = '+vec([t for g,t in bank]))
            ck('prove reuse(live'+tag+','+prior+',[enact(minusI)])')
            ck('prove compile(live'+tag+','+prior+',[enact(minusI)],2)')
        hit=read('hit'+tag+c,'compare('+gb+',signedGrades'+tag+')')
        post=read('apply'+tag+c,vec([lit(t)for t in applied]))
        pre=read('stay'+tag+c,vec([lit(t)for g,t in bank]))
        branch=read('signed'+tag+c,f'branch({hit},{post},{pre})')
        fixed=read('actual'+tag+c,vec([lit(step(g,t,c)[1])for g,t in bank]))
        equal(branch,fixed,'guardError'+tag+c)
    if tag=='E':
        # One opening, one positive representative over each grade. The other sheet
        # is its central negative. Every loop is evaluated with guarded multiplication.
        cache={'':bank[::2]}
        def prefixbank(u):
            if u not in cache:cache[u]=[step(g,t,u[-1])for g,t in prefixbank(u[:-1])]
            return cache[u]
        for r,(u,column) in enumerate(checks):
            finalbank=prefixbank(u)
            assert [P.G[g]for g,t in finalbank]==[grade(m)for m in masks]
            ray=read('loopRead'+str(r),vec([charge(g,t)for g,t in finalbank]))
            pred=col('loopExpected'+str(r),[int(x<0)for x in column])
            equal(ray,pred,'loopError'+str(r))
    # The shortest global sign toggle for the total four-actuator bank.
    final=view('Global',globalword)
    ck(f'prove force(other({prior},{prior}),0,other({prior},{final}),1)')
    simple=[]
    for v in routes:
        g,k=walk(a,w,v[:4]+'E'+v[4:])
        assert P.G[g]==128
        simple.append(charge(g,k))
    ordered=read('lit'+tag,vec([simple[x]for x in tape]))
    equal(ordered,col('tap'+tag,map(par,tape)),'tapError'+tag)
    flipped=read('mate'+tag,vec([simple[tape[j]]for j in mates]))
    err=read('reverse'+tag,f'other({ordered},{flipped})')
    ck(f'prove force(other({err},{err}),0,{err},1)')
# Admitted matched pairs group by (route with exchanged bit set to zero, swap axis).
ms=[tape[i]&tape[j]for i,j in enumerate(mates)]
trans=[x^tape[mates[i]] for i,x in enumerate(tape)]
qv=[col('route'+str(k),(x>>k&1 for x in tape))for k in range(4)]
rv=[col('pair'+str(k),(x>>k&1 for x in ms))for k in range(4)]
flag=col('axis',switch)
ck(f'refute covers({vec(qv)},axis)')
ck(f'prove covers({vec(qv+[flag])},{vec(rv)})')
ck(f'refute covers({vec(rv+[flag])},litE)')
ck(f'prove derive({vec(qv)},litE)')
ck('prove force(axis,0,litE,"free")')
ck('prove force(axis,1,litE,"free")')
keys=list(dict.fromkeys(zip(ms,trans)))
assert len(keys)==12
for i in range(len(keys)):ck(f'prove force({vec(rv+[flag])},{i},litE,"free")')
ck('refute covers(axis,litE)')
file('Guard.obl','\n'.join(P.s)+'\n')
print('Guard judgments',sum(x.startswith(('prove','refute'))for x in P.s))
