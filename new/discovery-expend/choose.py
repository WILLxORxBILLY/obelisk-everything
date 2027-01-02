"""All ties retained. Inputs are nonnegative incremental turn prices in common units."""
from itertools import combinations,product
from discover import Core,native,Net,dump
from pathlib import Path
import os,ast,json
D=Path(os.environ['OUT'])
rows=[list(map(int,l.split())) for l in Path('evidence/tails.log').read_text().splitlines()]
k=max(r[0] for r in rows)
tails=[r[1:] for r in rows if r[0]==k]
assert len(tails)==4
pairs=list(combinations(range(4),2))
def scored(w):
    assert len(w)==4 and min(w)>=0
    return [sum(q*t for q,t in zip(w,row[4:8])) for row in tails]
def tournament(v):
    mask=1;win=0;total=0
    for j in range(1,4):
        total+=1
        if v[j]<v[win]:mask=1<<j;win=j
        elif v[j]==v[win]:mask|=1<<j
    return mask,total
def witness(r):
    a,b,c,d=[80+8*i for i in r]
    return (a//2,b//2,(c-b//2)//4,d-b//2-2*((c-b//2)//4))
def synthesize():
    R=[]
    for r in product(range(4),repeat=4):
        if set(r)!=set(range(1+max(r))):continue
        w=witness(r)
        v=scored(w)
        assert min(w)>0 and [z-min(v) for z in v]==[256*a for a in r]
        m=sum(1<<j for j,a in enumerate(r) if a==0)
        assert tournament(v)==(m,3)
        R.append([r,w,[(v[i]>v[j])-(v[i]<v[j])+1 for i,j in pairs],m])
    assert len(R)==75
    goal=[x[-1] for x in R]
    probes=list(map(list,zip(*(x[-2] for x in R))))
    c=Core()
    z=c('prices',records=[0]*len(R),targets=goal,probes=probes)
    c.close()
    assert z['repair']['minimum']==6 and z['repair']['optimal_count']==1
    txt=f'model Prices {{ case {len(R)} }}\nread goal = {goal}\n'
    bits=[];names=[]
    for j,p in enumerate(probes):
        txt+=f'read cmp{j} = {p}\n'
        for b in [0,2]:
            u=[int(x==b) for x in p];name=f'q{len(names)}'
            names.append(name);bits.append(u);txt+=f'read {name} = {u}\n'
    for j in range(-1,len(pairs)):
        rec=','.join(f'cmp{i}' for i in range(6) if i!=j)
        txt+=('prove' if j<0 else 'refute')+f' covers([{rec}],goal)\n'
    for j in range(4):
        txt+=f'read m{j} = {[a>>j&1 for a in goal]}\nprove derive([{",".join(names)}],m{j})\n'
    txt+='read tie = '+str([int(len(set(r))==1) for r,_,_,_ in R])+'\n'
    txt+='prove force(tie,1,m0,1)\nprove force(tie,0,m0,"free")\n'
    ans=native('Prices',txt);net=Net(len(names))
    for j in ans['judgments'][7:11]:
        net.roots.append(net.formula(ast.parse(j['evidence']['formula'],mode='eval').body))
    for v,m in zip(zip(*bits),goal):
        w=[0,1]+list(v)
        for op,i,j in net.nodes:w.append(w[i]^w[j] if op=='other' else w[i]&w[j])
        assert sum(w[r]<<b for b,r in enumerate(net.roots))==m
    dump('selector.json',net.result());dump('orders.json',R)
    print('orders',len(R),'minimizer sets',len(set(goal)),'fixed',z['repair']['minimum'],'adaptive',3)
    print('native',len(ans['judgments']),'nodes',len(net.nodes),'changes',net.cost())
if __name__=='__main__':synthesize()
