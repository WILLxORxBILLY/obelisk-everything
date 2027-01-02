"""Construct a simultaneous binary basis by actual common chronological words."""
from pathlib import Path
from itertools import combinations
import json, sys, tempfile
from acquisition import rank, linear, read_rows, parity, rows
from joint import CORE, WORK, transform, require, reduce
from dialects import test

receipt=json.loads((CORE/'core29-receipt.json').read_text())
sigmas=[int(c['sigma'],16) for c in json.loads((CORE/'core30-receipt.json').read_text())['fixture']['charts']]
I=[(1<<i,0) for i in range(16)]
pairs=list(combinations(range(16),2))
panel=[3,5,9,17,33,64,128,512,1024,2048,4096,8192,16384,32768]

def pack(m):
    return [tuple(sum(((m[i*16+j]>>k)&1)<<j for j in range(16)) for k in (0,1)) for i in range(16)]

ops=[[pack(a['mat']) for a in receipt['matrices'][c]['ops']] for c in 'EU']

def mul(a,b):
    out=[]
    for lo,hi in a:
        x=y=0
        while lo:
            j=lo&-lo
            r,t=b[j.bit_length()-1]
            y^=t^(r&x)
            x^=r
            lo^=j
        while hi:
            j=hi&-hi
            y^=b[j.bit_length()-1][0]
            hi^=j
        out.append((x,y))
    return out

def run(word):
    out=[I,I]
    for i in word:
        out=[mul(table[i-1],m) for table,m in zip(ops,out)]
    return out

def extract(pair):
    value=0
    for j,(c,m) in enumerate(zip('EU',pair)):
        if [x for x,_ in m]!=[x for x,_ in I]:
            return None
        # M = F^t J ((G-I)/2) F, in the original common-input basis.
        h=[m[i^8][1] for i in range(16)]
        f=[transform(1<<i,c) for i in range(16)]
        a=[linear(f,linear(h,x)) for x in f]
        v=sum(((a[i]>>k)&1)<<n for n,(i,k) in enumerate(pairs))
        require(rows(16,v)==a and not parity(v&sigmas[j]),'residual outside allowed space')
        value|=v<<(120*j)
    return value

def first(entry):
    w=next(x for x in entry['witnesses'] if x['increase'])
    def sequence(p):
        return p[::-1]+[1]+p
    return sequence(w['pathB'])+sequence(w['pathA'])

def generate():
    require(all(mul(op,op)==I for table in ops for op in table),'inverse')
    e,u=map(first,receipt['spans'])
    a=extract(run(e))
    require(a and a>>120==0,'E witness')
    require(extract(run(u)) is None,'expected nonreturn in E')
    for axis in range(1,17):
        word=u+[axis]+u[::-1]+[axis]
        b=extract(run(word))
        if b and b>>120:
            break
    else:
        raise ValueError('no simultaneous U witness')
    print('seed lengths',len(e),len(word),'commutator axis',axis,'seed ranks',rank([a,b]))
    basis={}
    queue=[]
    def add(w,m):
        v=extract(m)
        require(v is not None,'grade failure')
        rem,_=reduce(basis,v)
        if rem:
            basis[rem.bit_length()]=(rem,0)
            queue.append((w,m,v))
    add(e,run(e))
    add(word,run(word))
    for w,m,v in queue:
        for i in range(16):
            add([i+1]+w+[i+1],[mul(g[i],mul(x,g[i])) for g,x in zip(ops,m)])
        if len(queue)==238:
            break
    require(len(queue)==238 and rank([v for _,_,v in queue])==238,'joint dimension')
    for w,m,v in queue:
        require(run(w)==m,'chronological replay')
    print('basis',len(queue),'longest word',max(len(w) for w,_,_ in queue))
    return queue

def native(queue):
    # Assemble a linear decoder from only the known response map and constraints.
    lines=['model Shared { case 239 }','read zero = '+str([0]*239)]
    outputs=[]
    for c,sigma in enumerate(sigmas):
        pivot={sigma.bit_length():(sigma,0)}
        masks=[v for x in panel for v in read_rows(x)]
        forms=[(v>>(120*c))&((1<<120)-1) for _,_,v in queue]
        for k,mask in enumerate(masks):
            rem,code=reduce(pivot,mask,1<<k)
            if rem:
                pivot[rem.bit_length()]=rem,code
            lines.append(f'read v{c}q{k} = '+str([0]+[parity(mask&v) for v in forms]))
        require(len(pivot)==120,'panel')
        for i in range(120):
            rem,code=reduce(pivot,1<<i)
            require(not rem,'decoder')
            expr='zero'
            for k in range(224):
                if code>>k&1:
                    expr=f'other({expr},v{c}q{k})'
            lines.append(f'read answer{c}q{i} = '+expr)
            outputs.append((f'{c}q{i}',[0]+[(v>>i)&1 for v in forms]))
    for suffix,v in outputs:
        lines.append(f'read want{suffix} = '+str(v))
        lines.append(f'prove force(zero,0,other(answer{suffix},want{suffix}),0)')
        lines.append(f'refute covers(zero,want{suffix})')
    return '\n'.join(lines)+'\n'

def main(folder):
    queue=generate()
    (folder/'words.json').write_text(json.dumps([w for w,_,_ in queue])+'\n')
    prog=native(queue)
    (folder/'Shared.obl').write_text(prog)
    with tempfile.TemporaryDirectory(dir=WORK) as t:
        require(test(Path(t)/'test.obl',prog)==480,'native joint decoder')
    print('480 native checks including all grade collisions and 480 joint inversions')

if __name__=='__main__':
    if len(sys.argv)>1:
        folder=Path(sys.argv[1])
        folder.mkdir(exist_ok=False)
        main(folder)
    else:
        with tempfile.TemporaryDirectory(dir=WORK) as t:
            main(Path(t))
