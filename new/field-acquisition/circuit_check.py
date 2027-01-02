"""Gate-for-gate comparison with packed binary wires. Judgments stay with obelisk-lang."""
import json, re
from replay import run
from pathlib import Path
from collections import Counter

def check(path):
    result=run(path)
    wires={}
    cost=Counter()
    depth={}
    for line in path.read_text().splitlines():
        if not line.startswith('read '):continue
        name,rhs=line[5:].split(' = ')
        assert name not in wires
        if rhs.startswith('['):
            inputs=json.loads(rhs)
            n=len(inputs)
            assert all(b in [0,1] for b in inputs)
            cost['literals']+=1
            value=int(''.join(map(str,inputs)),2)
            depth[name]=0
        else:
            op,a,b=re.fullmatch(r'(other|change)\((g\d+),(g\d+)\)',rhs).groups()
            cost[op]+=1
            value=wires[a]^wires[b] if op=='other' else wires[a]&wires[b]
            depth[name]=1+max(depth[a],depth[b])
        assert result['values'][name]==list(map(int,format(value,f'0{n}b')))
        wires[name]=value
    assert len(wires)==len(result['values'])
    return dict(cases=n,wires=len(wires),source_bytes=path.stat().st_size,
                max_depth=max(depth.values()),input_bits=n*cost['literals'],
                gate_bits=n*(cost['other']+cost['change']),**cost)

if __name__=='__main__':
    print(json.dumps({p.stem:check(p) for p in sorted(Path('native').glob('*.obl'))},indent=2))
