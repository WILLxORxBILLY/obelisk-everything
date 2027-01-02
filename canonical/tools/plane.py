"""Test the LXX balanced flat and LXXI lift in the native runtime."""
from pathlib import Path
import tempfile
from sectors import CHARTS, charge
from replay import WORK, require, result, invert

def program(rows):
    plane = rows + [512, 256]
    ports = [f'p{i}' for i in range(10)]
    matrix = [[(row>>i)&1 for i in range(10)] for row in plane]
    lines = [f'model Lift {{ port [{",".join(ports)}] compare = {matrix} }}']
    # Neutral actor 6 has polar row rows[1] XOR rows[2].
    require(charge(rows,6)==0,'actor')
    hot = [x for x in range(256) if ((rows[1]^rows[2])&x).bit_count()%2]
    neutral = [x for x in hot if not charge(rows,x)]
    require(len(hot)==128 and len(neutral)==64 and set(neutral+[x^6 for x in neutral])==set(hot),'flat')
    for mask in range(1,256):
        if mask.bit_count()<=6:
            require(sum((x&mask)==mask for x in hot)%2==0,'initial moment')
    separator = next(m for m in range(1,256) if m.bit_count()==7 and
                     sum((x&m)==m for x in hot)%2)
    lines += ['a = other(p1,p2)', 'h = other(a,p8)']
    for i,x in enumerate(neutral):
        value = 'other(p0,p0)'
        for j in range(8):
            if (x>>j)&1:
                value = f'other({value},p{j})'
        lines += [f'x{i} = {value}', f'y{i} = turn(h,x{i})',
                  f'z{i} = turn(h,y{i})', f'd{i} = turn(a,x{i})']
    for name in 'xyzd':
        labels=','.join(name+str(i) for i in range(64))
        lines.append(f'case bank{name} = [{labels}]')
    lines += [f'read zero = {[0]*64}', 'read receipt = compare(p9,banky)',
              'read bare = compare(p9,bankd)', 'prove force(zero,0,receipt,1)',
              'prove force(zero,0,bare,0)']
    for j in range(10):
        lines += [f'read ybit{j} = compare(p{j},banky)',f'read zbit{j} = compare(p{j},bankz)']
    return '\n'.join(lines)+'\n',neutral,plane,separator


def central(rows, bank, word=None):
    """Generate the lifted word on a basis and measure every output comparison."""
    plane = rows + [512,256]
    ports = [f'p{i}' for i in range(10)]
    matrix = [[(row>>i)&1 for i in range(10)] for row in plane]
    source = [f'model Central {{ port [{",".join(ports)}] compare = {matrix} }}']
    axes = word if word is not None else (1,6,7,8,9,14,15)
    for a in sorted(set(axes)):
        mask = a | ((1^charge(rows,a))<<8)
        term = 'other(p0,p0)'
        for j in range(9):
            if mask & (1<<j):
                term = f'other({term},p{j})'
        source.append(f'actor{a} = {term}')
    for i,port in enumerate(ports):
        term = port
        for a in axes:
            term = f'turn(actor{a},{term})'
        correction = f'turn(p8,y{i})'
        if word is not None:
            correction = f'y{i}'
            for a in word:
                correction = f'turn(actor{a},{correction})'
        source += [f'y{i} = {term}', f'z{i} = {correction}']
    for name in 'yz':
        source.append(f'case bank{name} = ['+','.join(name+str(i) for i in range(10))+']')
        for i,port in enumerate(ports):
            source.append(f'read {name}bit{i} = compare({port},bank{name})')
    source += ['read zero = [0,0,0,0,0,0,0,0,0,0]',
               'read old = [0,0,0,0,0,0,0,0,1,0]',
               'refute covers(old,ybit9)', 'prove force(zero,0,other(zbit9,old),0)']
    bank.write_text('\n'.join(source)+'\n')
    data = result(bank)
    require(invert(bank,data)==2,'central controls')
    for i in range(10):
        before = matrix[i].copy()
        after = before.copy()
        after[9] ^= before[8]
        require(data['values'][f'ybit{i}']==after and data['values'][f'zbit{i}']==before,i)
    return data["values"]

def main():
    with tempfile.TemporaryDirectory(dir=WORK) as tmp:
        for name,rows in CHARTS.items():
            source,xs,plane,m = program(rows)
            bank = Path(tmp)/f'Lift{name}.obl'
            bank.write_text(source)
            data = result(bank)
            require(invert(bank,data)==2,'inversions')
            for tag,points in [('y',[x^6^256 for x in xs]),('z',xs)]:
                for j,row in enumerate(plane):
                    expected=[(x&row).bit_count()%2 for x in points]
                    require(data['values'][f'{tag}bit{j}']==expected,(name,tag,j))
            central(rows,Path(tmp)/f"Central{name}.obl")
            print(name,"seven-turn word and correction,",'64 lifted turns and returns, degree-seven separator',m)

if __name__=='__main__':
    main()
