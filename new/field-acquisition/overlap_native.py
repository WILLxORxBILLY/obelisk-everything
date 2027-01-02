"""Three consecutive mixed collisions, followed by exact rank closure."""
from check_overlap import local
from field_replay import replay,Program,add
from pathlib import Path
import json
replay.OUTPUT=Path('overlap-native')
replay.OUTPUT.mkdir(exist_ok=True)
def run(tag):
    z,_=local()
    n=z['n']
    assert n==23
    last_index=len(z['blocks'])
    prog=Program(n)
    ports=[f'{side}{i}' for side in 'ab' for i in range(n)]
    matrix=[[int(abs(i-j)==n) for j in range(2*n)] for i in range(2*n)]
    prog.lines[0]='model Overlap {\n port ['+','.join(ports)+']\n compare = '+str(matrix)+'\n}'
    def word(bits):return add([x for i,x in enumerate(ports) if bits>>i&1])
    values=ports[n:]
    for i,mask in enumerate(z['masks']):
        if i:
            for k,(u,v) in enumerate(z['blocks'][i-1]):
                step=f'{i}r{k}'
                prog.lines.extend([f'p{step} = '+word(u),f'q{step} = '+word(u|(v<<n))])
                for j,x in enumerate(values):
                    name=f'x{step}n{j}'
                    prog.lines.append(f'{name} = turn(q{step},turn(p{step},{x}))')
                    values[j]=name
        prog.lines.append(f'case readout{i} = ['+','.join(values)+']')
        got=prog.put(f'compare(a0,readout{i})',0)
        target=prog.read([(mask>>j)&1 for j in range(n)])
        prog.assert0(prog.xor(got,target))
        if i:
            wrong=prog.xor(got,last)
            prog.lines.append(f'refute force({prog.z},0,{wrong},0)')
        last=target
        if i in (5,10,last_index):
            for j,x in enumerate(ports):
                bit=prog.put(f'compare({x},readout{i})',0)
                if j>=n:prog.assert0(bit)
                elif i==last_index:prog.assert0(prog.xor(bit,prog.read([int(k==j) for k in range(n)])))
    assert i==last_index
    prog.save(tag)
    replay.stats[tag]['literal_turns']=z['turns']*n
run('MixedChain23')
Path('overlap-native/receipts.json').write_text(json.dumps(replay.stats,indent=2)+'\n')
