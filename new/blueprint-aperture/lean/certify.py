"""Generate the short lists of hitting operand pairs in Closure.lean."""
from itertools import combinations
from pathlib import Path

def hit(a,b):
    return sum((a>>i & 1) * (b>>(i^k) & 1) for i in range(8) for k in (1,2,4)) % 2

def generate(face,tag):
    seen = face + [16,32,64,128]
    pairs=[]
    while len(seen)<120:
        previous=len(seen)
        for a,b in combinations(seen,2):
            if hit(a,b) and a^b not in seen:
                pairs.append(f'({a},{b})')
                seen.append(a^b)
        assert len(seen)>previous
    assert len(pairs)==112
    lines=[','.join(pairs[i:i+8]) for i in range(0,len(pairs),8)]
    return 'def cert'+tag+' : List (V × V) := [\n  '+',\n  '.join(lines)+']\n'

text = generate([1,2,4,8],'E')+'\n'+generate([14,13,11,7],'U')
if __name__=='__main__':
    source=Path(__file__).with_name('Closure.lean').read_text()
    assert source.split('-- Begin certificates\n')[1].split('-- End certificates')[0]==text
