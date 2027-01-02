"""Generate a monitor and a wire inspection circuit from native observations."""
from pathlib import Path
from collections import deque,Counter
from itertools import product,combinations
import sys,os,json
here=Path(__file__).resolve().parent
os.environ.setdefault('DEST',str(here))
sys.path.insert(0,str(here.parent/'blueprint-derive/compiler'))
import tools25 as a
arr=a.arr
C='AL LA AR RA LR RL'.split()
import runpy
sys.path.append(str(here.parent/"blueprint-contact35"))
previous=runpy.run_path(str(here.parent/'blueprint-contact35/compiler.py'))
def launch(bank):
    t,_=previous['primitive'](bank)
    h=[2,0,1]
    return [[h.index(t[i][j]) for j in h] for i in h]
def eta(i,j):
    return sum(((1<<k|r&((1<<k)-1))&j).bit_count() for k,r in enumerate(a.cfg['form']) if i>>k&1)%2
def monitor(bank,T,signed):
    roots=a.cfg['roots'][bank]
    grade=[roots[0]^roots[1],*roots[:2]]
    def step(q,c):
        i,j=[0 if x=='A' else 1 if len(q)==2 or x=='L' else 2 for x in c]
        (u,s),(x,t)=q[i],q[j]
        y=T[u][x]
        out=(y,t^(signed*(x!=y)*(s^eta(grade[u],grade[x]))))
        return tuple(out if h==j else v for h,v in enumerate(q)),(q[i],q[j],int(x!=y),out)
    init=((0,0),(1,0))
    Z=[(init,init+init[1:])]
    rows=[]
    for z in Z:
        row=[]
        for c in C:
            p,o=step(z[0],c);q,w=step(z[1],c)
            if o!=w:row.append(-1);continue
            if (p,q) not in Z:Z.append((p,q))
            row.append(Z.index((p,q)))
        rows.append(row)
    e=len(Z)
    rows=[[e if j==-1 else j for j in row] for row in rows]+[[e]*6]
    records=[int(i==e) for i in range(e+1)]
    tag=bank+('signed' if signed else 'grade')
    ctx=a.core(tag,records=records,targets=records,actions=list(map(list,zip(*rows))))['memory']
    ids=ctx['ids'];f=ctx['actions'];R=ctx['representatives'];sink=ids[e]
    G=[[a.evalprog(p,i) for p in f] for i in range(len(R))]
    for i,row in enumerate(rows):assert G[ids[i]]==[ids[k] for k in row]
    print(tag,'joint safe states',e,'edges',sum(j!=e for row in rows for j in row),'minimum complete monitor',len(R))
    return Z,rows,G,ids,sink
def shortest(raw,ids,sink):
    todo=deque([(0,0,-1,-1,())])
    seen=set();layers=Counter()
    while todo:
        v,m,first,last,path=todo.popleft()
        if m==63 and not v and first!=last:return path,dict(layers)
        key=v,m,first,last
        if key in seen:continue
        seen.add(key);layers[len(path)]+=1
        for j,w in enumerate(raw[v]):
            if j==last or ids[w]==sink:continue
            todo.append((w,m|1<<j,j if first<0 else first,j,path+(C[j],)))
    raise ValueError('no tour')
def play(w,raw,G,ids,sink):
    i=j=0;trace=[0]
    for k,c in enumerate(w):
        i=raw[i][C.index(c)]
        j=G[j][C.index(c)]
        assert j==ids[i]
        if j==sink:return k+1,trace
        trace.append(i)
    return 0,trace
