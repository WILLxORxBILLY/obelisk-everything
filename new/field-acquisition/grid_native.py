"""Replay a complete 31-axis block on basis inputs with actual native turns."""
from field_replay import replay,Program,add
from grid import Compact,eye
from check_order import verify
from pathlib import Path
import json
replay.OUTPUT=Path('grid-native')
replay.OUTPUT.mkdir(exist_ok=True)
n=31
def run(tag,j,p,c,pre,bit):
    s=Compact(1,list(eye(16)),list(eye(16)[1:]),n)
    y=1<<(16+bit)
    s.play(y,j,p,c,1,pre)
    s.play(1<<30,1,2,1,5,not pre)
    z=s.finish()
    verify(z)
    prog=Program(n)
    ports=[f'{side}{i}' for side in 'ab' for i in range(n)]
    matrix=[[int(abs(i-j)==n) for j in range(2*n)] for i in range(2*n)]
    prog.lines[0]='model Grid {\n port ['+','.join(ports)+']\n compare = '+str(matrix)+'\n}'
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
        if i in (16,30,44,73):
            for j,x in enumerate(ports):
                bit=prog.put(f'compare({x},readout{i})',0)
                if j>=n:prog.assert0(bit)
                elif i==73:prog.assert0(prog.xor(bit,prog.read([int(k==j) for k in range(n)])))
    assert i==73
    prog.save(tag)
    replay.stats[tag]['literal_turns']=z['turns']*n
run('Anchor31',-1,0,1,False,0)
run('Grid31',0,1,0,False,2)
run('Prior31',3,7,0,True,5)
Path('grid-native/receipts.json').write_text(json.dumps(replay.stats,indent=2)+'\n')
