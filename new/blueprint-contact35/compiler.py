"""Generate the three-grade gate, interposition test and temporal decoder on Core."""
import os,sys,itertools,json,ast
from pathlib import Path
from temporal import compile_flow,report,schedules,fan
here=Path(__file__).resolve().parent
os.environ.setdefault('DEST',str(here))
sys.path.insert(0,str(here.parent/'blueprint-derive/compiler'))
import tools25 as a
arr=a.arr
def form():
    p=here.parent/'blueprint-feedback34/sources/98bd9bd46-receipt.json'
    points=json.loads(p.read_text())['case_witness']
    s=['model Foundation { case 10 }']+[f'read r{i} = '+arr(x>>i&1 for x in points) for i in range(8)]
    rows=','.join(f'r{i}' for i in range(8))
    s+=['prove cancel(['+rows+'],[0,1,2,3,4,5,6,7,8,9])']
    for i,j in itertools.combinations(range(8),2):s.append(f'read h{i}{j} = change(r{i},r{j})')
    s+=['refute cancel([h01],[0,1,2,3,4,5,6,7,8,9])','prove force(r0,1,r1,"free")']
    val=a.lang('Foundation','\n'.join(s))
    B=[sum((sum(val['h%d%d'%tuple(sorted([i,j]))])%2)<<j for j in range(8) if j!=i) for i in range(8)]
    assert B==a.cfg['form']
    words=[a.X(sum(t<<j for j,t in enumerate(val['r%d'%i])) for i in range(8) if x>>i&1) for x in range(256)]
    assert all(not x.bit_count()%2 for x in words)
    assert all((words[i]&words[j]).bit_count()%2==a.B(i,j) for i in range(256) for j in range(256))
    hot=[i for i,x in enumerate(words) if x.bit_count()%4==2]
    assert len(hot)==120
    print('witness form',B,'charged',len(hot),'ordered positive pairs',sum(a.B(x,y) for x in hot for y in hot))
class Word:
    def __init__(self,tag):
        self.s=a.model(tag)+['pivot = produce(p0,p1)']
        self.memo={}
    def put(self,term):
        if term not in self.memo:
            t='v'+str(len(self.s));self.s.append(t+' = '+term);self.memo[term]=t
        return self.memo[term]
    def turn(self,u,v):return self.put(f'turn({u},{v})')
    def read(self,name,xs,p='pivot'):
        self.s+=['case col'+name+' = '+arr(xs),f'read {name} = compare({p},col{name})']
    def run(self,name):return a.lang(name,'\n'.join(self.s))
def primitive(tag):
    p=Word(tag);letters=['p0','p1','pivot']
    words=[p.turn(i,j) for i in letters for j in letters]
    for i,w in enumerate(letters):p.read('r'+str(i),letters+words,w)
    p.s+=['prove covers([r0,r1],r2)','refute covers(r0,r2)']
    val=p.run('Alphabet'+tag)
    cols=list(zip(val['r0'],val['r1'],val['r2']))
    assert len(set(cols[:3]))==3
    table=[[cols[:3].index(cols[3+3*i+j]) for j in range(3)] for i in range(3)]
    assert all(table[i][table[i][j]]==j for i,j in itertools.product(range(3),repeat=2))
    return table,val['r2'][:3]
