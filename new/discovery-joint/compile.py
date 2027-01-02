"""Specialize the earlier clock compiler to fixed and optional charged actors."""
from audit import *
from discover import Core,native,Net
import ast
key=sys.argv[2]
directory=Path(sys.argv[3])
extra=int(key)
menu=E+([extra] if extra else [])
P=json.load(open(directory/('five.json' if extra else 'plans.json')))[key]
def execution(i):
    path,w,tr=execute(i,P,menu)
    a=[];mask=0;last=0
    for y,(word,j,v,s) in zip(path,tr):
        a.extend(11+x for x in word[last:])
        last=len(word)
        mask|=int(y!=1)<<len(a)
        a.append(1+j)
    assert mask.bit_count()==4 and mask.bit_length()==len(a) and last==len(w)
    return mask,a
data=[execution(G[g][0]) for g in L]
n=max(len(a) for m,a in data)
print('ticks',n)
c=Core()
# All pairs with distinct next actions must differ on a retained previous hit bit.
# Split only when the residual exceeds the native twelve-probe capacity.
def repair(t,rows,goal):
    d={x^y for i,x in enumerate(rows) for j,y in enumerate(rows[:i]) if goal[i]!=goal[j]}
    assert 0 not in d
    minimal=[]
    for e in sorted(d,key=lambda x:(x.bit_count(),x)):
        if not any(k&e==k for k in minimal):minimal.append(e)
    def solve(edges,used):
        union=0
        for e in edges:union|=e
        if union.bit_count()<=12:
            probes=list(items(union))
            ans=c('tick'+str(t),records=[m&used for m in rows],targets=goal,
                  probes=[[(m>>a)&1 for m in rows] for a in probes])['repair']
            assert ans['sufficient']
            return used|sum(1<<probes[k] for k in ans['probes'])
        return min((solve([e for e in edges if not e>>k&1],used|1<<k) for k in items(edges[0])),
                   key=lambda x:(x.bit_count(),x))
    r=solve(minimal,0)
    assert all(e&r for e in d)
    return list(items(r))
def column(z):return str(list(z))
program=[]
for t in range(n):
    active=[(m&((1<<t)-1),a[t]) for m,a in data if len(a)>t]
    rows,goal=zip(*active)
    bits=repair(t,rows,goal)
    print(t,len(active),len(set(goal)),len(bits),bits,flush=True)
    txt='model Tick { case '+str(len(rows))+' }\n'
    txt+='read zero = '+column(0 for _ in rows)+'\n'
    txt+='read goal = '+column(goal)+'\n'
    for k in bits:txt+=f'read x{k} = '+column(m>>k&1 for m in rows)+'\n'
    def rec(b):return '['+(','.join(f'x{k}' for k in b) or 'zero')+']'
    txt+=f'prove covers({rec(bits)},goal)\n'
    for k in bits:txt+=f'refute covers({rec([i for i in bits if i!=k])},goal)\n'
    for j in range(5):
        txt+=f'read b{j} = '+column(a>>j&1 for a in goal)+'\n'
        txt+=f'prove derive({rec(bits)},b{j})\n'
    z=native('Tick%02d'%t,txt)
    net=Net(max(1,len(bits)))
    tree=0
    for test in z['judgments'][-5:]:
        e=test['evidence'];tree+=e['tree_change_cost']
        net.roots.append(net.formula(ast.parse(e['formula'],mode='eval').body))
    program.append(dict(bits=bits,tree=tree,**net.result()))
c.close()
print('core calls',len(c.log),'tree changes',sum(q['tree'] for q in program),'shared',sum(q['ands'] for q in program),'nodes',sum(len(q['nodes']) for q in program))
save('controller.json',program)
