"""Measure unresolved identities and dispatch decisions after five moves."""
from check import *
from discover import Core,native,Net
import ast
from fractions import Fraction as Q
data,trees,labels=parse('plan6')
pi=json.loads((D/'study.json').read_text())['pi']
trans={f:Q(pi[str(f)])/270 for f in trees if f}
d=D/'native'
import discover
discover.OUT=d;d.mkdir(exist_ok=True)
charts=[start];seen={start}
for f in charts:
    for g in moves(f):
        if g not in seen:seen.add(g);charts.append(g)
possible={charts[i] for i in map(int,(D/"possible.ids").read_text().splitlines())}
assert len(possible)==4104
counts=Counter();mass=Counter();nodes=[];twins=[]
def walk(tree,s,frame,w,reads,basis,entry):
    if len(w)==5:
        # Grant even unasked observations in the fifth chart.
        rows=[];actions=[]
        for i in items(s):
            g=L[i];p=tree;b=reads
            while p and p[0]>0:
                b+=1;p=p[1+(p[0] in g)]
            rows.append([int(x in g) for x in frame])
            actions.append(-p[0] if p else 0)
            if not p:continue
            assert b<=18
            available=sorted(set(basis)|set(frame)&g)
            members=G[g];u=members[0]
            v=next((j for j in members[1:] if all(A[x][j]==A[x][u] for x in available)),None)
            if v is not None:
                typ='sign'
                x=min(x for x in g if A[x][u]!=A[x][v])
                twins.append((u,v,x,available))
            else:
                assert len(span(available))==16
                typ='parking' if frame not in possible else 'chosen family'
            counts[typ]+=1;mass[typ]+=trans[entry]
        nodes.append((entry,w,frame,rows,actions))
        return
    if tree is None:return
    a=tree[0]
    if a<0:
        j=-1-a
        walk(tree[1],s,tuple(sorted(T(E[j],x) for x in frame)),w+[j],reads,basis,entry)
    else:
        yes=s&hits[a]
        if yes!=s:walk(tree[1],s^yes,frame,w,reads+1,basis,entry)
        walk(tree[2],yes,frame,w,reads+1,basis+[a],entry)
for f,p in trees.items():
    if f:walk(p,allS,data[f][2],[],0,[],f)
print('fifth nodes',len(nodes),'nonconstant',sum(len(set(z[-1]))>1 for z in nodes),'states',sum(len(z[-1]) for z in nodes))
print(counts,{k:float(v) for k,v in mass.items()})
from controller import dispatch
assert len(twins)==251
txt='model Twins { case '+str(len(twins))+' }\nread zero = '+str([0]*len(twins))+'\n'
for j in range(2):
    for k in range(5):
        vals=[]
        for u,v,x,seen in twins:
            assert len(seen)<=4
            a=x if k==4 else (seen+[0]*4)[k]
            vals.append(0 if a==0 else A[a][(u,v)[j]]//2)
        txt+=f'read a{k}b{j} = {vals}\n'
for k in range(5):txt+=f'prove force(zero,0,other(a{k}b0,a{k}b1),{int(k==4)})\n'
print('twin checks',len(native('Twins',txt)['judgments']))
discover.dump('twins.json',twins)
core=Core();programs=[];repairs=Counter()
for i,(entry,w,frame,rows,targets) in enumerate(nodes):
    if len(set(targets))==1:continue
    probes=[list(col) for col in zip(*rows)]
    result=core(str(i),records=[0]*len(rows),targets=targets,probes=probes)['repair']
    assert result['sufficient']
    bits=result['probes'];repairs[len(bits)]+=1
    tag='Gate'+str(i)
    txt=f'model {tag} {{ case {len(rows)} }}\nread goal = {targets}\nread zero = {[0]*len(rows)}\n'
    for b in bits:txt+=f'read x{b} = {probes[b]}\n'
    def record(I):return '['+(','.join('x'+str(b) for b in I) or 'zero')+']'
    txt+=f'prove covers({record(bits)},goal)\n'
    for b in bits:txt+=f'refute covers({record([j for j in bits if b!=j])},goal)\n'
    for k in range(4):
        txt+=f'read goal{k} = {[a>>k&1 for a in targets]}\nprove derive({record(bits)},goal{k})\n'
    r=native(tag,txt)
    net=Net(len(bits))
    for h in r['judgments'][-4:]:
        net.roots.append(net.formula(ast.parse(h['evidence']['formula'],mode='eval').body))
    table=dict(bits=bits,**net.result())
    assert [dispatch(table,sum(b<<j for j,b in enumerate(row))) for row in rows]==targets
    programs.append(dict(node=i,entry=entry,actors=w,grades=frame,dispatch=table))
core.close()
discover.dump('gates.json',programs)
print('minimum repairs',sorted(repairs.items()),'changes',sum(p['dispatch']['ands'] for p in programs))
