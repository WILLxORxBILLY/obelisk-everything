"""Force minimum counterexamples by separating a full demand from all feasible ones."""
from blind import *
import ast,discover
from collections import Counter
discover.OUT=D/'conflicts'
discover.OUT.mkdir(exist_ok=True)
core=discover.Core()
tables={};words=[];sizes=Counter()
def conflict(c,group):
    key=(c,tuple(group))
    if key in tables:return tables[key]
    assert len(group)==6
    allowed=[m for m in range(64) if not m or win(tuple(x for j,x in enumerate(group) if m>>j&1),frozenset(),c,3)]
    # Include a separate demand row even if the whole group is feasible.
    n=1+len(allowed)
    p=[[1]+[(m>>j)&1 for m in allowed] for j in range(6)]
    goal=[1]+[0]*len(allowed)
    name='Core'+str(len(tables))
    a=core(name,records=[0]*n,targets=goal,probes=p)['repair']
    assert a['sufficient']==(63 not in allowed)
    row=dict(name=name,frame=c,inputs=group,feasible=allowed)
    tables[key]=row
    if not a['sufficient']:return row
    b=a['probes'];selected=[group[j] for j in b]
    assert not win(tuple(selected),frozenset(),c,3)
    sizes[len(b)]+=1
    src=f'model {name} {{ case {n} }}\nread goal = {goal}\nread zero = {[0]*n}\n'
    for j,col in enumerate(p):src+=f'read v{j} = {col}\n'
    def rec(idx):return '['+(','.join('v'+str(i) for i in idx) or 'zero')+']'
    src+=f'prove covers({rec(b)},goal)\n'
    for j in b:src+=f'refute covers({rec([k for k in b if k!=j])},goal)\n'
    conjunction='v'+str(b[0])
    for j in b[1:]:conjunction=f'change({conjunction},v{j})'
    src+=f'prove force(zero,0,other(goal,{conjunction}),0)\nprove derive({rec(b)},goal)\n'
    result=discover.native(name,src)
    row.update(selected=selected,ties=a['optimal_count'],formula=result['judgments'][-1]['evidence']['formula'])
    return row
for path in Path('evidence/cores.log').read_text().splitlines():
    f,a,b,c=map(int,path.split()[:4]);seen=F[f]|F[a]|F[b]
    groups={}
    for j,s in enumerate(L):
        if s.isdisjoint(seen):groups.setdefault(s&F[c],[]).append(j)
    rows=[conflict(c,g) for g in groups.values()]
    chosen=min((r['selected'] for r in rows if 'selected' in r),key=len)
    assert len(chosen)==len(ast.literal_eval(path.split("minimal ")[1].split(" common")[0]))
    words.append(dict(path=[f,a,b,c],tables=[r['name'] for r in rows],chosen=chosen))
core.close()
discover.dump('audit.json',dict(tables=list(tables.values()),words=words))
print('groups',len(tables),'minimal cardinalities',sorted(sizes.items()))
print('words',len(words),'selected',[w['chosen'] for w in words])
