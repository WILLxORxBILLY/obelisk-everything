"""Inputs: historical executable and output directory. Run in recorder."""
import json,sys,hashlib,subprocess as sp,re
from collections import Counter,deque
from functools import lru_cache
from pathlib import Path
from itertools import product, combinations
from tempfile import TemporaryDirectory
assert __debug__
bin=Path(sys.argv[1]).resolve()
out=Path(sys.argv[2]);out.mkdir(exist_ok=True,parents=True)
def save(file,value):
    (out/file).write_text(json.dumps(value,separators=(',',':'),sort_keys=True)+'\n')
def git(p):return sp.check_output(['git','show',p]).decode()
def sha(x):return hashlib.sha256(x).hexdigest()
ledger={}
def run(key,code,keep=False):
    if type(code)==list:code='\n'.join(code)+'\n'
    if keep:(out/(key+'.obl')).write_text(code)
    with TemporaryDirectory() as t:
        for inv in [0,1]:
            src=re.sub('(?m)^(prove|refute) ',lambda m:'refute ' if m[1]=='prove' else 'prove ',code) if inv else code
            file=Path(t)/'machine.obl';file.write_text(src)
            def invoke():
                p=sp.run([bin,'run',file],capture_output=True)
                if p.returncode!=2*inv: raise ValueError(key,inv,p.returncode,p.stderr[:300],p.stdout[:250])
                return p.stdout
            raw=invoke()
            assert invoke()==raw
            obj=json.loads(raw)['payload']
            assert obj['input']['source_sha256']==sha(src.encode())
            r=obj['result']
            assert r['judgments'] and all(j['satisfied']!=inv for j in r['judgments'])
            name=key+('-reverse' if inv else '')
            ledger[name]=[sha(src.encode()),sha(raw),len(r['judgments']),inv*2]
            if not inv:
                v=r['values']
                if keep:save(key+'.json',r['judgments'])
    print(key,len(r['judgments']),'twice 0, twice 2',flush=True)
    return v
def names(items):return '['+','.join(map(str,items))+']'
def n(x):return 'p'+str(x)
for key in ['ContactE','LineE']:
    run(key,git('367df332e3b7b92196c4ac6a522305efe0ecb3e6:new/relational-origin/contact/'+key+'.obl'))
run('Bud',git('f3f5749ee8594573a1e1e553a9cab31f1d4dfa50:new/observable-act/regeneration/data/Bud.obl'))
panel=Path('../routed/generated/Panel.obl').read_text()
book=panel.split('case grades')[0].splitlines()
more=['read joint = change(ha,hc)','refute covers(ha,joint)','refute covers(hc,joint)',
      'refute covers(f,joint)','prove force(ha,0,joint,0)','prove force(ha,1,joint,"free")',
      'prove force(ha,2,joint,"infeasible")','prove derive([ha,hc],joint)',
      'prove reuse(grades,joint,[turn(p1),turn(p7)])','prove compile(grades,joint,[turn(p1),turn(p7)])']
v=run('Joint',panel.splitlines()+more,True)
G=sorted(int(key[3:]) for key in v if key.startswith('col'))
B={(a,x):v['col'+str(a)][i] for i,x in enumerate(G) for a in G}
def b(a,x):return B[a,x]
def j(x):return b(1,x)*b(7,x)
assert [j(x) for x in G]==v['joint'] and len(G)==120
print('joint',Counter(v['joint']))
table=book+['case grades = '+names(map(n,G)),'read f = compare(p2,grades)','prove covers(f,f)']
for a in G:
    for x in G:table.append(f'u{a}x{x} = turn(p{a},p{x})')
u=run('Transitions',table)
T={(a,x):u[f'u{a}x{x}']['coord'] for a in G for x in G}
assert all(T[a,x]==x^(a*b(a,x)) and T[a,T[a,x]]==x for a,x in T)
a,c=2,1
reps={}
for x in G:
    if x in (a,c,a^c):continue
    for y in G:
        reps.setdefault((b(x,a),b(x,c),b(x,y),b(a,y),b(c,y)),(x,y))
assert len(reps)==32
reps=dict(sorted(reps.items()))
actors=(0,a,c,a^c)
def move(row,k):return bytes(T[k or x,y] for (x,_),y in zip(reps.values(),row))
start=bytes(y for x,y in reps.values())
plus=move(move(start,a),c);minus=move(move(start,c),a)
goal=bytes((minus[i] if bits[1] else plus[i]) if bits[0] else start[i] for i,bits in enumerate(reps))
layers=Counter();seen={start:()};q=deque([start])
while q:
    r=q.popleft();layers[len(seen[r])]+=1
    if r==goal:break
    for k in actors:
        z=move(r,k)
        if z not in seen:seen[z]=seen[r]+(k,);q.append(z)