def compile_gate(T,reading):
    pulse=a.core('tail',records=reading,targets=reading,actions=[T[2]])['memory']
    full=a.core('all',records=reading,targets=[0,1,2],actions=T,table=T)['memory']
    assert [pulse['states'],full['states']]==[2,3]
    assert a.core("table","applyDecision",program=full["compose"],ids=[i//3 for i in range(9)],right=[i%3 for i in range(9)])["outputs"]==sum(T,[])
    shared=a.core('mirror',records=[0,1,0,1],targets=[0,0,1,1],actions=[
         [2*h+T[2][b] for h in range(2) for b in range(2)],list(range(4))])
    assert shared['memory']['states']==2 and 'collision' in shared['memory']['target']
    rows=list(itertools.product(range(2),repeat=3))
    demand=[i^j for i,j,_ in rows]
    options=['idle','left','right','pivot']
    def score(i,j,b,op):
        z=j if not op else T[[None,i,j,2][op]][j]
        return reading[T[2][z] if b else z]
    probes=[[score(i,j,b,h) for i,j,b in rows] for h in range(4)]
    R=a.core('write',records=[0]*len(rows),targets=demand,probes=probes)['repair']
    assert R['minimum']==1 and R['optimal_count']==1
    assert a.runprog('write-decode',R['decoder'],R['record_ids'])==demand
    op=options[R['probes'][0]];assert op=='left'
    for d in range(4):
        def seq(i,j,word):
            state=2
            for u in word:state=T[(i,j,2)[u]][state]
            return state
        found=[w for w in itertools.product(range(3),repeat=d) if all(reading[seq(i,j,w)]==i^j for i,j in itertools.product(range(2),repeat=2))]
        if found:break
    assert d==2 and set(found)=={(0,1),(1,0)}
    print('native table',T,'pulse / full classes',pulse['states'],full['states'],'mirror collision',shared['memory']['target'])
    print('sole one-turn right write',op,'minimal collector orders',found)
    return found[0]
def elementary(tag,echo):
    p=Word(tag);rows=[]
    for i,j,b in itertools.product(range(2),repeat=3):
        u,v='p%d'%i,'p%d'%j
        z=p.turn(u,v)
        y=p.turn('pivot',z) if b else z
        restored=p.turn(u,p.turn('pivot',y) if b else y)
        witness='pivot'
        for k in echo:witness=p.turn((u,v)[k],witness)
        undone=witness
        for k in reversed(echo):undone=p.turn((u,v)[k],undone)
        rows.append([v,z,y,restored,witness,undone,p.turn(u,z)])
    for k,name in enumerate(['initial','written','tail','restored','echo','clean','twice']):
        p.read(name,[r[k] for r in rows])
    p.read('before',[r[0] for r in rows],'p0');p.read('end',[r[3] for r in rows],'p0')
    p.s+=['read wanted = [0,0,1,1,1,1,0,0]',
          'refute covers(initial,wanted)','prove covers(tail,wanted)','prove force(tail,0,wanted,1)',
          'prove force(tail,1,wanted,0)','prove force(echo,1,wanted,1)','prove force(echo,0,wanted,0)',
          'refute covers(twice,wanted)','refute covers(clean,wanted)','prove covers(end,before)',
          'latch = derive([tail],wanted)','prove derive([tail],wanted)']
    r=p.run('Latch'+tag)
    assert r['echo']==r['wanted']==[1-b for b in r['tail']]
    assert r['end']==r['before'] and r['clean']==[0]*8 and r['twice']==[1]*8
    print(tag,'derived terminal test',r['latch']['expr'])
def trials():
    b,E=fan();cases=sorted({tuple(report(s,E)) for s in schedules(b)})
    assert len(cases)==27
    cases=[(0,)*6]+cases
    T=[int(i>0) for i in range(len(cases))]
    def repair(name,rows,target):
        ans=a.core(name,records=[0]*len(rows),targets=target,probes=list(map(list,zip(*rows))))['repair']
        if ans['sufficient']:assert a.runprog(name+'-eval',ans['decoder'],ans['record_ids'])==target
        return ans
    best=repair('time',cases,T)
    noisy=[tuple(v^(e==k) for k,v in enumerate(row)) for row in cases for e in range(-1,6)]
    goal=[t for t in T for _ in range(7)]
    secure=repair('noisy',noisy,goal)
    exact=compile_flow(b,E,1);triple=compile_flow(b,E,3)
    assert [best['minimum'],best['optimal_count'],secure['minimum']]==[2,3,6]
    assert sorted(best['probes']) in [[p[0][0],p[1][0]] for p in triple['paths']]
    assert secure['probes']==triple['chosen']
    backward=compile_flow(*fan(3,True),1)
    assert backward['value']==0
    bad=[tuple(report(backward['cut'],fan(3,True)[1])),(0,)*6]
    assert not repair('late',bad,[0,1])['sufficient']
    p=Word('E');p.s+=['read b%d = '%i+arr(col) for i,col in enumerate(zip(*noisy))]
    names=','.join('b%d'%i for i in range(6))
    p.s+=['read verdict = '+arr(goal),'read unseen = [0,0]','read source = [0,1]',
          'prove force(unseen,0,source,"free")','refute covers(unseen,source)',
          'prove covers(['+names+'],verdict)',
          'refute covers([b0,b1,b2,b3,b4],verdict)','solve = derive(['+names+'],verdict)',
          'prove derive(['+names+'],verdict)']
    r=p.run('Repair')
    expr=r['solve']['expr']
    print('time min',best['minimum'],'ways',best['optimal_count'],'one bad report min',secure['minimum'],'backward evasion',backward['cut'])
    print('derived products',expr.count('change('),'XOR',expr.count('other('),'noisy rows',len(noisy))
    a.save('generated/plan.json',dict(bounds=b,edges=E,exact=exact,triple=triple,backward=backward,expression=expr))
    return expr,triple['paths']
def expr_native(f):
    def emit(n):
        assert isinstance(n,ast.Call)
        if n.func.id=='bit':return 'c'+str(n.args[0].value)
        if n.func.id=='read':return 'r'+str(n.args[0].value)
        assert n.func.id in ('other','change')
        return n.func.id+'('+','.join(map(emit,n.args))+')'
    return emit(ast.parse(f,mode='eval').body)

def relay(tag,f,paths):
    # Actual five role traces. Drives of a given middle have three placements
    # before both local probes, between them, or after both.
    p=Word(tag)
    b,E=fan(); fresh=[]
    for t in range(len(E)):
        p.s.append('fresh%d = produce(p0,p1)'%t)
        fresh.append('fresh%d'%t)
    records=[];labels=[];returned=[];restored=[];codewords=[]
    for shared,s in [(True,(0,)*5)]+[(False,(0,*[0 if d==0 else i+1 if d==1 else 6 for i,d in enumerate(ds)],6)) for ds in itertools.product(range(3),repeat=3)]:
        # Shared branch has a single changed expression referenced by both operands.
        regs=['p0']*(1 if shared else 5)+fresh;log=[]
        def call(u,t):
            actor='pivot' if u<0 else regs[u]
            regs[t]=p.turn(actor,regs[t]);log.append((u,t))
        for t in range(7):
            if shared:
                if t==0:call(-1,0)
            else:
                for j,r in enumerate(s):
                    if r==t:call(-1,j)
            if t<6:
                for j in E[t]:
                    call(0 if shared else j,t+(1 if shared else 5))
        records.append(regs[-6:].copy())
        labels.append(int(not shared))
        returned.extend(regs[:-6])
        for u,t in reversed(log):
            actor='pivot' if u<0 else regs[u]
            regs[t]=p.turn(actor,regs[t])
        restored.extend(regs[:-6]);codewords.extend(regs[-6:])
    p.read('exit',returned,'p0');p.read('start',restored,'p0');p.read('freshBack',codewords)
    flat=[(v,t,e) for v,t in zip(records,labels) for e in range(-1,6)]
    p.s+=['read c%d = '%j+arr([j]*len(flat)) for j in range(2)]
    for i in range(6):
        p.read('w'+str(i),[v[i] for v,t,e in flat])
        p.s+=['read e%d = '%i+arr(int(e==i) for v,t,e in flat),
              f'read r{i} = other(w{i},e{i})']
    p.s+=['read bulk = '+expr_native(f)]
    # Lower the optimum path certificate to OR per chain and three-way majority.
    for j,path in enumerate(paths):
        u,v=[h[0] for h in path]
        p.s+=[f'read pth{j} = other(other(r{u},r{v}),change(r{u},r{v}))']
    p.s+=['read out = other(pth0,change(other(pth0,pth1),other(pth0,pth2)))',
          'read source = '+arr(t for v,t,e in flat),'read old = '+arr([0]*len(flat)),
          'prove covers(out,source)','prove force(out,1,source,1)','prove force(out,0,source,0)',
          'refute covers(old,source)','prove covers(bulk,out)','refute covers([r0,r1,r2,r3,r4],source)']
    val=p.run('Relay'+tag)
    assert val['out']==val['bulk']==val['source']
    assert set(val['exit'])=={1} and set(val['start'])=={0} and set(val['freshBack'])=={0}
    print('Relay',tag,'cases',len(flat),'grade traces',len(records),'SSA turns',sum(' = turn(' in x for x in p.s))
    return val
def minimal(val):
    answer={}
    for j,y in enumerate(val['source']):
        x=sum(val['r%d'%i][j]<<i for i in range(6))
        assert answer.setdefault(x,y)==y
    missing=sorted(set(range(64))-set(answer))
    assert missing==[9,18,36]
    def degree(w,d):
        v=w[:]
        for i in range(d):
            for z in range(1<<d):
                if z>>i&1:v[z]^=v[z^(1<<i)]
        return max([x.bit_count() for x,b in enumerate(v) if b]+[0])
    all_deg=[]
    for c in range(8):
        q=answer|{m:c>>j&1 for j,m in enumerate(missing)}
        v=[q[i] for i in range(64)];d=degree(v,6);all_deg.append(d)
        if d>4:continue
        # Natural order on points of a hyperplane is affine in its free coordinates.
        for h in range(1,64):
            for t in range(2):
                assert degree([v[i] for i in range(64) if (h&i).bit_count()%2==t],5)==4
    assert all_deg==[4,6,6,5,6,5,5,6]
    print('attained reports',len(answer),'missing',missing,'degrees',all_deg,'all 126 affine slices degree 4')
def active(tag):
    # First pulse through rank path 0--1--2. On shared, use only slot zero.
    p=Word(tag);rows=[]
    for shared in [True,False]:
        for rev in [False,True]:
            for r in range(3):
                V=['p0']*(1 if shared else 3);log=[]
                def call(i,j):
                    actor='pivot' if i<0 else V[i]
                    V[j]=p.turn(actor,V[j]);log.append((i,j))
                for t in range(3):
                    for j,q in enumerate([0] if shared else [0,r,2]):
                        if q==t:call(-1,j)
                    if t<2:
                        u,v=[(0,1),(1,2)][1-t if rev else t]
                        call(0 if shared else u,0 if shared else v)
                end=V.copy()
                for i,j in reversed(log):V[j]=p.turn('pivot' if i<0 else V[i],V[j])
                rows.append((int(not shared),int(rev),r,(end*3)[1],(end*3)[2],(V*3)[1],(V*3)[2]))
    for i,col in enumerate(zip(*rows)):
        if i<3:p.s+=['read d%d = '%i+arr(col)]
        else:p.read('s%d'%i,col,'pivot' if i<5 else 'p0')
    p.s+=['read caught = other('+arr([1]*12)+',change(s3,s4))',
          'refute covers([d1,caught],d0)','prove force(caught,1,d0,1)','prove force(caught,0,d0,"free")']
    val=p.run('Active'+tag)
    assert not any(val['s5']+val['s6'])
    assert val['caught']==[int(i and (not rev or r!=1)) for i,rev,r,*_ in rows]
    print('in-place',tag,'forward and reversed opportunities',val['caught'])
def main():
    form();T,s=primitive('E');assert primitive('U')==(T,s)
    echo=compile_gate(T,s)
    for tag in 'EU':elementary(tag,echo)
    expr,paths=trials()
    for tag in 'EU':
        active(tag)
        v=relay(tag,expr,paths)
    minimal(v)
    a.save('evidence/core.json',a.corelog);a.save('evidence/native.json',a.native)
    print(len(a.corelog),'Core invocations,',len(a.native),'native programs,',sum(len(k['flips']) for k in a.native.values()),'mutants')
if __name__=='__main__':main()
