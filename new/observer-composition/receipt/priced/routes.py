"""Explicit external policy tables. These are priced controller resources."""
from prices import *
def compile_tree(rows,adaptive,n=4):
    slots=len(rows[0]['samples'])
    assert all(len(r['samples'])==slots for r in rows) and len(rows)==1<<slots
    nodes=[];leaves={};decode={}
    def build(group):
        here=len(nodes)
        nodes.append(None)
        actions={actions[0] for _,actions in group}
        assert len(actions)==1
        action=actions.pop()
        name,dest=action
        rest=[(r,k[1:]) for r,k in group]
        if name=='halt':
            for r,_ in group:
                key=''.join(str(r['readings'][j]) for j in r['samples'])
                assert key not in leaves
                leaves[key]=here
                decode[key]=r['x']
            pair=[0,0] # unused fields
        elif name=='read' and adaptive:
            pair=[build([(r,k) for r,k in rest if r['readings'][r['samples'][dest]]==b]) for b in (0,1)]
        else:pair=[build(rest)]*2
        nodes[here]=[name,dest,*pair]
        return here
    def actions(r):
        d=0
        for i in range(len(r['word'])+1):
            if i in r['samples']:
                yield ('read',d);d+=1
            yield (r['word'][i] if i<len(r['word']) else 'halt',0)
    assert build([(r,list(actions(r))) for r in rows])==0
    assert len(leaves)==1<<slots
    # Execute the actual table. Controller sees only selected bits and its program counter.
    for r in rows:
        pc=0;key='';issued=''
        while True:
            name,dest,lo,hi=nodes[pc]
            if name=='halt':break
            if name=='read':
                assert len(key)==dest
                bit=r['readings'][len(issued)]
                key+=str(bit)
                pc=hi if bit else lo
            else:
                issued+=name;pc=lo
        assert (pc^leaves[key])==0 and decode[key]==r['x'] and issued==r['word']
    p=(len(nodes)-1).bit_length()
    width=3+(slots-1).bit_length()+2*p
    return dict(nodes=nodes,inputs=len(rows),addressBits=p,recordBits=slots,operationBits=width,
        programBits=len(nodes)*width,clearBits=p*len(rows),decoderBits=n*len(rows),
        clear=leaves,decode=decode,peakTurns=max(len(r['word']) for r in rows),
        peakSilent=max(r['misses'] for r in rows))
if __name__=='__main__':
    d=json.loads(Path('results.json').read_text())
    tables={}
    for fixture,kind,adaptive in product(('path','sparse'),('open','return'),(False,True)):
        case=d[fixture] if kind=='return' else d[fixture]['open']
        rows=case['rows' if adaptive else 'fixedRows']
        if not adaptive and fixture=='sparse':
            t=Trial((0,1,5,13),[2,6,10],[1,1,1])
            w='baccab' if kind=='return' else 'bac'
            rows=t.traces([(w,[1,3])]*4,kind=='return')
        z=compile_tree(rows,adaptive and not (fixture=='path' and kind=='open'))
        name=fixture+'-'+kind+('-adaptive' if adaptive else '-fixed')
        tables[name]=z
        print(name, 'nodes',len(z['nodes']),'bits',*(z[k] for k in ('addressBits','recordBits','programBits','clearBits','decoderBits')))
    for trial in json.loads(Path('six.json').read_text())[1:]:
        rows=trial['rows']
        for row in rows:
            row['readings']=dict(zip(row['samples'],map(int,row['receipt'])))
            row['misses']=row['silent']
        z=compile_tree(rows,True,6)
        name='six-'+str(trial['prices'][0])
        tables[name]=z
        print(name,'nodes',len(z['nodes']),'bits',*(z[k] for k in ('addressBits','recordBits','programBits','clearBits','decoderBits')))
    write('controllers.json',json.dumps(tables,indent=2)+'\n')