def compile_cases(bank,cycles):
    src=a.model(bank)+['ax = produce(p0,p1)']
    memo={}
    def call(i,j):
        if (i,j) not in memo:
            key='u'+str(len(memo))
            src.append(f'{key} = turn({i},{j})');memo[i,j]=key
        return memo[i,j]
    def trace(w,alias):
        q=['ax','p0']+([] if alias else ['p0'])
        seen=[];log=[]
        for c in w:
            u,v=[0 if x=='A' else 1 if alias or x=='L' else 2 for x in c]
            y=call(q[u],q[v])
            seen.append([q[u],q[v],y])
            q[v]=y;log.append((u,v))
        end=[q[0],q[1],q[-1]]
        for u,v in reversed(log):q[v]=call(q[u],q[v])
        return seen,end,[q[0],q[1],q[-1]]
    left=[];right=[];restored=[];ends=[];hit=[]
    for w in cycles:
        p=trace(w,True);q=trace(w,False)
        left+=p[0];right+=q[0];restored+=p[2]+q[2];ends+=p[1]+q[1]
        hit+=[f'compare({i},{j})' for i,j,k in q[0]]
    def col(name,xs):
        src.append(f'case col{name} = '+arr(xs))
        for j,p in enumerate(['p0','p1']):src.append(f'read {name}{j} = compare({p},col{name})')
    col('back',restored);col('end',ends)
    src.append('read actual = '+arr(hit))
    pairs=[]
    for j in range(3):
        for k,v in enumerate([left,right]):col(f't{j}w{k}',[u[j] for u in v])
        for b in range(2):pairs.append(f'other(t{j}w0{b},t{j}w1{b})')
    src+=['read d0 = '+pairs[0]]
    for j,p in enumerate(pairs[1:],1):
        src += [f'read d{j} = other(other(d{j-1},{p}),change(d{j-1},{p}))']
    lens=list(map(len,cycles))
    req=[int(k>=2 and j==n-1) for k,n in enumerate(lens) for j in range(n)]
    assert req.count(1)==len(cycles)-2
    src+=['read differs = '+arr(req),'prove covers(d5,differs)','prove force(d5,1,differs,1)',
          'prove force(d5,0,differs,0)','refute covers(actual,differs)',
          'prove derive([d5],differs)']
    val=a.lang('Delivery'+bank,'\n'.join(src))
    assert val['back0']==[1,0,0]*len(cycles)*2 and val['back1']==[1,1,1]*len(cycles)*2
    assert val['end0'][:12]==[1,0,0]*4 and val['end1'][:12]==[1,1,1]*4
    assert val['d5']==req and sum(val['actual'][:14])==12
    return len(memo)
def main():
    tt=launch('E');assert tt==launch('U')
    ctx=a.core('contact',records=[0,1,2],targets=[0,1,2],actions=tt,table=tt)['memory']
    dec=ctx['compose']
    tab=a.core('actual','applyDecision',program=dec,ids=[i//3 for i in range(9)],right=[i%3 for i in range(9)])['outputs']
    T=[tab[i:i+3] for i in range(0,9,3)]
    assert T==tt
    def sw(i,j,w):
        for b in w:
            if b:i=T[j][i]
            else:j=T[i][j]
        return i,j
    swaps=[]
    for n in range(5):
        swaps=[w for w in product(range(2),repeat=n) if all(sw(i,j,w)==(j,i) for i,j in product(range(3),repeat=2))]
        if swaps:break
    assert n==3
    print('derived contact table',T,'shortest swap words',swaps)
    w='AL LA AL LA AL LA AR RA AR RA AR RA LR RL'.split()
    efficient='AL LA AL LA AL RA LR AR RA AR RA AR LA RL'.split()
    faults=[['AL','LR'],['AR','RL'],['AL','RA'],['AR','LA']]
    doc=dict(cycle=w,tight=efficient,faults=faults,swap=swaps[0],table=T)
    for bank in 'EU':
        for flag in [False,True]:
            Z,D,G,ids,sink=monitor(bank,T,flag)
            for target in [w,efficient]:
                bad,trace=play(target,D,G,ids,sink);assert not bad and trace[-1]==0
            for f in faults:assert play(f,D,G,ids,sink)[0]==2
            tour,layers=shortest(D,ids,sink)
            print(bank,flag,'shortest tour',len(tour),'strictly shorter BFS nodes',sum(v for k,v in layers.items() if k<len(tour)))
            assert len(tour)==(14 if flag else 12)
            if flag:doc[bank]=dict(example=tour,layers=layers,states=Z,transitions=D,monitor=G,ids=ids,sink=sink)
        print(bank,'delivery panel turns',compile_cases(bank,[w,efficient]+faults))
    a.save('generated/lasso.json',doc)
    return swaps[0]
if __name__=='__main__':
    main()
    a.save('evidence/monitor-core.json',a.corelog);a.save('evidence/monitor-native.json',a.native)
    print('Core',len(a.corelog),'native',len(a.native),'reversals',sum(len(x['flips']) for x in a.native.values()))