W=seen[goal];print('oriented word',W,'popped',sorted(layers.items()))
assert len(W)==14
V=(2,4)
mux=W+V+W+V+W
def apply(y,w,x=None):
    for k in w:y=T[k or x,y]
    return y
for x in G:
    for y in G:
        assert apply(y,mux,x)==(apply(y,V) if b(2,x) else y)
        assert apply(y,W,x)==(apply(y,((1,2) if b(x,1) else (2,1))) if b(x,2) else y)
print('46-slot binary switch all',len(T))

pairs=[p for p in combinations(G,2) if not b(*p)]
def find_roles():
    for z in G:
        if z in (1,7) or z^6 not in G:continue
        bank=(1,7,z,z^6)
        def get(op):
            return next((P for P in pairs if all(apply(y,P)==bank[op(i)] for i,y in enumerate(bank))),None)
        if not all(apply(y,V)==bank[i^1] for i,y in enumerate(bank)):continue
        F=get(lambda i:i^2);H=get(lambda i:i^(i>>1))
        if F and H:
            reads=[next(a for a in G if [b(a,y) for y in bank]==[(i>>k)&1 for i in range(4)]) for k in (0,1)]
            return bank,F,H,reads
Z,F,H,reads=find_roles()
print('e,t bank',Z,'flip e,t, shear, readers',V,F,H,reads)
@lru_cache(None)
def factor(P):
    a,d=P
    for l in G:
        if not b(a,l) or not b(d,l):continue
        m=a^d^l;h=a
        if m not in G or b(l,m):continue
        for w in G:
            if w in (a,d,l,m,h) or any(b(w,i) for i in (a,d,l,h)):continue
            R=(l,m);S=(h,w)
            if all(apply(y,(R+S)*2)==apply(y,P) for y in G):return R,S
    raise ValueError(P)
routes={V:()};queue=deque([V])
while queue:
    p=queue.popleft()
    for l in [1<<i for i in range(8)]:
        r=tuple(sorted(T[l,i] for i in p))
        if r not in routes:
            routes[r]=routes[p]+(l,);queue.append(r)
assert set(routes)==set(pairs)
print('silent pairs',len(routes),'route lengths',sorted(Counter(map(len,routes.values())).items()))
def path(k):
    if k==2:return ()
    if b(2,k):return (k^2,)
    v=next(i for i in G if b(2,i) and b(k,i))
    return (k^v,2^v)

# Instructions (target,actor). Positive constants, -s reads resident s.
def fix(i,w):return [(i,k) for k in w]
def strip(w):
    v=[]
    for t in w:
        if v and v[-1]==t:v.pop()
        else:v.append(t)
    return v
def query(i,s,k,P):
    assert i!=s
    u=path(k);v=routes[tuple(sorted(P))]
    assert apply(k,u)==2 and apply(2,u)==k
    R=tuple(apply(r,u[::-1]) if r else -s for r in mux)
    return strip(fix(i,v[::-1]+u+R+u[::-1]+v))
def condition(i,P,terms):
    if not terms:return fix(i,P)
    if len(terms)==1:return query(i,*terms[0],P)
    R,S=factor(P)
    k=len(terms)//2
    U=condition(i,R,terms[:k]);D=condition(i,S,terms[k:])
    return strip((U+D)*2)
def raw(i,P,*args):return condition(i,P,[(0,k) for k in args])
def play(row,word,trace=False):
    g=list(row);h=[]
    for i,k in word:
        actor=k if k>0 else g[-k]
        if trace:h.append(b(actor,g[i]))
        g[i]=T[actor,g[i]]
    return (tuple(g),bytes(h)) if trace else tuple(g)
for k in (1,2,7,34):
    for P in [F,V,H]:
        program=query(1,0,k,P)
        assert all(play((x,y),program)==(x,apply(y,P) if b(x,k) else y) for x,y in product(G,repeat=2))
print('query controls OK')

