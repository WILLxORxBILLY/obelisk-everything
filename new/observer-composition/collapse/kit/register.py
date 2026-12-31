"""Native program generator. From this directory use
python3 -B register.py advance 164 > trial.obl and $B run trial.obl.
"""
from pathlib import Path
import os,subprocess,tempfile,json,sys
from pulse import turn,actor,chart,pins,hit
prog=json.loads(Path('program.json').read_text())
names=prog['names']
words=prog['words']
head="""model Ports {
 port [p1,p2,p4,p8]
 compare = [[0,1,0,0],[1,0,0,0],[0,0,0,1],[0,0,1,0]]
}
p3 = other(p1,p2)
p5 = other(p1,p4)"""
def emit(op,n):
    if not 0<=n<512 or op not in ('advance','reverse','pulse'):raise ValueError('bad command')
    lines=[head]
    state=[f'p{1+(n>>i&1)}' for i in range(9)]
    commands=prog['circuit']
    if op=='pulse':commands=[[0,[]]]
    if op=='reverse':commands=commands[::-1]
    k=0
    for t,c in commands:
        w=words[str(len(c))]
        if op=='reverse':w=w[::-1]
        for s in w:
            a=('p'+s) if s in names else state[c[pins.index(s)]]
            k+=1
            lines.append(f'r{k} = turn({a},{state[t]})')
            state[t]=f'r{k}'
    lines.append('case terminal = ['+','.join(state)+']')
    lines.append('read code = compare(p1,terminal)')
    return '\n'.join(lines)+'\n'
def run(path):
    return json.loads(subprocess.check_output([os.environ['B'],'run',str(path)]))['payload']['result']['values']
def cases(name,values):
    return 'case '+name+' = ['+','.join(values)+']'
def load_primitive():
    allnames=['p'+str(i) for i in range(16)]
    lines=[head,'p0 = other(p1,p1)']
    for i in range(6,16):
        if i==8:continue
        j=i&-i
        lines.append(f'p{i} = other(p{j},p{i-j})')
    out=[f'turn({x},{y})' for x in allnames for y in allnames]
    lines.extend([cases('trial',out),cases('undo',[f'turn({allnames[i//16]},{y})' for i,y in enumerate(out)]),
                  cases('original',allnames*16),'read nil = other(compare(p1,trial),compare(p1,trial))'])
    for i in [1,2,4,8]:
        lines.append(f'read b{i} = compare(p{i},trial)')
        lines.append(f'prove force(nil,0,other(compare(p{i},undo),compare(p{i},original)),0)')
    lines.append('refute force(nil,0,other(b1,compare(p1,original)),0)')
    f=Path('Step.obl')
    f.write_text('\n'.join(lines)+'\n')
    V=run(f)
    b=[sum((a*2 if a&5 else a//2)*V['b'+str(a)][i] for a in [1,2,4,8]) for i in range(256)]
    assert b==[turn(i//16,i%16) for i in range(256)]
    return b
def controls(w=None,nameout='Gate.obl'):
    if w is None:w=words['2']
    lines=[head]
    def gate(n,t,w):
        y=f'p{t}'
        for k in w:y=f'turn(p{actor(k,n)},{y})'
        return y
    for name,z in [('actual',w),('truncated',w[:-1]),('back',w+w[::-1])]:
        lines.append(cases(name,[gate(n,t,z) for n in range(4) for t in (1,2)]))
    lines.append(cases('expected',['p1','p2']*3+['p2','p1']))
    lines.append(cases('inputs',['p1','p2']*4))
    lines.append('read nil = [0,0,0,0,0,0,0,0]')
    for a in [1,2,4,8]:
        for u,v in [('actual','expected'),('back','inputs')]:
            lines.append(f'prove force(nil,0,other(compare(p{a},{u}),compare(p{a},{v})),0)')
    lines.append('refute force(nil,0,other(compare(p1,truncated),compare(p1,expected)),0)')
    Path(nameout).write_text('\n'.join(lines)+'\n')
def check():
    table=load_primitive()
    controls()
    N=0
    for k,w in words.items():
        for i in range(1<<int(k)):
            for y in [1,2]:
                t=y
                for s in w:t=table[16*actor(s,i)+t]
                assert t==(3-y if i+1==1<<int(k) else y)
                N+=1
    print('Native turn table, 256 entries.',N,'template cases matched.',flush=True)
    Q=chart()
    with tempfile.TemporaryDirectory(dir='.') as d:
        path=Path(d)/'Run.obl'
        for op,n,t in [('advance',Q[0],Q[1]),('reverse',Q[1],Q[0]),('pulse',Q[0],Q[0]^1)]:
            path.write_text(emit(op,n))
            V=run(path)
            result=sum(v<<i for i,v in enumerate(V['code']))
            print('Native',op,n,'->',result,flush=True)
            assert result==t
if __name__=='__main__':
    if sys.argv[1:]:print(emit(sys.argv[1],int(sys.argv[2])),end='')
    else:check()
