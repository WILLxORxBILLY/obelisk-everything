"""Replay supplied setup, uninterrupted repairs and exact closure on every input."""
from continuous import optimal,eye,factor
from field_replay import replay,Program,add
from pathlib import Path
import json
replay.OUTPUT=Path('continuous-native')
replay.OUTPUT.mkdir(exist_ok=True)
def run(tag,D):
    n=3
    F=(1,4,2)
    z=optimal(F,1,D)
    prep=factor(eye(n),F)
    prog=Program(1<<n)
    ports=[f'{side}{i}' for side in 'ab' for i in range(n)]
    matrix=[[int(abs(i-j)==n) for j in range(2*n)] for i in range(2*n)]
    prog.lines[0]='model Repair {\n port ['+','.join(ports)+']\n compare = '+str(matrix)+'\n}'
    def word(bits):return add([x for i,x in enumerate(ports) if bits>>i&1])
    values=[word(t<<n) for t in range(1<<n)]
    def target(mask):return prog.read([(mask&t).bit_count()%2 for t in range(1<<n)])
    for i,ops in enumerate([prep]+z['blocks']+[z['cleanup']]):
        for k,(u,v) in enumerate(ops):
            step=f'{i}r{k}'
            prog.lines.extend([f'p{step} = '+word(u),f'q{step} = '+word(u|(v<<n))])
            for j,x in enumerate(values):
                name=f'x{step}n{j}'
                prog.lines.append(f'{name} = turn(q{step},turn(p{step},{x}))')
                values[j]=name
        prog.lines.append(f'case readout{i} = ['+','.join(values)+']')
        for j,x in enumerate(ports):
            bit=prog.put(f'compare({x},readout{i})',0)
            if j>=n:prog.assert0(bit)
            elif j==0:
                prog.assert0(prog.xor(bit,target(z['masks'][min(i,len(D))])))
                if 0<i<=len(D):
                    wrong=prog.xor(bit,target(z['masks'][i-1]))
                    prog.lines.append(f'refute force({prog.z},0,{wrong},0)')
            elif i==0:prog.assert0(prog.xor(bit,target(F[j])))
            elif i>len(D):prog.assert0(prog.xor(bit,target(1<<j)))
            elif i==len(D) and z['extra'] and j==2:
                wrong=prog.xor(bit,target(1<<j))
                prog.lines.append(f'refute force({prog.z},0,{wrong},0)')
    prog.save(tag)
    replay.stats[tag].update(setup=2*len(prep),repair=z['turns'],edges=D,
       literal_turns=(2*len(prep)+z['turns'])*(1<<n))
run('Interwoven',[2,4,2,4])
run('Separated',[2,2,4,4])
Path('continuous-native/receipts.json').write_text(json.dumps(replay.stats,indent=2)+'\n')
