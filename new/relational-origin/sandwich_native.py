"""Port the three-call effect condition to total dictionary production."""
from pathlib import Path
lines=Path('Return.obl').read_text().split('case oncea =')[0].splitlines()[1:]
names=lines[-1].split('[')[1].split(']')[0].split(',')
assert len(names)==16
out=[s.replace('model Return','model Guard') for s in lines]
out.append('read zero = other(compare(a,start),compare(a,start))')
for a in 'abcd':
    for b in 'abcd':
        word='via'+a+b
        terms=[f'produce({a},produce({b},produce({a},{x})))' for x in names]
        out.append('case '+word+' = ['+','.join(terms)+']')
        v='0' if a+b in ['ab','ba','cd','dc'] else '"free"'
        out.append(f'prove force(zero,0,compare({a},{word}),{v})')
Path('Guard.obl').write_text('\n'.join(out)+'\n')
