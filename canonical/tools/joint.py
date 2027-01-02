"""Derive linear decoders on the joint XXXV product bank, then run native code."""
from itertools import combinations
from pathlib import Path
import json, sys, subprocess as sp, tempfile
sys.path.insert(0,str(Path(__file__).resolve().parent))
from carry import CORE, WORK, reference, execute, require
from replay import result, invert

forms={'E':[22,41,73,134,97,146,148,104],'U':[230,217,185,118,110,157,155,103]}
unit=[1<<i for i in range(48)]
pairs=list(combinations(range(16),2))
points=[0]+unit+[unit[i]|unit[j] for i,j in pairs]

def wedge(a,b):
    return sum(((((a>>i)&(b>>j))^((a>>j)&(b>>i)))&1)<<k for k,(i,j) in enumerate(pairs))

def transform(x,chart):
    c=x&0xff00
    for i,row in enumerate(forms[chart]):
        if x>>i&1:
            c^=row
    return c|(((x>>(16 if chart=='E' else 32))&65535)<<16)

def joint_word(axis,inputs):
    return [reference(axis[0],transform(x,'E'))|(reference(axis[1],transform(x,'U'))<<32) for x in inputs]

def reduce(piv,x,code=0):
    while x and x.bit_length() in piv:
        v,mask=piv[x.bit_length()]
        x^=v
        code^=mask
    return x,code

def emit(axis,record,decoder=None):
    outputs=joint_word(axis,points)
    require(outputs[0]==0,'constant term')
    lines=[f"model Joint{record['axis']} {{ case {len(points)} }}"]
    def read(name,value):
        lines.append(f'read {name} = {value}')
        return name
    def xor(name,columns,mask):
        terms=[col for j,col in enumerate(columns) if mask>>j&1]
        t=terms[0] if terms else 'zero'
        for col in terms[1:]:
            t=f'other({t},{col})'
        return read(name,t)
    data=[read('v'+str(i),[(x>>i)&1 for x in points]) for i in range(48)]
    read('zero','other(v0,v0)')
    piv={}
    gates=[]
    for k,(a,b) in enumerate(record['witness']):
        require(0<a<65536 and 0<b<65536,'out of range')
        v,mask=reduce(piv,wedge(a,b),1<<k)
        require(v,'redundant wedge')
        piv[v.bit_length()]=v,mask
        u=xor('l'+str(k),data,a)
        w=xor('r'+str(k),data,b)
        gates.append(read('gate'+str(k),f'change({u},{w})'))
    used=0
    for j in range(64):
        singleton=[(x>>j)&1 for x in outputs[1:49]]
        linear=sum(b<<i for i,b in enumerate(singleton))
        quad=sum((singleton[i]^singleton[h]^((out>>j)&1))<<k
                 for k,((i,h),out) in enumerate(zip(pairs,outputs[49:])))
        rem,code=reduce(piv,quad)
        require(not rem,'joint bank fails to span output')
        used|=code
        for k,(a,b) in enumerate(record['witness']):
            if code>>k&1:
                linear^=a&b
        if decoder is not None:
            decoder.append(linear|(code<<48))
        xor('answer'+str(j),data+gates,linear|(code<<48))
    require(used==(1<<len(gates))-1,'unused product')
    # Testing tables only appear after every circuit output has been defined.
    for j in range(64):
        read('truth'+str(j),[(v>>j)&1 for v in outputs])
        lines.append(f'prove force(zero,0,other(answer{j},truth{j}),0)')
    return '\n'.join(lines)+'\n'

def main():
    original=json.loads((CORE/'core29-receipt.json').read_text())['matrices']
    bounds=json.loads(sp.check_output([sys.executable,'-I',CORE/'core35-joint.py']))
    require(bounds==json.loads((CORE/'core35-joint-base.json').read_text()),'projection bound')
    witnesses=json.loads((CORE/'core35-joint-receipt.json').read_text())
    require(len(bounds)==len(witnesses)==16,'axes')
    with tempfile.TemporaryDirectory(dir=WORK) as tmp:
        folder=Path(tmp)
        if len(sys.argv)==2:
            folder=Path(sys.argv[1])
            folder.mkdir(parents=True,exist_ok=False)
        for i,(b,w) in enumerate(zip(bounds,witnesses)):
            require(all(w[k]==v for k,v in b.items()) and b['axis']==i+1,'base mismatch')
            require(b['lower']<=len(w['witness'])==w['optimized_upper'],'cost')
            prog=emit([original[c]['ops'][i]['mat'] for c in ('E','U')],w)
            require(execute(Path(tmp)/'reverse.obl',prog,True)==
                    execute(folder/f'Joint{i+1}.obl',prog),'flipped output')
    print('Joint product bounds',sum(b['lower'] for b in bounds),
          sum(len(w['witness']) for w in witnesses),'on',len(points),'inputs per axis')
    print('1024 outputs checked and 1024 reversed requests rejected')
    for chart in forms:
        path=CORE/f'core36-{chart}.obl'
        d=result(path)
        require(d['values']['product']==[0,0,0,1] and invert(path,d)==13,chart)
        print(chart,'original three-turn product: 13 judgments and 13 individual controls')

if __name__=='__main__':
    main()
