"""Signed predecessor compiler. All generated artifacts are beneath the output directory."""
import argparse, ast, os, sys
from pathlib import Path
here=Path(__file__).resolve().parent
ap=argparse.ArgumentParser()
ap.add_argument('--out',type=Path,default=here)
dir27=ap.parse_args().out.resolve()
os.environ['DEST']=str(dir27)
prev=here.parents[1]/'blueprint-symbolic'
sys.path.insert(0,str(here.parents[1]/'blueprint-derive/compiler'))
from tools25 import *
from circuits import Net
from math import factorial

def inst(tag):
    script=(prev/f'guard/run/Commission{tag}.obl').read_text()
    body=script.split('case paid')[0].splitlines()
    axes=script.split('case paid = [')[1].split(']')[0].split(',')[:4]
    return body,axes

def add(xs):
    return reduce(lambda a,b:f'other({a},{b})',xs)

def discover(tag):
    # Stage the parity of a candidate predecessor within the installed chart.
    # An even number of payments by the same actor adds zero to the grade.
    # The representative is a syntactic comparison probe, before prefix filtering.
    lines,H=inst(tag)
    lines+=['nil = other(p0,p0)','case axes = '+arr(H)]
    for i,x in enumerate(H):
        lines.append(f'read gram{i} = compare({x},axes)')
    t=[];xs=[]
    for ix,(p,k,c,s,a) in enumerate(keys):
        # Choose the initial target as p7 (B entry at actor 1 is 0) or p7+A0.
        # Encode the two aggregate parities below and above actor 1 via actors 0 and 2.
        r='other(p7,'+H[0]+')' if p else 'p7'
        lines.append(f'start{ix} = {r}')
        v=[h for h,y in zip(H,[k^c^s,c,s,0]) if y]
        lines.append(f'larger{ix} = {H[2] if s else "nil"}')
        lines.append(f'pre{ix} = '+add(['start'+str(ix)]+v))
        t.append('pre'+str(ix));xs.append('larger'+str(ix))
    lines+=['case entrance = '+arr(f'start{i}' for i in range(len(keys))),
            'case candidate = '+arr(t),'case high = '+arr(xs),
            f'read initial = compare({H[1]},entrance)',
            f'read hit = compare({H[1]},candidate)',
            f'read cross = compare({H[1]},high)',
            'read room = '+arr(v[-1] for v in keys),
            'read yes = change(hit,room)',
            'read blank = other(room,room)',
            'read right = change(yes,cross)',
            'read left = other(right,yes)',
            'read identifier = '+arr(range(len(keys))),
            'prove perp([gram0,gram1,gram2,gram3])',
            'refute covers(hit,yes)','refute covers(yes,right)',
            'prove covers(identifier,right)']
    v=lang('Acquire'+tag,'\n'.join(lines))
    assert [v[f'gram{i}'] for i in range(4)]==[[int(i!=j) for j in range(4)] for i in range(4)]
    assert v['initial']==[z[0] for z in keys]
    return {k:v[k] for k in ['hit','cross','room','yes','left','right']}

keys=list(product((0,1),repeat=5))
readings=discover('E')
assert readings==discover('U')
print('Original E/U charts agree on all',len(keys),'formal branch rows')
# A denied branch erases both contributions. An accepted one keeps or swaps them.
# Encode the images of the two signed one-word inputs as channel numbers 1,2 (0 = no image).
acts=[(0,l+2*r,r+2*l) for l,r in zip(readings['left'],readings['right'])]
def compose(x,y): return tuple(y[i] for i in x)
table=[[acts.index(compose(x,y)) for y in acts] for x in acts]
repair=core('observe',records=readings['hit'],targets=acts,probes=[readings['room'],readings['cross']])
assert repair['repair']['minimum']==2
finite=core('orientation',records=readings['yes'],targets=acts,table=table,probes=[readings['cross']])
assert finite['memory']['states']==2 and finite['repair']['minimum']==1
rp=finite['repair']
responses=runprog('repair',rp['decoder'],rp['record_ids'])
assert responses==classes(acts)
m=core('closed',records=responses,targets=acts,table=table)['memory'];ids=m['ids']
assert ids==classes(acts) and m['states']==3 and finite['repair']['minimum']==1
assert runprog('decode',m['target']['decoder'],ids)==ids
ii,jj=zip(*product(range(len(keys)),repeat=2))
acts2=core('compose','applyDecision',program=m['compose'],ids=[ids[i] for i in ii],right=[ids[j] for j in jj])['outputs']
assert acts2==[ids[table[i][j]] for i,j in zip(ii,jj)]
identity=acts.index((0,1,2))
answer=[acts[m['representatives'][acts2[i*len(keys)+identity]]] for i in range(len(keys))]
targets=[[int(r[1]!=0),int(r[1]==2)] for r in answer]
assert targets==[list(t) for t in zip(readings['yes'],readings['right'])]
print('Core hit collision',repair['current'],'minimum repair 2. Admission collision',finite['current'],'minimum repair 1, three actions, pair compositions',len(acts2))
save('evidence/core.json',corelog)

