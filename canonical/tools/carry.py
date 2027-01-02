"""Emit native low/high circuits from the published XXXIV receipts and check them twice."""
import json, subprocess as sp, sys, tempfile
from pathlib import Path
from itertools import combinations
sys.path.insert(0,str(Path(__file__).resolve().parent))
from replay import CORE, WORK, require
from banks import BIN

# Evaluation points for 1, x_i, x_i*x_j and z_i.
basis=[1<<i for i in range(16)]
cases=[0]+basis+[a|b for a,b in combinations(basis,2)]+[v<<16 for v in basis]

def reference(matrix,c):
    digits=[((c>>i)&1)+2*((c>>(16+i))&1) for i in range(16)]
    y=[sum(matrix[i*16+j]*digits[j] for j in range(16))%4 for i in range(16)]
    return sum((v&1)<<i | (v>>1)<<(16+i) for i,v in enumerate(y))

def emit(chart,op,item):
    name=chart+str(item['axis'])
    lines=[f'model Carry{name} {{ case {len(cases)} }}']
    def read(key,expr):
        lines.append(f'read {key} = {expr}')
        return key
    def table(key,values,i):
        return read(key,[(x>>i)&1 for x in values])
    def xor(key,terms):
        a=terms[0] if terms else 'blank'
        for b in terms[1:]:
            a=f'other({a},{b})'
        return read(key,a)
    def select(columns,mask):
        require(0<=mask<(1<<len(columns)),'unknown wire')
        return [col for i,col in enumerate(columns) if (mask>>i)&1]
    require(op['s']==item['s'] and len(item['gates'])==item['cost'],name)
    src=[table(f'v{i}',cases,i) for i in range(32)]
    read('blank','other(v0,v0)')
    current=src
    stages=[]
    for tag in ('first','second'):
        low,high=current[:16],current[16:]
        dx=xor(tag+'dx',select(low,item['L']))
        dz=xor(tag+'dz',select(high,item['L']))
        gates=[]
        for j,(a,b) in enumerate(item['gates']):
            left=xor(tag+'a'+str(j),select(low,a))
            right=xor(tag+'b'+str(j),select(low,b))
            gates.append(read(tag+'g'+str(j),f'change({left},{right})'))
        out=[]
        for i in range(16):
            out.append(xor(tag+'x'+str(i),[low[i]]+([dx] if item['s']>>i&1 else [])))
        for i in range(16):
            terms=[high[i]]+([dz] if item['s']>>i&1 else [])
            terms+=select(low,item['lift_linear_correction'][i]^item['linear_diagonal'][i])
            terms+=select(gates,item['output_masks'][i])
            out.append(xor(tag+'z'+str(i),terms))
        stages.append(out)
        current=out
    # No expected answer is available to any gate above.
    truth=[reference(op['mat'],c) for c in cases]
    require(all(reference(op['mat'],y)==c for c,y in zip(cases,truth)),'not involutive')
    expected=[table(f'expected{i}',truth,i) for i in range(32)]
    for k,outputs in enumerate(stages):
        for i,wire in enumerate(outputs):
            target=(expected if k==0 else src)[i]
            d=read(f'error{k}bit{i}',f'other({wire},{target})')
            lines.append(f'prove force(blank,0,{d},0)')
    return '\n'.join(lines)+'\n'

def execute(path,text,flip=False):
    path.write_text(text.replace('prove force','refute force') if flip else text)
    r=sp.run([BIN,'run',path],capture_output=True,timeout=60)
    require(r.returncode==(2 if flip else 0),r.stderr[:200])
    rows=json.loads(r.stdout)['payload']['result']['judgments']
    require(len(rows)==64 and all(j['satisfied'] != flip and j['verdict']=='proved'
            for j in rows),'incorrect polarity')
    return [j['evidence'] for j in rows]

def main():
    f=CORE/'core29-receipt.json'
    data=json.loads(f.read_text())['matrices']
    compiled=json.loads(sp.check_output([sys.executable,'-I',CORE/'core34-carry.py',f]))
    require(compiled==json.loads((CORE/'core34-carry-receipt.json').read_text()),'receipt')
    with tempfile.TemporaryDirectory(dir=WORK) as tmp:
        folder=Path(tmp)
        if len(sys.argv)==2:
            folder=Path(sys.argv[1])
            folder.mkdir(parents=True,exist_ok=False)
        for chart,d in compiled.items():
            require(len(d['axes'])==len(data[chart]['ops'])==16 and d['cost_sum']==142,chart)
            for op,item in zip(data[chart]['ops'],d['axes']):
                text=emit(chart,op,item)
                path=folder/f"{chart}{item['axis']}.obl"
                require(execute(Path(tmp)/'reverse.obl',text,True)==execute(path,text),'changed evidence')
            print(chart,'16 circuits on 153 rows, 1024 judgments and 1024 reversed requests')
if __name__=='__main__':
    main()