# Compute J, borrow the sheet as control, remove J, and compensate the sheet.
U=raw(1,V,1,7)
D=query(0,1,reads[0],H)
correction=strip(U+raw(1,V,1,7,32))
A=strip(raw(1,V,2)+raw(1,V,1,34)+fix(1,F)+raw(1,F,1)+raw(1,F,7)+raw(1,F,1,7)+[(0,1)])
C=strip(fix(1,H)+raw(1,V,2)+raw(1,V,7,2)+[(0,7)])
base=U+D+U+D
K=base+correction
programs={'A':A,'C':C,'K':K,'U':U,'D':D,'fix':correction}
bits=lambda x:(b(1,x),b(7,x),b(2,x),b(34,x))
cases=[(x,Z[2*t+e]) for x in G for t in range(1+int(not(b(1,x)|b(7,x)))) for e in range(2)]
assert len(cases)==304
def expected(row,op):
    x,y=row
    t,e=divmod(Z.index(y),2)
    a,c,f,r=bits(x)
    if op=='A':return T[1,x],Z[2*(t^((1-a)*(1-c)))+(e^f^(a*r))]
    if op=='C':return T[7,x],Z[2*t+(e^t^((1-c)*f))]
    if op=='U':return x,Z[2*t+(e^j(x))]
    if op=='D':return (apply(x,H) if e else x),y
    if op=='K':return expected(expected(row,'A'),'C') if j(x) else row
flip=lambda row:(row[0],row[1]^6)
actions={};prices={};detail={}
prior=json.loads(Path('../routed/generated/lift.json').read_text())
for name in ['A','C','K','U','D']:
    word=programs[name]
    states=[];logs=[]
    for i,row in enumerate(cases):
        z,t=play(row,word,True)
        assert z==expected(row,name) and play(z,word[::-1])==row
        states.append(cases.index(z));logs.append(t)
    if name in 'AC':assert states==prior['actions'][int(name=='C')]
    actions[name]=states
    costs=[len(word),len(set(logs)),min(map(sum,logs)),max(map(sum,logs)),len(set(w for i,w in word if w>0))]
    prices[name]=costs
    leaks=[]
    for i,s in enumerate(cases):
        for g in ['A','C']:
            h=cases.index(expected(s,g))
            if logs[h]!=logs[i]:leaks.append([i,h,next(k+1 for k,(a,b1) in enumerate(zip(logs[h],logs[i])) if a!=b1)])
    print(name,'attempts, traces, min/max hits, actors',costs,'first split',leaks[:1])
    detail[name]=dict(split=leaks[:1],hits=list(map(sum,logs)))
assert all(play(s,K+K)==expected(s,'U') and play(s,4*K)==s and play(s,A+C)==flip(play(s,C+A)) for s in cases)
assert all(play(s,base)[0]==play(s,K)[0] for s in cases)
bad=sum(play(s,base)!=play(s,K) for s in cases)
assert bad==24
print('uncompensated K grade errors 0, signed errors',bad)
print('initial cuts K',list(map(len,[U,D,U,D,correction])))
print('actor union',sorted({k for w in (A,C,K) for i,k in w if k>0}))
krow=lambda x:expected((x,1),'K')[0]
badlin=next((x,y,x^y) for x,y in combinations(G,2) if b(x,y) and krow(x)^krow(y)!=krow(x^y))
print('nonlinear hot triple',badlin,list(map(krow,badlin)))
print('Z first clash',next((x,y) for x,y in combinations(G,2) if expected((x,1),'K')[1]!=expected((y,1),'K')[1]))
print('pair factors',[(p,factor(p)) for p in (V,F,H)])

axes=[1<<i for i in range(8)]
dual=[next(z for z in G if all(b(z,u)==int(a==u) for u in axes)) for a in axes]
meter=strip(sum([condition(2,V,[(0,l),(1,m)]) for l,m in zip(axes,dual)],[]))
programs['meter']=meter
assert all(b(x,y)==sum(b(x,l)*b(y,m) for l,m in zip(axes,dual))%2 for x,y in product(G,repeat=2))
print('dual frame',dual,'meter slots',len(meter))
import numpy as np
states=np.array(list(product(G,G,[1,7])),dtype=np.uint8).T
tt=np.zeros((256,256),dtype=np.uint8)
for key,z in T.items():tt[key]=z
def seq(states,w):
    for i,k in w:states[i]=tt[k if k>0 else states[-k],states[i]]
init=states.copy()
seq(states,meter)
assert (states[2]==np.array([z^(6*b(x,y)) for x,y,z in init.T])).all()
seq(states,[(1,0)]+meter[::-1])
assert (states[2]==init[2]).all() and (states[1]==tt[states[0],init[1]]).all() and (states[0]==init[0]).all()
print('meter enter, turn, restore',len(init.T))
def bill(w):
    return len(w)+2*sum(len(meter) if k<=0 else len(query(2,i,k,V)) for i,k in w)
print('metered lengths',[(g,bill(programs[g])) for g in ('A','C','K')])
save('machine.json',dict(axes=axes,dual=dual,grades=G,B=[sum(b(x,l)*l for l in axes) for x in axes],
    reps=list(reps.values()),W=W,Z=Z,reads=reads,prices=prices,actions=actions,detail=detail,cases=cases,
    programs=programs,nonlinear=badlin,depths=sorted(layers.items())))

