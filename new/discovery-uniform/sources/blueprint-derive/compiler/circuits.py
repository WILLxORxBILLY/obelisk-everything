"""Synthesize from the native derive outputs, then hash-cons XOR/AND gates."""
from tools25 import *
import ast
class Net:
    def __init__(self,k):
        self.k=k
        self.nodes=[]
        self.memo={}
    def gate(self,op,a,b):
        if a>b:a,b=b,a
        if not a:return b if op=='other' else 0
        if a==b:return 0 if op=='other' else b
        if a==1 and op=='change':return b
        key=(op,a,b)
        if key not in self.memo:
            self.memo[key]=len(self.nodes)+self.k+2
            self.nodes.append(key)
        return self.memo[key]
    def add(self,n):
        assert isinstance(n,ast.Call)
        op=n.func.id
        if op in ['read','bit']:
            idx=n.args[0].value
            assert 0<=idx<(2 if op=='bit' else self.k)
            return idx+(2 if op=='read' else 0)
        assert op in ['other','change'] and len(n.args)==2
        return self.gate(op,*[self.add(i) for i in n.args])

def columns(tag,keys,targets):
    args=list(zip(*keys))
    k=len(args)
    header=model('E')+[f'read r{i} = {arr(row)}' for i,row in enumerate(args)]
    record=arr(f'r{i}' for i in range(k))
    goals=[f'read a{i} = {arr(z)}\nf{i} = derive({record},a{i})' for i,z in enumerate(zip(*targets))]
    result=lang('Derive'+tag,'\n'.join(header+goals+[f'prove perp({record})']))
    net=Net(k)
    trees=[result['f'+str(i)] for i in range(len(goals))]
    roots=[net.add(ast.parse(o['expr'],mode='eval').body) for o in trees]
    wires=['zero','one']+[f'r{i}' for i in range(k)]
    # The Boolean one comes from an actual original positive pair.
    lines=header+['read zero = other(r0,r0)','read one = read([zero,'+arr([1]*len(keys))+'],compare([p0],[p1]))']
    for i,(op,a,b) in enumerate(net.nodes):
        lines.append(f'read n{i} = {op}({wires[a]},{wires[b]})');wires.append(f'n{i}')
    flat=arr(wires[i] for i in roots)
    # Pointwise agreement on the complete attained joint panel, including rejected offers.
    errors=[]
    for i,col in enumerate(zip(*targets)):
        errors.append(f'other({wires[roots[i]]},{arr(col)})')
    lines.append('answer = '+flat)
    lines.append('read err0 = '+errors[0])
    for i,e in enumerate(errors[1:],1):
        # Boolean OR
        lines.append(f'read err{i} = other(err{i-1},change(other(one,err{i-1}),{e}))')
    lines.append(f'prove force(zero,0,err{len(errors)-1},0)')
    r=lang('Apply'+tag,'\n'.join(lines))
    assert [list(row) for row in zip(*r['answer'])]==targets and not any(r[f'err{len(errors)-1}'])
    ands=sum(op=='change' for op,a,b in net.nodes)
    tree=sum(t['tree_change_cost'] for t in trees)
    print(tag,'native derive',len(roots),'outputs',k,'inputs',tree,'tree change',ands,'shared change',len(net.nodes)-ands,'other')
    return dict(k=k,nodes=net.nodes,roots=roots,tree=tree,ands=ands)
def circuits(data,graph,permits):
    H,plans,v,rows,ph,hit=data
    # Choose a minimum grade projection from the available actor comparisons.
    gs=sorted({z['g'] for z in graph})
    r=core('gradeProbe',records=[0]*len(gs),targets=gs,probes=[[B(g,a) for g in gs] for a in H])['repair']
    probes=r['probes'];print('Grade key minimum',probes,'ties',r['optimal_count'])
    w=(max(z['base']+z['n'] for z in graph)-1).bit_length()
    keys=[];targets=[]
    for q,z in enumerate(graph):
        for j in range(z['n']):
            old=z['base']+j
            keys.append([B(z['g'],H[i]) for i in probes]+bits(old,w))
            dest=[int(z['sign']>=0),int(z['sign']==1)]
            for a,t in enumerate(z['delta']):
                c=old
                enabled=permits['q'+str(5*q+a)]
                assert enabled==(t>=0)
                if enabled:
                    low,=[lo for lo,hi,b,p in graph[t]['intervals'] if b==a]
                    c=graph[t]['base']+low+j
                dest.extend([int(enabled)]+bits(c,w))
            if z['intervals']:
                (lo,hi,a,p),=[it for it in z['intervals'] if it[0]<=j<it[1]]
                dest.extend([1]+bits(a,3)+bits(graph[p]['base']+j-lo,w))
            else:dest.extend([0]+[0]*(3+w))
            targets.append(dest)
    net=columns('Control',keys,targets)
    net.update(probes=probes,w=w)
    save('generated/circuit.json',net)
    return net

