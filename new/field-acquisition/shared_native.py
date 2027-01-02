"""Native 31-axis blocks with a four-observation entrance."""
from field_replay import replay,Program,add
from shared import Shared,eye
from check_order import verify
from pathlib import Path
import json
replay.OUTPUT=Path('shared-native')
replay.OUTPUT.mkdir(exist_ok=True)
n=31
def run(tag,j,prior):
    s=Shared(1,list(eye(16)),list(eye(16)[1:]),n)
    s.play(1<<16,j,0,1,pre=prior,entrance=True)
    s.play(1<<30,1,2,5,short=False)
    z=s.finish()
    verify(z)
    prog=Program(n)
    ports=[f'{side}{i}' for side in 'ab' for i in range(n)]
    matrix=[[int(abs(i-j)==n) for j in range(2*n)] for i in range(2*n)]
    prog.lines[0]='model Shared {\n port ['+','.join(ports)+']\n compare = '+str(matrix)+'\n}'
    def word(bits):return add([x for i,x in enumerate(ports) if bits>>i&1])
    values=ports[n:]
    for i,mask in enumerate(z['masks']):
        if i:
            [(u,v)]=z['blocks'][i-1]
            prog.lines.extend([f'p{i} = '+word(u),f'q{i} = '+word(u|(v<<n))])
            for j,x in enumerate(values):
                name=f'x{i}n{j}'
                prog.lines.append(f'{name} = turn(q{i},turn(p{i},{x}))')
                values[j]=name
        prog.lines.append(f'case readout{i} = ['+','.join(values)+']')
        got=prog.put(f'compare(a0,readout{i})',0)
        target=prog.read([(mask>>j)&1 for j in range(n)])
        prog.assert0(prog.xor(got,target))
        if i:
            wrong=prog.xor(got,last)
            prog.lines.append(f'refute force({prog.z},0,{wrong},0)')
        last=target
        if i in (16,20,26,44):
            for j,x in enumerate(ports):
                bit=prog.put(f'compare({x},readout{i})',0)
                if j>=n:prog.assert0(bit)
                elif i==44:prog.assert0(prog.xor(bit,prog.read([int(k==j) for k in range(n)])))
    assert i==44
    prog.save(tag)
    replay.stats[tag]['literal_turns']=z['turns']*n
run("Hit31",0,False)
run("Prior31",0,True)
run("Check31",15,False)
Path('shared-native/receipts.json').write_text(json.dumps(replay.stats,indent=2)+'\n')
