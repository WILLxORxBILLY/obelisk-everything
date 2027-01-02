"""Fixed signed transfer in E and U. Output is a chronological signed slot circuit."""
from functools import lru_cache
from itertools import product
import json, shutil, subprocess as sp, sys, tempfile
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from slots import A, B, R, CORE, WORK, native, matrix, require, emit, points, joint_word
T=(48,49)

# Bits 8 and 9 are the constant and symbolic parts of the sign exponent.
def act(table,x,y):
    a,b=x&255,y&255
    hit=sum(table[i][j] for i in range(8) for j in range(8) if a>>i&1 and b>>j&1)%2
    eta=sum((i==j or i>j and table[i][j]) for i in range(8) for j in range(8)
            if a>>i&1 and b>>j&1)%2
    return y^(x^(eta<<8)) if hit else y

def solve(table,s,t):
    @lru_cache(None)
    def maps(x):
        base=[act(table,x,j) for j in range(256)]
        return [v^z for z in range(0,1024,256) for v in base]
    ops=[(1<<i,)*4 for i in range(8)]+[(s[0]^512,)*2+(s[1]^512,)*2]
    steps=[[maps(v^sign) for v in op] for sign in (0,256) for op in ops]
    front,back=[t+t],[t+t[::-1]]
    a,b={front[0]:[]},{back[0]:[]}
    for k in range(12):
        f=[]
        for u,v,w,z in front:
            for i,(l,m,n,o) in enumerate(steps):
                q=(l[u],m[v],n[w],o[z])
                if q in a:
                    continue
                a[q]=a[u,v,w,z]+[i]
                if q in b:
                    ax,bx=(a,b) if k%2==0 else (b,a)
                    return ax[q]+[(j+9)%18 for j in bx[q][::-1]]
                f.append(q)
        front,back=back,f
        a,b=b,a
    raise ValueError('no signed transfer within search cap')

def reverse(ops):
    return [(a,b,1-inv) for a,b,inv in reversed(ops)]

def schedule(w,dec,words,trit):
    turns=[]
    def add(word,src,dst):
        for op in word:
            i=op%9
            turns.append((src if i==8 else 115+i,dst,op//9))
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
        turns.extend(product_ops(trit))
        undo=reverse(turns[start:])
        for j,mask in enumerate(dec):
            if mask>>(48+k)&1:
                add(words[2],114,48+j)
        turns.extend(undo)
    return turns

def product_ops(trit):
    return ([(112,113,0),(113,114,0)]+
            ([(115,113,0),(113,114,1),(115,113,1)] if trit else [])+[(112,113,1)])

def check_cells(table,words,trit):
    for word,(s,t) in zip(words,[(A,A),(A,B),(T if trit else R,A)]):
        for p,q,alpha,beta in product(range(2),repeat=4):
            y=t[q]+256*beta
            for op in word:
                i=op%9
                x=s[p]+256*alpha if i==8 else 1<<i
                y=act(table,x^(256*(op//9)),y)
            require(y==t[p^q]+256*beta,'transfer')
    for p,q,alpha,beta,gamma in product(range(2),repeat=5):
        state={112:A[p]+256*alpha,113:B[q]+256*beta,114:48+256*gamma,115:1}
        old=state.copy()
        ops=product_ops(trit)
        for program in (ops,reverse(ops)):
            for a,b,i in program:
                state[b]=act(table,state[a]^(i<<8),state[b])
            if program is ops:
                target=old.copy()
                target[114]=((T if trit else R)[p&q]+256*(gamma^(0 if trit else p&q&(alpha^beta))))
                require(state==target,'product')
        require(old==state,'inverse')

def simulate(table,turns,outputs):
    # Signed bit planes, independently arranged target bits and sign bits.
    full=(1<<len(points))-1
    def plane(inputs,j):
        return sum(((x>>j)&1)<<k for k,x in enumerate(inputs))
    def fixed(x):
        return tuple(full*((x>>i)&1) for i in range(8))
    def encode(x,i):
        return (full^x,x,0,0,0,0,0,0,plane(points,(i+3)%48))
    taps=[(i,j) for i,row in enumerate(table) for j,b in enumerate(row) if b]
    cross=[(i,j) for i,j in taps if i>j]+[(i,i) for i in range(8)]
    state=[encode(plane(points,i),i) for i in range(48)]
    seeds=[plane(points,j%48)^(full*(j%2)) for j in range(64)]
    state+=[encode(x,j) for j,x in enumerate(seeds)]
    state+=[fixed(x)+(0,) for x in [1,192,48]+[1<<i for i in range(8)]]
    before=state.copy()
    def run(ops):
        for actor,resident,inv in ops:
            a,b=state[actor],state[resident]
            hit=0
            for i,j in taps:
                hit^=a[i]&b[j]
            sign=a[8]^(full*inv)
            for i,j in cross:
                sign^=a[i]&b[j]
            state[resident]=tuple(b[i]^(hit&a[i]) for i in range(8))+(b[8]^(sign&hit),)
    run(turns)
    wanted=[encode(plane(outputs,j)^x,j) for j,x in enumerate(seeds)]
    require(state==before[:48]+wanted+before[112:],'signed outputs or cleanup')
    run(reverse(turns))
    require(state==before,'signed inverse')

def main(folder):
    script=CORE/'core37-signed-trit.py'
    shutil.copy(script,folder)
    log=sp.check_output([sys.executable,'-I',folder/script.name],cwd=folder)
    require(log and (CORE/'core37-signed-trit.log').read_bytes().startswith(log),'trit report')
    original=json.loads((CORE/'core29-receipt.json').read_text())['matrices']
    witnesses=json.loads((CORE/'core35-joint-receipt.json').read_text())
    for chart in 'EU':
        require((folder/'fixtures'/f'{chart}.obl').read_bytes()==(CORE/f'core37-{chart}.obl').read_bytes(),'trit bytes')
        table=matrix(chart)
        left,right=solve(table,A,A),solve(table,A,B)
        for trit in [False,True]:
            tag=chart+('trit' if trit else 'pair')
            words=[left,right,solve(table,T if trit else R,A)]
            check_cells(table,words,trit)
            native(chart,[[x%9 for x in word] for word in words],folder/f'{tag}.obl',trit)
            costs=[]
            for i,record in enumerate(witnesses):
                axis=[original[c]['ops'][i]['mat'] for c in 'EU']
                decoder=[]
                emit(axis,record,decoder)
                ops=schedule(record['witness'],decoder,words,trit)
                simulate(table,ops,joint_word(axis,points))
                costs.append(len(ops))
                (folder/f'{tag}{i+1}.json').write_text(json.dumps(ops,separators=(',',':'))+'\n')
            print(tag,words,'costs',costs,'total',sum(costs),flush=True)

if __name__=='__main__':
    if len(sys.argv)==2:
        folder=Path(sys.argv[1]).resolve()
        folder.mkdir(parents=True,exist_ok=False)
        main(folder)
    else:
        with tempfile.TemporaryDirectory(dir=WORK) as tmp:
            main(Path(tmp))
