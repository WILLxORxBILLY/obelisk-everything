"""Check the pair promise on all even subsets of the three-bit cube."""
from collections import Counter
from itertools import combinations
from pathlib import Path
import tempfile
from replay import WORK, require, result, invert

def program():
    cases=[v for v in range(256) if v.bit_count()%2==0]
    lines=['model PairTest {','  port [A = [1,0], B = [0,1]]','  compare([[A,B]])','}']
    for i in range(8):
        lines.append(f'read member{i} = {[(v>>i)&1 for v in cases]}')
    lines.append(f'read pair = {[int(v.bit_count()==2) for v in cases]}')
    names=[]
    for monomial in range(1,8):
        name=f'moment{monomial}'
        indices=[i for i in range(8) if (i & monomial)==monomial]
        value=f'member{indices[0]}'
        for i in indices[1:]:
            value=f'other({value},member{i})'
        lines.append(f'read {name} = {value}')
        names.append(name)
    for width in (6,7):
        for subset in combinations(names,width):
            mode='prove' if width==7 else 'refute'
            lines.append(f'{mode} derive([{",".join(subset)}],pair)')
    return '\n'.join(lines)+'\n',cases

def check(data,cases):
    values=data['values']
    groups={}
    full=set()
    for i,mask in enumerate(cases):
        replies=tuple(values[f'moment{j}'][i] for j in range(1,8))
        # Independent subset transform, including the known constant parity.
        for x in range(8):
            recovered=sum(replies[j-1] for j in range(1,8) if x&j==x)%2
            require(recovered==(mask>>x)&1,'Möbius inversion')
        groups.setdefault(replies[:-1],[]).append(mask)
        full.add(replies)
    require(len(full)==128 and len(groups)==64,'panel sizes')
    require(all(len(v)==2 and v[0]^v[1]==255 for v in groups.values()),'complement pairing')
    sizes=Counter(tuple(sorted(v.bit_count() for v in pair)) for pair in groups.values())
    require(sizes=={(0,8):1,(2,6):28,(4,4):35},'wrong ambiguity classes')

if __name__=='__main__':
    with tempfile.TemporaryDirectory(dir=WORK) as tmp:
        bank=Path(tmp)/'PairTest.obl'
        text,cases=program()
        bank.write_text(text)
        data=result(bank)
        check(data,cases)
        require(invert(bank,data)==8,'control count')
        print('PASS 128 even supports, 28 pair/complement collisions, 8 native judgments and 8 inversions')
