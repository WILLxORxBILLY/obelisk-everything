"""Discover a minimum extra record from actual primitive contact parities."""
from check import *
from discover import Core,native,Net
from functools import reduce
from itertools import combinations
from pathlib import Path
import ast
base=D
os.environ['OUT']=str(base/'native')
import discover
discover.OUT=base/'native';discover.OUT.mkdir(exist_ok=True)
v=json.loads((base/'invariant.json').read_text())
data,trees,_=parse('opt')
roots=list(map(int,v['roots']))
assert roots==list(trees)[1:]
m=v['immediate'];y=v['optimal']
goal=[int(a!=b) for a,b in zip(m,y)]
assert len(set(m))==32
def port(v):
    return reduce(lambda a,b:f'other({a},{b})',[f'p{i}' for i,x in enumerate(E) if x&v])
def parity(f):
    return [k%2 for k in sorted(sum(B(a,x) for a in E) for x in data[f][2])]
rows=[parity(f) for f in roots]
assert all(parity(f)==parity(r) for f,(r,p,frame) in data.items())
probes=list(map(list,zip(*rows)))
c=Core()
# m is known. What must be added to force the premium, or the entire flow row?
rec=[sorted(set(m)).index(x) for x in m]
def repair(tag,targets,probes):
    ans=c(tag,records=rec,targets=targets,probes=probes)['repair']
    assert ans['sufficient']
    print(tag,ans['minimum'],ans['probes'])
    return ans['probes']
one=repair('need',goal,probes)
two=repair('flow',list(range(35)),probes)
assert len(one)==1 and len(two)==2
u,w=two
bit=[a^b for a,b in zip(probes[u],probes[w])]
repair('compressed',list(range(35)),[bit])
c.close()
# Feed every actual slot as a port term in contact-count order.
txt='model Contacts {\n port [p0,p1,p2,p3,p4,p5,p6,p7]\n compare = '+str([sum(b*B(a,b) for b in E) for a in E])+'\n}\n'
txt+=f'read zero = {[0]*35}\n'
def column(name,col):return f'read {name} = {list(col)}\n'
for j in range(10):
    grades=[sorted(data[f][2],key=lambda x:sum(B(a,x) for a in E))[j] for f in roots]
    txt+=f'case slot{j} = ['+','.join(map(port,grades))+']\n'
    expr=reduce(lambda a,b:f'other({a},{b})',[f'compare(p{i},slot{j})' for i in range(8)])
    txt+=column(f'x{j}',probes[j])+f'prove force(zero,0,other(x{j},{expr}),0)\n'
print('ports',len(native('Contacts',txt)['judgments']))
txt='model Premium { case 35 }\n'+column('local',m)+column('need',goal)+column('target',range(35))+column('extra',bit)
for i,p in enumerate(probes):txt+=column('x'+str(i),p)
txt+='prove force(local,842,need,"free")\nrefute covers([local],need)\n'
txt+=f'prove covers([local,x{one[0]}],need)\n'
for i in range(10):txt+=f'refute covers([local,x{i}],target)\n'
txt+=f'prove covers([local,other(x{u},x{w})],target)\n'
for j in range(5):txt+=column('b'+str(j),[(x>>j)&1 for x in rec])
txt+='prove derive([b0,b1,b2,b3,b4,extra],need)\n'
r=native('Premium',txt)
e=r['judgments'][-1]['evidence']
net=Net(6);net.roots.append(net.formula(ast.parse(e['formula'],mode='eval').body))
print('tests',len(r['judgments']),'changes',e['tree_change_cost'],'shared',net.result()['ands'])
discover.dump('spend.json',dict(indices=two,records=rec,truth=goal,correction=bit,**net.result()))
from controller import dispatch
program=dict(bits=list(range(6)),**net.result())
assert [dispatch(program,j+(k<<5)) for j,k in zip(rec,bit)]==goal
print('replayed',len(goal),'entry decisions')