def derive(name,args,y):
    k=len(args[0]);n=len(args)
    lines=model('E')+[f'read b{i} = '+arr(x) for i,x in enumerate(zip(*args))]
    rec=arr('b'+str(i) for i in range(k))
    lines+=[f'prove perp({rec})','read label = '+arr(range(n))]
    for t,c in enumerate(zip(*y)):
        lines += [f'read y{t} = '+arr(c),f'prove covers(label,y{t})',
                  f'w{t} = derive({rec},y{t})',f'prove derive({rec},y{t})']
        for i in range(k):
            if any(c[l]!=c[l^(1<<(k-i-1))] for l in range(n)):
                weak=arr('b'+str(j) for j in range(k) if i!=j)
                lines.append(f'refute derive({weak},y{t})')
        lines += [f'f{t}x{i} = force(label,{i},y{t})' for i in range(n)]
    v=lang(name,'\n'.join(lines));net=Net(k)
    assert [[int(v[f'f{t}x{i}']['value']) for t in range(len(y[0]))] for i in range(n)]==y
    roots=[net.add(ast.parse(v[f'w{t}']['expr'],mode='eval').body) for t in range(len(y[0]))]
    print(name,len(y)*len(roots),'forced bits',dict(Counter(o for o,a,b in net.nodes)))
    return net,roots

