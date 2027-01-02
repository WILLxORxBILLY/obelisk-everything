"""Compile a promised unordered-pair bank to Fundamental. Run after replay.py."""
from itertools import combinations
from pathlib import Path
import tempfile
from replay import WORK, require, result, invert

def program():
    pairs=list(combinations(range(8),2))
    lines=['model Endpoints {','  port [A = [1,0], B = [0,1]]','  compare([[A,B]])','}']
    def read(name,term):
        lines.append(f'read {name} = {term}')
    for i in range(3):
        for k in range(2):
            read(f'p{k}b{i}',[(pair[k]>>i)&1 for pair in pairs])
        read(f'd{i}',f'other(p0b{i},p1b{i})')
    panel=['d0','d1','d2']
    for i,j in combinations(range(3),2):
        for k in range(2):
            read(f'p{k}c{i}{j}',f'change(p{k}b{i},p{k}b{j})')
        read(f'q{i}{j}',f'other(p0c{i}{j},p1c{i}{j})')
        panel.append(f'q{i}{j}')
    # The ordered columns are bank inputs. Only XOR replies enter synthesis.
    goals=[]
    for i in range(3):
        name=f'upper{i}'
        read(name,[(v>>i)&1 for _,v in pairs])
        goals += [f'refute derive([d0,d1,d2],{name})',
                  f'prove derive([{",".join(panel)}],{name})']
    for dropped in panel:
        keep=','.join(x for x in panel if x!=dropped)
        goals.append(f'refute derive([{keep}],{dropped})')
    return '\n'.join(lines+goals)+'\n'

if __name__=='__main__':
    with tempfile.TemporaryDirectory(dir=WORK) as tmp:
        path=Path(tmp)/'Endpoints.obl'
        path.write_text(program())
        data=result(path)
        require(invert(path,data)==12,'missing negative control')
        print('PASS 28 unordered pairs, 12 native judgments and 12 single inversions')
