"""Reconstruct routes directly from signed turns. Select each target on first availability."""
from roots import *
from bank import A,span,L
from discover import native
from functools import reduce
from pathlib import Path
D=Path(os.environ['OUT'])
dual=[m for m in range(1,1024) if all(not (m&M[a]).bit_count()%2 for a in E)]
start=sorted(v for v in axes if any(M[v]&~m==0 for m in dual if m.bit_count()==5))
assert len(span(start))==256
F0=[(v,0) for v in start]
def step(frame,a):
    return [(T(a,v),s^(B(a,v)&coc(a,v))) for v,s in frame]
def make(word,panel,kind):
    left=set(panel);frame=F0
    stops=[];seen=set()
    assert len(left)==len(panel)
    for i in range(len(word)+1):
        if i:frame=step(frame,1<<int(word[i-1]))
        read=[]
        for k,(v,s) in enumerate(frame):
            seen.add(v)
            if v in left:read.append(k);left.remove(v)
        stops.append(dict(actor=None if i==0 else int(word[i-1]),frame=frame,read=read))
    assert not left
    if kind!='open':assert sorted(v for v,s in frame)==start
    if kind=='signed':assert frame==F0
    assert all(len(span(g&set(panel)))==16 for g in L)
    return dict(contract=kind,word=word,turns=len(word),reads=len(panel),exposed=len(seen),stops=stops)
solutions=[]
for r in open('evidence/paths12'):
    word,c,*p=r.split()
    solutions.append(make(word,list(map(int,p)),'open'))
assert len({a['word'] for a in solutions})==50
def choose(prefix,n,kind):
    lines=[z.split() for z in open(f'evidence/{prefix}{n}.log') if z[0].isdigit()]
    size,w,*p=lines[-1]
    assert int(size)==len(p)
    return make(w,list(map(int,p)),kind)
plans=[choose('repair',9,'open'),solutions[0]]
plans.extend(choose('return',n,'chart') for n in (12,14,15))
plans.extend(choose('slot',n,'signed') for n in (12,14,18))
def signed(v,s):
    return bytes(2-z for z in A[v]) if s else A[v]
def observed(plan):
    return [z['frame'][k] for z in plan['stops'] for k in z['read']]
def classes(cols):
    return Counter(Counter(zip(*cols)).values())
for z in plans+solutions:
    assert classes([signed(*r) for r in observed(z)])=={1:4320}
    if z in plans:print(z['contract'],z['word'],z['reads'],z['exposed'],[len(t['read']) for t in z['stops']])
for name,record in [('plans',plans),('open50',solutions)]:
    (D/(name+'.json')).write_text(json.dumps(record,separators=(',',':'))+'\n')
# Build all prefixes from actual ports; signed parity tracked separately.
def term(v,w):
    t=reduce(lambda a,b:f'other({a},{b})',[f'p{k}' for k,a in enumerate(E) if v&a])
    for i in w:t=f'turn(p{i},{t})'
    return t
R=[(start[k],z['word'][:i],v) for z in plans for i,t in enumerate(z['stops']) for k,(v,s) in enumerate(t['frame'])]
cmp=[sum(b*B(a,b) for b in E) for a in E]
txt='model Movement {\n port [p0,p1,p2,p3,p4,p5,p6,p7]\n compare = '+str(cmp)+'\n}\n'
txt+='read zero = '+str([0]*len(R))+'\n'
txt+='case moved = ['+','.join(term(v,w) for v,w,x in R)+']\n'
txt+='case wrong = ['+','.join(term(v,w[::-1]) for v,w,x in R)+']\n'
for i,a in enumerate(E):
    txt+=f'read b{i} = {[B(a,x) for v,w,x in R]}\n'
    for kind,op in [('moved','prove'),('wrong','refute')]:
        txt+=f'{op} force(zero,0,other(b{i},compare(p{i},{kind})),0)\n'
print('port terms',len(R),len(native('Movement',txt)['judgments']),flush=True)
def name(v,s):return f'r{v}s{s}'
txt='model Stable { case 4320 }\nread goal = '+str(list(range(4320)))+'\n'
for v,s in sorted({r for z in plans for r in observed(z)}|set(F0)):
    txt+=f'read {name(v,s)} = {list(signed(v,s))}\n'
for z in plans:
    p=observed(z)
    for k in range(-1,len(p)):
        txt+=('prove' if k<0 else 'refute')+' covers(['+','.join(name(*r) for j,r in enumerate(p) if j!=k)+'],goal)\n'
txt+='refute covers(['+','.join(name(*r) for r in F0)+'],goal)\n'
print('signed tests',len(native('Stable',txt)['judgments']),flush=True)
# If state and reader move together, signs and grades cancel by equivariance.
assert classes([A[v] for v in start])=={1920:1,24:100}
for a in E:
    for v in axes:
        u=T(a,v);b=B(a,v)&coc(a,v)
        assert T(a,u)==v and (B(a,u)&(1^coc(a,u)))==b
