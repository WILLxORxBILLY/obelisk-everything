"""Run expanded grade paths for selected inputs with the actual Fundamental interpreter."""
from pathlib import Path
import json, os, sys, subprocess as sp, tempfile
sys.path.insert(0,str(Path(__file__).resolve().parent))
from slots import CORE, WORK, header, require, joint_word
from banks import BIN
from signed import reverse

def path(chart,ops,axis,x,y):
    lines=[header(chart),'bz = produce(p6,p7)','rz = produce(p4,p5)']
    def words(x,n):
        return [f'p{(x>>j)&1}' for j in range(n)]
    before=words(x,48)+words(y,64)+['p0','bz','rz']
    state=before+[f'p{i}' for i in range(8)]
    target=joint_word(axis,[x])[0]^y
    for k,direction in enumerate([ops,reverse(ops)]):
        for j,(a,b,inv) in enumerate(direction):
            name=f'm{k}q{j}'
            lines.append(f'{name} = turn({state[a]},{state[b]})')
            state[b]=name
        expected=before if k else before[:48]+words(target,64)+before[112:]
        for i,w in enumerate(expected):
            lines.append(f'read diff{k}v{i} = other({state[i]},{w})')
    lines.append('read zero = [0,0,0,0,0,0,0,0]')
    for k in range(2):
        for i in range(len(before)):
            lines.append(f'prove force(zero,0,diff{k}v{i},0)')
    return '\n'.join(lines)+'\n'

def run(folder):
    original=json.loads((CORE/'core29-receipt.json').read_text())['matrices']
    files=sorted(folder.glob('*.json'))
    expected={f'{c}{t}{i}' for c in 'EU' for t in ['trit','pair'] for i in range(1,17)}
    require({p.stem for p in files}==expected,'missing or unexpected schedules')
    for spec in files:
        name=spec.stem
        i=int(name[5:])-1
        axis=[original[c]['ops'][i]['mat'] for c in 'EU']
        x=(0xe4d5912ac763^(1<<i))
        y=0x2d5f74b3917cae36
        text=path(name[0],json.loads(spec.read_text()),axis,x,y)
        with tempfile.TemporaryDirectory(dir=WORK) as tmp:
            src=Path(tmp)/'path.obl'
            for flip in (False,True):
                src.write_text(text.replace('prove force','refute force') if flip else text)
                r=sp.run(['prlimit','--as=2147483648','--cpu=60','--core=0','--',BIN,'run',src],
                         capture_output=True,timeout=150)
                require(r.returncode==(2 if flip else 0),r.stderr[:200])
                rows=json.loads(r.stdout)['payload']['result']['judgments']
                require(len(rows)==230 and all(j['satisfied']!=flip and j['verdict']=='proved'
                                              for j in rows),'unexpected verdict')
        print(name,'230 grade checks and joint inversion passed',flush=True)

if __name__=='__main__':
    run(Path(sys.argv[1]))
