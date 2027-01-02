"""Invoke the pinned interpreter and Core before building the physical and code layers."""
from bridge import *
os.environ['DEST']=str(out)
sys.path.insert(0,str(last/'compiler'))
import kit as k
from sign import signed_gate,step
from execute import gate,runnet,reverse
a=k.a
def charge():
    S=json.loads((here/'sources/98bd9bd46-receipt.json').read_text())['case_witness']
    lines=['model Ten { case 10 }']+[f'read e{i} = '+a.arr(x>>i&1 for x in S) for i in range(8)]
    lines+=['prove cancel([e0,e1,e2,e3,e4,e5,e6,e7],[0,1,2,3,4,5,6,7,8,9])']
    for i,j in itertools.combinations(range(8),2):lines.append(f'read p{i}_{j} = change(e{i},e{j})')
    lines+=['refute cancel([p0_1],[0,1,2,3,4,5,6,7,8,9])','prove force(e0,1,e1,"free")']
    r=a.lang('Ten', '\n'.join(lines))
    B=[pack(sum(r[f'p{min(i,j)}_{max(i,j)}'])%2 if j!=i else 0 for j in range(8)) for i in range(8)]
    def ev(x):return a.X(pack(r['e'+str(i)]) for i in indices(x))
    def q(x):return ev(x).bit_count()//2%2
    assert all(q(x)==k.q(x) and ev(x).bit_count()%2==0 for x in range(256))
    assert all(parity(ev(x)&ev(y))==k.pair(x,y) for x in range(256) for y in range(256))
    assert B==a.cfg['form']
    print('Derived rows',B,'charged',sum(map(q,range(256))))
    return B
def contact(tag):
    # 3 live logical coordinates at A and an arbitrary initial private copy at B.
    roots=k.live.chart_roots(tag)
    lines=a.model(tag)+['pivot = produce(p0,p1)',
                        'prove covers([0,0,0],[1,compare([pivot],[p0]),compare([pivot],[p1])])']
    # Scalar profile terms. Each direction has the same fixed schedule on shared and split.
    def declare(expr):
        n='g'+str(len(lines));lines.append(n+' = '+expr);return n
    def word(v):
        j,*tail=indices(v)
        path=[op for t in tail for op in gate(tag,'CNOT',j,None,t)]
        return path+[(-9,j,False)]+reverse(path)
    def issue(names,ops):
        ns=list(names)
        for u,t,b in ops:
            src='pivot' if u==-9 else 'p'+str(-u-1) if u<0 else ns[u]
            ns[t]=declare(f'turn({src},{ns[t]})')
        return ns
    rows=[];plans=[]
    for v in range(1,8):
        ops=word(v);plans.append(ops)
        for x in range(8):
            ns=['p'+str(x>>i&1) for i in range(3)]
            # Evaluate across each truth-table point. Inverse receives no old values.
            post=issue(ns,ops);end=issue(post,reverse(ops))
            rows.append((x,v,ns,post,end))
    for j,name in enumerate(['before','after','end'],2):
        for i in range(3):
            lines+=[f'case b{name}{i} = '+a.arr(t[j][i] for t in rows),f'read {name}{i} = compare(p0,b{name}{i})']
    lines.extend(['prove covers([before0,before1,before2],end0)',
                  'refute covers([after0,after1,after2],before0)'])
    r=a.lang('Turns'+tag,'\n'.join(lines))
    def values(s):return [pack(w) for w in zip(*(r[s+str(i)] for i in range(3)))]
    assert values('before')==values('end')==[t[0] for t in rows]
    active=[(x,z) for x,z in zip(values('before'),values('after'))]
    assert active==[(x,x^v) for x,v,*_ in rows]
    cases=active+[(x,x) for x in range(8)]
    assert len(set(cases))==64
    print(tag,'issued turns by local direction',list(map(len,plans)),'ordered read pairs',len(cases))
    save('generated/turns'+tag+'.json',plans)
    return cases
def force(cases):
    x,z=map(list,zip(*cases));y=[int(u!=v) for u,v in cases]
    lines=a.model('E')+['read same = '+a.arr(y),'read stay = '+a.arr([0]*64),'read old = '+a.arr(x),'read new = '+a.arr(z)]
    for i in range(3):lines.append('read d'+str(i)+' = '+a.arr((u^v)>>i&1 for u,v in cases))
    lines+=['read blind = [0,0,1,1]','read claimed = [0,1,0,1]',
            'refute covers(old,same)','refute covers(new,same)','prove covers([old,new],same)',
            'refute covers(blind,claimed)','prove force(blind,0,claimed,"free")','prove force(blind,1,claimed,"free")',
            'prove force(stay,0,same,"free")','f = derive([d0,d1,d2],same)','prove derive([d0,d1,d2],same)']
    # Lower the actual formula returned for the change flag.
    r=a.lang('Fibre','\n'.join(lines))
    import ast
    net=k.Net(3);bit=net.add(ast.parse(r['f']['expr'],mode='eval').body)
    assert k.evalnet(3,net,range(8),[bit])==[254]
    print('derived change flag',r['f']['expr'])
    save('generated/flag.json',dict(nodes=net.nodes,output=bit))
    # Compute the coarsest reusable columns for the second view z. Each permitted
    # baseline in a retained fibre can be requested, modelled as an absolute setting.
    result={}
    for g in range(1,9):
        S=list(itertools.product(range(g),range(8)))
        seed=[int(x!=z) for x,z in S];I={p:i for i,p in enumerate(S)}
        acts=[[I[w,z] for x,z in S] for w in range(g)]
        m=a.core('views'+str(g),records=seed,targets=seed,actions=acts)['memory']
        ids=m['ids'];view=[ids[I[0,z]] for z in range(8)]
        assert a.classes(view)==a.classes([min(i,g) for i in range(8)])
        result[g]=view
    repair=a.core('detect',records=x,targets=y,probes=[[t>>i&1 for t in z] for i in range(3)])['repair']
    assert repair['minimum']==3 and repair['optimal_count']==1
    assert a.runprog('check',repair['decoder'],repair['record_ids'])==a.classes(y)
    print('Core derived local quotients',list(map(lambda v:len(set(v)),result.values())),'repair',repair['probes'])
    save('generated/views.json',result)
    save('generated/core.json',a.corelog)
if __name__=='__main__':
    charge()
    E=contact('E');assert contact('U')==E
    force(E)
    save('generated/native-input.json',a.native)