branch=derive('Branch',keys,targets)
tri=list(product((0,1),repeat=3))
adder=derive('Add',tri,[[sum(v)%2,sum(v)//2] for v in tri])
def rust():
    v=['0','1','p','k','c','s','a']
    lines=['// Generated from original E/U panels, Core compose and archived native derive.',
           'pub fn branch(p:u8,k:u8,c:u8,s:u8,a:u8)->[u8;2] {']
    for op,i,j in branch[0].nodes:
        n='x'+str(len(v));gate='^' if op=='other' else '&'
        lines.append(f'    let {n} = {v[i]} {gate} {v[j]};');v.append(n)
    lines+=['    '+arr(v[i] for i in branch[1]),'}']
    return '\n'.join(lines)
save('generated/branch.rs',rust())

def contract(law,inputs):
    # Identify affine XOR one product of affines from the actual returned circuit.
    net,roots=law
    u=(1<<len(inputs))-1
    v=[0,u]+[sum(x<<i for i,x in enumerate(row)) for row in zip(*inputs)]
    for op,a,b in net.nodes:v.append((v[a]^v[b]) if op=='other' else (v[a]&v[b]))
    forms={X(v[j] for j in group):group for n in range(5) for group in combinations(range(1,5),n)}
    net=Net(3)
    def linear(bits0):
        return reduce(lambda x,y:net.gate('other',x,y),forms[bits0],0)
    out=[]
    for r in roots:
        if v[r] in forms:
            out.append(linear(v[r]))
            continue
        possibilities=[]
        for a,b in combinations(forms,2):
            h=v[r]^(a&b)
            if h in forms:
                possibilities.append((sum(len(forms[t]) for t in (a,b,h)),a,b,h))
        _,a,b,h=min(possibilities)
        out.append(net.gate('other',net.gate('change',linear(a),linear(b)),linear(h)))
    vals=v[:5]
    for op,a,b in net.nodes:vals.append((vals[a]^vals[b]) if op=='other' else (vals[a]&vals[b]))
    assert [vals[i] for i in out]==[v[i] for i in roots]
    print('Contracted exact adder',dict(Counter(o for o,a,b in net.nodes)))
    return net,out
adder=contract(adder,tri)

# The large calculation below is an independent bounded verification circuit.
# The constructor sees no mask, and does not solve any count as it emits the network.
class Arithmetic(Net):
    def __init__(self):
        super().__init__(4)
        self.mask=range(2,6)
        self.width={}
        self.overflows=[]
        self.edges=0
    def use(self,law,*args):
        net,roots=law;v=[0,1,*args]
        assert net.k==len(args)
        for op,a,b in net.nodes:v.append(self.gate(op,v[a],v[b]))
        return [v[i] for i in roots]
    def plus(self,left,right,n):
        carry=0;t=[]
        for i in range(n):
            x=left[i] if i<len(left) else 0
            y=right[i] if i<len(right) else 0
            val,carry=self.use(adder,x,y,carry)
            t.append(val)
        self.overflows.append(carry)
        return t
    @lru_cache(None)
    def count(self,q):
        if not any(q):return ([1],[0])
        # Every channel and partial sum is bounded by this multinomial.
        bound=factorial(sum(q))
        for k in q:bound//=factorial(k)
        n=bound.bit_length();self.width[q]=n
        v=[[],[]]
        for i,x in enumerate(q):
            if not x:continue
            c=q[:i]+(x-1,)+q[i+1:]
            yes,swap=self.use(branch,self.mask[i],sum(c)&1,c[i]&1,sum(c[i+1:])&1,1)
            keep=self.gate('other',yes,swap)
            counts=self.count(c)
            for t in range(2):
                inc=[self.gate('other',self.gate('change',keep,a),self.gate('change',swap,b))
                     for a,b in zip(counts[t],counts[t^1])]
                v[t]=self.plus(v[t],inc,n)
            self.edges+=1
        return v
    def any(self,L):
        t=0
        for v in L:
            t=self.gate('other',t,self.gate('change',self.gate('other',t,1),v))
        return t

def sym(i):
    return 'z' if i==0 else 'u' if i==1 else 'v'+str(i)
limit=(3,3,2,2)
allq=list(product(*(range(u+1) for u in limit)))
calc=Arithmetic()
readouts={q:calc.count(q) for q in allq}
# Numeric bit lengths are set by the unguarded upper bound, never by an answer.
total={q:calc.plus(*v,len(v[0])) for q,v in readouts.items()}
overflow=calc.any(calc.overflows)
# These concrete regression values are used only after count generation.
claims={(2,2,2,2):[28,16,44],(3,2,1,2):[0,0,0],(3,3,2,2):[102,78,180],(3,2,2,2):[68,44,112]}
checks=list(claims)
bad=calc.any([calc.gate('other',wire,(claims[q][i]>>j)&1)
              for q in checks for i,W in enumerate([*readouts[q],total[q]]) for j,wire in enumerate(W)])
def count_program(tag):
    lines,H=inst(tag)
    # Four independent toggles give every possible initial paid guard vector once.
    marks=[add(['p7']+[v for i,v in enumerate(H) if m>>i&1]) for m in range(16)]
    lines+=['case starts = '+arr(marks),'read z = '+arr([0]*16),
            'read u = '+arr([1]*16)]
    for i,h in enumerate(H):
        # This projection keeps the historical Lean pretty printer from expanding a large DAG as a tree.
        lines.append(f'read v{i+2} = read([compare({h},starts)],0)')
    for k,(op,a,b) in enumerate(calc.nodes,6):
        lines.append(f'read v{k} = {op}({sym(a)},{sym(b)})')
    lines+=[f'prove force(z,0,{sym(overflow)},0)']
    for j,q in enumerate(checks):
        for i,bits in enumerate([*readouts[q],total[q]]):
            lines.append(f'count{j}x{i} = '+arr(map(sym,bits)))
    mask=arr(map(sym,calc.mask))
    lines.extend([f'prove force({mask},0,{sym(bad)},0)',f'refute force({mask},0,{sym(bad)},1)'])
    return '\n'.join(lines)
bodies={tag:count_program(tag) for tag in 'EU'}
print('Arithmetic DAG',len(allq),'histograms',calc.edges,'edges, max width',max(calc.width.values()),'gates',dict(Counter(o for o,a,b in calc.nodes)))
print('Program byte lengths including LF', [len(v)+1 for v in bodies.values()])

@lru_cache(None)
def literal(mask,q):
    # Independent first-letter recursion on the current comparison vector.
    if not any(q):return 1,0
    a=[0,0]
    for i,h in enumerate(q):
        if h and (mask>>i)&1:
            d=q[:i]+(h-1,)+q[i+1:]
            x=literal(mask^15^(1<<i),d)
            flip=sum(q[:i])&1
            a[0]+=x[flip];a[1]+=x[1^flip]
    return tuple(a)

audit={}
for tag,body in bodies.items():
    v=lang('Count'+tag,body)
    def read(bits,m):
        return sum(v[sym(t)][m]<<i for i,t in enumerate(bits))
    answers=[]
    masks=[read(calc.mask,m) for m in range(16)]
    assert sorted(masks)==list(range(16)) and masks[0]==5
    for m,p in enumerate(masks):
        for q in allq:
            a,b=literal(p,q)
            actual=[read(bits,m) for bits in (*readouts[q],total[q])]
            assert actual==[a,b,a+b],(p,q,actual,a,b)
            answers.append([p,*q,*actual])
    audit[tag]=answers
    for j,q in enumerate(checks):
        for i,bits in enumerate([*readouts[q],total[q]]):
            assert [v[sym(t)] for t in bits]==v[f'count{j}x{i}']
    print(tag,len(answers),'native triples. Installed even, odd, total',[a[-3:] for a in answers if a[0]==5 and tuple(a[1:5]) in checks])
assert audit['E']==audit['U']
save('evidence/counts.json',audit['E'])
save('evidence/native.json',native)
save('evidence/outputs.json',[[*q,*[list(map(sym,bits)) for bits in (*readouts[q],total[q])]] for q in allq])
print(len(native),'programs, individually inverted judgments',sum(len(q['flips']) for q in native.values()))
