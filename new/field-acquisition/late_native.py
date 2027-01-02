"""Closed traces with a simultaneous clear and load in the middle."""
from field_replay import replay,Program,add
from late import Chart,rank
from check_late import sample
from check_order import verify
from pathlib import Path
import json
replay.OUTPUT=Path('late-native')
replay.OUTPUT.mkdir(exist_ok=True)
n=32
def run(tag,inside,internal,mode):
    s=sample()
    assert len(s.ops)==30
    assert rank([x^(1<<i) for i,x in enumerate(s.frames[-1])])==10
    a=s.S[0] if inside else s.A[-1]
    chart=Chart(s.b,s.old,s.A,s.S,1<<24,a,internal,16)
    lifts=chart.lifts(s.S if internal else s.A)
    spec=next(x for x in chart.tests(lifts) if x[0]==mode)
    s.test_late(chart,spec)
    z=s.end()
    last_index=len(z['blocks'])
    verify(z)
    prog=Program(n)
    ports=[f'{side}{i}' for side in 'ab' for i in range(n)]
    matrix=[[int(abs(i-j)==n) for j in range(2*n)] for i in range(2*n)]
    prog.lines[0]='model Late {\n port ['+','.join(ports)+']\n compare = '+str(matrix)+'\n}'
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
        if i in (12,16,30,35,last_index):
            for j,x in enumerate(ports):
                bit=prog.put(f'compare({x},readout{i})',0)
                if j>=n:prog.assert0(bit)
                elif i==last_index:prog.assert0(prog.xor(bit,prog.read([int(k==j) for k in range(n)])))
    assert i==last_index
    prog.save(tag)
    replay.stats[tag]['literal_turns']=z['turns']*n
run('Inner32',True,True,'cell')
run('Mixed32',True,False,'sum')
run('Outer32',False,False,'cell')
run('Anchor32',False,False,'anchor')
Path('late-native/receipts.json').write_text(json.dumps(replay.stats,indent=2)+'\n')