# Native direct witnesses for the synthesized words, without a host branch.
def direct(name,trials):
    program=book.copy();target=[];actual=[]
    for i,(row,w) in enumerate(trials):
        roles=list(map(n,row))
        for p,(idx,k) in enumerate(w):
            a=n(k) if k>0 else roles[-k]
            key=f'row{i}slot{p}'
            program.append(f'{key} = turn({a},{roles[idx]})')
            roles[idx]=key
        actual.extend(roles)
        target.extend(map(n,play(row,w)))
    program+=['case finals = '+names(actual),'case wanted = '+names(target),
              'read zero = '+names(0 for i in actual)]
    for k in axes:
        program+=['prove force(zero,0,other(compare(p%d,finals),compare(p%d,wanted)),0)'%(k,k)]
    run(name,program,True)
direct('Selector',[(row,fix(1,W)) for row in reps.values()])
direct('Contact',[(cases[i],w) for i,w in [(0,A),(3,C),(4,K),(5,K),(0,K)]]+
       [((2,1,1),meter),((2,1,1),meter+[(1,0)]+meter[::-1])])
save('receipts.json',ledger)

# Close the integrated public monitor without a data-selected instruction.
# Roles 2,3,4,5 are z,u,p,J, all encoded by 1/7. Role 6 is a serial output.
def plus(i,s):return query(i,s,39,V)
def both(i,s,t):return condition(i,V,[(s,39),(t,39)])
monitor={'A':plus(3,4)+fix(2,V),'C':fix(4,V)+plus(2,3),
         'K':both(3,4,5)+plus(2,5)+plus(4,5)+both(2,3,5)}
launch=raw(5,V,1,7)
def bit(k):return 1^6*k
def pack(z,u,p,m):return tuple(map(bit,(z,u,p,m)))
def update(g,z,u,p,m):
    if g=='A' or g=='K' and m:u^=p;z^=1
    if g=='C' or g=='K' and m:p^=1;z^=u
    return pack(z,u,p,m)
for s in product(range(2),repeat=4):
    for g in monitor:assert play((1,1)+pack(*s),monitor[g])[2:]==update(g,*s)
print('launch',len(launch),'monitor lengths',[(g,len(w)) for g,w in monitor.items()])
def audit(x):
    return [b(k,x) for k in (1,7,8,19,97,128)]+[(1^b(1,x))*b(34,x)]
def walsh(x):
    *L,R=audit(x)
    return [R^(sum(L[k] for k in range(6) if m>>k&1)%2) for m in gray]
gray=[i^(i>>1) for i in range(64)]
probes=(1,7,8,19,97,128)
R=strip(raw(6,V,34)+raw(6,V,1,34))
stream=[R]+[raw(6,V,probes[(i^k).bit_length()-1]) for i,k in zip(gray,gray[1:]+[0])]+[R[::-1]]
# Verify every serial symbol, not just the last one.
def panel(row):
    samples=[];s=row
    for i,w in enumerate(stream):
        s=play(s,w)
        if i<64:samples.append(b(39,s[6]))
    assert samples==walsh(row[0]) and s==row
print('serial audit slots',sum(map(len,stream)))
for x in G:
    s=(x,1)+pack(0,1,0,0)+(1,)
    boot=play(s,launch)
    assert boot[2:6]==pack(0,1,0,j(x))
    panel(boot)
# A full committed pulse word includes reciprocal control. All three registers
# (oriented case, monitor and serial read scratch) return simultaneously.
cycle='AKCK'*4
def packet(word):
    return launch+sum([programs[g]+monitor[g] for g in word],[])+launch[::-1]
states=np.array([r+pack(0,1,0,0)+(1,) for r in cases],dtype=np.uint8).T
initial=states.copy()
seq(states,launch)
for g in cycle:
    seq(states,programs[g]+monitor[g])
    assert all(j(row[0])==b(39,row[5]) for row in states.T)
seq(states,launch[::-1])
assert (states==initial).all()
print('cycle',cycle,len(packet(cycle)),len(cases),'combined returns')
# Absolute launch reachability, no initial t bit chooser.
reached={(x,1) for x in G}
for k in range(8):
    expanded=reached|{expected(s,g) for g in 'AC' for s in reached}
    if expanded==reached:break
    reached=expanded
assert reached==set(cases)
print('from blank, maximum shortest launch distance',k)
for g in 'ACK':
    print('packet',g,len(programs[g])+len(monitor[g]))
save('public.json',dict(monitor=monitor,launch=launch,cycle=cycle,gray=gray,stream=stream))
