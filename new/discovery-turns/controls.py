from roots import *
from bank import A
from discover import native
from functools import reduce
D=Path(os.getenv('DATA','data'))
wins=json.loads((D/'minima.json').read_bytes())
def charge(v):
    return reduce(lambda s,t:f'other({s},{t})',[f'p{k}' for k,a in enumerate(E) if a&v])
def actor(a):return f'p{E.index(a)}'
# All edges plus every chosen pullback path, including depths 0 and 3.
edges=[(v,[a],T(a,v)) for v in axes for a in E]
routes=[(r,s,v) for w in wins for v,r,s,b in w['plan']]
def term(r,s):
    t=charge(r)
    for a in s:t=f'turn({actor(a)},{t})'
    return t
rows=edges+routes
ports=','.join(map(actor,E))
Bmat=[sum(B(a,b)*b for b in E) for a in E]
s=f'model Pullbacks {{\n port [{ports}]\n compare = {Bmat}\n}}\n'
s+=f'read zero = {[0]*len(rows)}\n'
s+='case arrived = ['+','.join(term(r,q) for r,q,v in rows)+']\n'
s+='case stale = ['+','.join(term(r,q[:-1]) for r,q,v in rows)+']\n'
for k,a in enumerate(E):
    s+=f'read v{k} = {[B(a,v) for r,q,v in rows]}\n'
    for name,op in [('arrived','prove'),('stale','refute')]:
        s+=f'{op} force(zero,0,other(compare(p{k},{name}),v{k}),0)\n'
print('edge and route judgments',len(native('Pullbacks',s)['judgments']),flush=True)
# The last cost decision over center choices.
profiles=json.loads((D/'profiles.json').read_bytes())
p=[profiles[str(i)][0] for i in axes];o=[profiles[str(i)][1] for i in axes]
def bits(xs):return str(list(map(int,xs)))
s='model Choices { case 135 }\n'
s+=f'read zero = {[0]*135}\n'
for name,test in [('cheap',[a+b<=54 for a,b in zip(p,o)]),('hit',[a+b==55 for a,b in zip(p,o)]),
                  ('pair',[a<=47 for a in p]),('outer',[b<=8 for b in o])]:
    s+=f'read {name} = {bits(test)}\n'
s+='''prove force(zero,0,cheap,0)
prove force(zero,0,hit,"free")
prove force(zero,0,other(change(pair,outer),hit),0)
refute derive([pair],hit)
refute derive([outer],hit)
prove derive([pair,outer],hit)
refute covers([pair],hit)
refute covers([outer],hit)
prove covers([pair,outer],hit)
'''
print('decision checks',len(native('Choices',s)['judgments']),flush=True)
s='model Minima { case 4320 }\nread goal = '+str(list(range(4320)))+'\n'
for x in sorted({r[0] for w in wins for r in w['plan']}):s+=f'read s{x} = {list(A[x])}\n'
for w in wins:
    p=[r[0] for r in w['plan']]
    for drop in [None]+p:
        s+=('prove' if drop is None else 'refute')+' covers(['+','.join('s'+str(x) for x in p if x!=drop)+'],goal)\n'
print('minima and deletions',len(native('Minima',s)['judgments']))
