"""Synthesize a compositional guard circuit independent of the actor population."""
import sys,os,ast
from pathlib import Path
study=Path(__file__).resolve().parents[1]
os.environ.setdefault('DEST',str(study))
sys.path.insert(0,str(study.parent/'blueprint-derive/compiler'))
from tools25 import *
from circuits import Net
def record(word):
    need=d=0
    for a in word:
        if a=='!':need|=1<<d
        else:d^=1
    return need,d
witness={}
for n in range(6):
    for w in product('!~',repeat=n):witness.setdefault(record(w),''.join(w))
states=list(witness);words=list(witness.values())
assert len(states)==8
def run(w,bit):
    for a in w:
        if a=='!' and not bit:return -1
        bit^=int(a=='~')
    return bit
table=[[states.index(record(a+b)) for b in words] for a in words]
obs=[int(run(w,1)>=0) for w in words]
target=[(run(w,0),run(w,1)) for w in words]
f=core('wire',records=obs,targets=target,table=table,probes=[[d for _,d in states],[int(run(w,0)>=0) for w in words]])
m=f['memory'];ids=m['ids']
assert m['states']==7 and ids==classes(target) and f['repair']['minimum']==2
assert runprog('decode',m['target']['decoder'],ids)==ids
print('Wire classes',m['states'],'collision',f['current'],'minimum added probes',f['repair']['minimum'])
L,R=zip(*product(range(8),repeat=2))
actual=core('applyPair','applyDecision',program=m['compose'],ids=[ids[i] for i in L],right=[ids[i] for i in R])['outputs']
assert all(v==ids[table[i][j]] for i,j,v in zip(L,R,actual))
def encode(i):
    need,d=states[i]
    return [int(not need&2),int(not need&1),d]
keys=[encode(i)+encode(j) for i,j in zip(L,R)]
mask=[encode(m['representatives'][i])[:2] for i in actual]
results=[a+[k[2]^k[5]] for a,k in zip(mask,keys)]
lines=model('E')+[f'read b{i} = {arr(col)}' for i,col in enumerate(zip(*keys))]
rec=arr('b'+str(i) for i in range(6))
lines+=['read tests = '+arr([i*8+j for i,j in zip(L,R)]),'read old = '+arr([obs[i]*2+obs[j] for i,j in zip(L,R)]),
        'read joint = '+arr(actual),'refute covers(old,joint)',f'prove perp({rec})']
for i,row in enumerate(zip(*results)):
    lines.extend([f'read z{i} = '+arr(row),f'prove covers(tests,z{i})',f'q{i} = derive({rec},z{i})',f'prove derive({rec},z{i})'])
    lines += [f'f{i}x{j} = force(tests,{j},z{i})' for j in range(64)]
obj=lang('Compose','\n'.join(lines));net=Net(6);roots=[]
for i in range(3):
    assert [int(obj[f'f{i}x{j}']['value']) for j in range(64)]==[r[i] for r in results]
    roots.append(net.add(ast.parse(obj[f'q{i}']['expr'],mode='eval').body))
def emit(rust):
    if rust:z=['// Generated from Core and native derive.','#[allow(unused_variables)]','pub fn wire(x:[u8;6])->[u8;3]{','    let [v2,v3,v4,v5,v6,v7]=x;']
    else:z=['# Generated from Core and native derive.','def wire(v2,v3,v4,v5,v6,v7):']
    def sym(i):return str(i) if i<2 else 'v'+str(i)
    for k,(op,i,j) in enumerate(net.nodes,8):
        z.append('    '+('let ' if rust else '')+f'v{k} = {sym(i)} '+('^' if op=='other' else '&')+' '+sym(j)+(';' if rust else ''))
    z.append('    '+('' if rust else 'return ')+arr(sym(i) for i in roots))
    if rust:z.append('}')
    return '\n'.join(z)
# Optimize within a shared two-channel permutation circuit. Determine its affine
# selector using the actual force-switch reduction. No SAT answer is imported.
baseline=(net.nodes,roots)
env={};exec(emit(False),env)
truth=[env['wire'](*row) for row in keys]
assert truth==results
def runmux(k,v):
    a,b,d,c,e,g=k
    s=v[0]^(d&v[1])^(g&v[2])
    t=s&(c^e)
    return [a&(c^t),b&(e^t),d^g]
clauses=[]
for v in product((0,1),repeat=3):
    if any(runmux(k,v)!=r for k,r in zip(keys,truth)):
        clauses.append([(-1 if b else 1)*(i+1) for i,b in enumerate(v)])
