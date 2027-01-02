"""Compile a clean XOR oracle on encoded grade slots. No signed gate is assumed."""
import json, sys, tempfile
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from joint import CORE, WORK, emit, points, joint_word
from replay import result, invert, require

A=(1,2)
B=(192,8)
R=(48,58)
def header(chart):
    return (CORE/f'core36-{chart}.obl').read_text().splitlines()[0]

def matrix(chart):
    return json.loads(header(chart).split(' = ')[1].split(' }')[0])

def solve(table,src,target):
    # Simultaneous shortest path on four targets for fixed control values.
    ops=[(1<<i,)*4 for i in range(8)]+[(src[0],src[0],src[1],src[1])]
    rows=[sum(v<<j for j,v in enumerate(row)) for row in table]
    def turn(x,y):
        hit=sum((r&y).bit_count() for i,r in enumerate(rows) if x>>i&1)%2
        return y^x*hit
    maps={x:[turn(x,y) for y in range(256)] for op in ops for x in op}
    steps=[[maps[v] for v in op] for op in ops]
    front=[target+target]
    back=[target+target[::-1]]
    a,b={front[0]:[]},{back[0]:[]}
    while front and back:
        f=[]
        for el in front:
            for i,(l,m,n,o) in enumerate(steps):
                w=(l[el[0]],m[el[1]],n[el[2]],o[el[3]])
                if w in a:
                    continue
                a[w]=a[el]+[i]
                if w in b:
                    path=a[w]+b[w][::-1]
                    return path if target+target in a and not a[target+target] else path[::-1]
                f.append(w)
        front,back=back,f
        a,b=b,a
    raise ValueError('No slot translation')

def native(chart,words,path,trit=False):
    lines=[header(chart),'bzero = produce(p6,p7)','rzero = produce(p4,p5)',
           'vhit = turn(p1,p3)','rone = turn(vhit,rzero)','read blank = [0,0,0,0]']
    if trit:
        lines[-2]='rone = turn(p0,rzero)'
    for j,(src,dst) in enumerate([(('p0','p1'),('p0','p1')),(('p0','p1'),('bzero','p3')),
                                  (('rzero','rone'),('p0','p1'))]):
        got=[]
        for h in range(4):
            x=dst[h%2]
            for k,i in enumerate(words[j]):
                name=f'g{j}r{h}s{k}'
                actor=src[h//2] if i==8 else f'p{i}'
                lines.append(f'{name} = turn({actor},{x})')
                x=name
            got.append(x)
        lines.append(f'case got{j} = ['+','.join(got)+']')
        lines.append(f'case want{j} = ['+','.join(dst+dst[::-1])+']')
        for i in range(8):
            lines.append(f'prove force(blank,0,other(compare(p{i},got{j}),compare(p{i},want{j})),0)')
    path.write_text('\n'.join(lines)+'\n')
    require(invert(path,result(path))==24,'macro controls')

def schedule(w,dec,words):
    # 0..47 inputs, 48..111 answers, 112..114 temporary A,B,R, 115..122 fixed actors.
    turns=[]
    def add(word,src,dst):
        turns.extend((src if i==8 else 115+i,dst) for i in word)
    for j,mask in enumerate(dec):
        for i in range(48):
            if mask>>i&1:
                add(words[0],i,48+j)
    for k,(a,b) in enumerate(w):
        start=len(turns)
        for i in range(16):
            if a>>i&1:
                add(words[0],i,112)
            if b>>i&1:
                add(words[1],i,113)
        turns.extend([(112,113),(113,114),(112,113)])
        undo=turns[start:][::-1]
        for j,mask in enumerate(dec):
            if mask>>(48+k)&1:
                add(words[2],114,48+j)
        turns.extend(undo)
    return turns

def simulate(table,turns,outputs):
    # All eight coordinates in parallel across the separating set and two answer seeds.
    allbits=(1<<len(points))-1
    def encode(plane):
        return (allbits^plane,plane,0,0,0,0,0,0)
    def fixed(x):
        return tuple(allbits*((x>>i)&1) for i in range(8))
    def column(inputs,j):
        return sum(((x>>j)&1)<<k for k,x in enumerate(inputs))
    taps=[(i,j) for i,row in enumerate(table) for j,b in enumerate(row) if b]
    def run(ops):
        for actor,resident in ops:
            a,b=state[actor],state[resident]
            hit=0
            for i,j in taps:
                hit^=a[i]&b[j]
            state[resident]=tuple(y^(hit&x) for x,y in zip(a,b))
    for seed in (0,allbits):
        state=[encode(column(points,i)) for i in range(48)]+[encode(seed)]*64
        state+=[fixed(x) for x in (1,192,48)]+[fixed(1<<i) for i in range(8)]
        before=state.copy()
        run(turns)
        wanted=[encode(column(outputs,i)^seed) for i in range(64)]
        require(state==before[:48]+wanted+before[112:],'unclean or wrong output')
        run(reversed(turns))
        require(state==before,'failed inverse')

def main(folder):
    original=json.loads((CORE/'core29-receipt.json').read_text())['matrices']
    witnesses=json.loads((CORE/'core35-joint-receipt.json').read_text())
    for chart in 'EU':
        table=matrix(chart)
        words=[solve(table,a,b) for a,b in [(A,A),(A,B),(R,A)]]
        native(chart,words,folder/f'Slots{chart}.obl')
        costs=[]
        for i,record in enumerate(witnesses):
            axis=[original[c]['ops'][i]['mat'] for c in 'EU']
            decoder=[]
            emit(axis,record,decoder)
            ops=schedule(record['witness'],decoder,words)
            simulate(table,ops,joint_word(axis,points))
            costs.append(len(ops))
            (folder/f'{chart}{i+1}.json').write_text(json.dumps(ops,separators=(',',':'))+'\n')
        print(chart,words,'costs',costs,'total',sum(costs),flush=True)

if __name__=='__main__':
    if len(sys.argv)==2:
        folder=Path(sys.argv[1])
        folder.mkdir(parents=True,exist_ok=False)
        main(folder)
    else:
        with tempfile.TemporaryDirectory(dir=WORK) as tmp:
            main(Path(tmp))