def modelForce(tag,clauses):
    code=core('force_compile'+tag,'force_compile',clauses=clauses)
    ans=core('force_graph'+tag,'force_graph',**code['graph'])
    assert ans['feasible']
    if ans['forced']:return None
    sol=ans['separating_witness']
    assert all(sol[a]!=sol[b] for a,b in code['graph']['edges'])
    v=[int(sol[i]==sol[code['true_port']]) for n,i in code['variable_ports']]
    assert all(any(v[abs(l)-1]==(l>0) for l in c) for c in clauses)
    return v
choice=modelForce('Select',clauses)
assert choice is not None and all(runmux(k,choice)==r for k,r in zip(keys,truth))
# Three independent basis rows imply the three coefficients, so use unit
# consequences for the converse. Blind eight-clause refutation exceeds Core budget.
def response(d,g):return truth[keys.index([1,1,d,0,1,g])][0]
s00=response(0,0)
units=[[i+1 if b else -i-1]*3 for i,b in enumerate([s00,s00^response(1,0),s00^response(0,1)])]
for i,cl in enumerate(units):
    assert modelForce("Exclude"+str(i),[cl,[(-1 if choice[i] else 1)*(i+1)]*3]) is None
net=Net(6);s=choice[0]
for flag,idx in zip(choice[1:],(4,7)):
    if flag:s=net.gate('other',s,idx)
h=net.gate('change',s,net.gate('other',5,6))
roots=[net.gate('change',i,net.gate('other',j,h)) for i,j in ((2,5),(3,6))]
roots.append(net.gate('other',4,7))
print('Core force-switch',len(clauses),'excluded assignments. Selector',choice,'unique.')

py=emit(False);fn={};exec(py,fn)
assert [fn['wire'](*k) for k in keys]==results
save('generated/wire.py',py);save('generated/wire.rs',emit(True))
# Execute the contracted law natively. Last four rows are the acquired channels of
# ABC and A.E.B.D.D.C on the four installed actors. The historical interpreter
# evaluates local composition, quota carry and the cross inversion in one panel.
g=json.loads((Path(os.getenv('GUARD',study/'guard/run'))/'export.json').read_text())
assert g['ROWS']==cfg['form'] and g['GRAM']==[[int(i!=j) for j in range(5)] for i in range(5)]
sys.path.insert(0,str(study/'compiler'))
from domain import Language
M=Language(g['P'][:4],[2]*4,[4])
a=M.scan([0,1,2]);b=M.scan([0,-1,1,3,3,2])
c=M.joined(a,b)
assert c and M.apply(c,(0,)*4,0)
raw=keys+[list(a.w[i]+b.w[i]) for i in range(4)]
dest=results+[list(r) for r in c.w]
body=model('E')+[f'read u{i} = {arr(row)}' for i,row in enumerate(zip(*raw),2)]
for i,(op,l,r) in enumerate(net.nodes,8):body.append(f'read u{i} = {op}(u{l},u{r})')
for i,j in enumerate(roots):
    body.extend([f'read d{i} = other(u{j},{arr(x[i] for x in dest)})',f'prove force(d{i},0,d{i},0)',f'prove force(d{i},1,d{i},"infeasible")'])
body+=['read all = [0,0,0,0]','read from = '+arr(g['P'][:4])]
for v,z in [('l',a),('r',b)]:
    for i in range(2):body.append(f'read {v}{i} = '+arr((x>>i)&1 for x in z.f))
body+=['read ls = '+arr([a.sign]*4),'read rs = '+arr([b.sign]*4),
       'read low = other(l0,r0)','read carry = change(l0,r0)',
       'read high = other(other(l1,r1),carry)','read clash = change(l1,r1)',
       'read order = '+arr(sum(b.f[:i])&1 for i in range(4)),
       'read inc = change(l0,order)',
       'read parity = other(ls,rs)']
# Inversion cross-term by four nested Boolean products of supplied low columns,
# with the per-channel partial products checked as well.
def const(v):return arr([v]*4)
acc='parity'
for i in range(4):
    body.append(f'read flip{i} = other({acc},change({const(a.f[i]&1)},{const(sum(b.f[:i])&1)}))')
    acc=f'flip{i}'
body+=['prove force(all,0,low,0)','prove force(all,0,high,1)','prove force(all,0,clash,0)',f'prove force(all,0,{acc},{c.sign})']
joined=lang('Join','\n'.join(body))
assert joined['inc']==[l*sum(b.f[:i])%2 for i,l in enumerate(a.f)]
print('Native Join all 64 local products and ABC + AEBDDC, total signed result',c.sign,'judgments',len(native['Join']['flips']))
save('evidence/compose.json',dict(core=corelog,prior=baseline,choice=choice,native=native,representatives=words,roots=roots,nodes=net.nodes,expressions=[obj[f'q{i}']['expr'] for i in range(3)]))
print('Core evaluated',len(keys),'pairs, native force',3*len(keys),'bits, inverted',len(native['Compose']['flips']),'judgments')
print('Shared wire gates',dict(Counter(o for o,_,_ in net.nodes)))
