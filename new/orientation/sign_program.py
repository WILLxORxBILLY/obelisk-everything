"""Print an .obl check over every ordered triple on a positive plane."""
from itertools import product

def render():
    lines = ['# 64 aligned triples of profiles x,y,z. Each coordinate pair is B(a,x),B(b,x).',
             'model Signs {','  port [a,b]', '  compare = [[0,1],[1,0]]','}',
             'o = other(a,a)', 'p = other(a,b)']
    rows = list(product(['o','a','b','p'],repeat=3))
    for i, col in enumerate(('X','Y','Z')):
        lines += [f'case t{col} = [' + ','.join(t[i] for t in rows) + ']']
        for r in 'ab':
            lines.append(f'read {col}{r} = compare({r},t{col})')
    lines.extend(['read zero = other(Xa,Xa)',
                  'prove perp([Xa,Xb,Ya,Yb,Za,Zb])',
                  'read positive = other(change(Xa,Yb),change(Xb,Ya))'])
    for c in 'ab':
        lines.append(f'read U{c} = other(X{c},Y{c})')
        lines.append(f'read V{c} = other(Y{c},Z{c})')
    # Include the swapped sign t(x,y)=s(y,x) separately.
    for prefix in ('first','second'):
        lines.append('# The two signs are transposes.')
        for pair in ('XY','YX','YZ','UZ','XV','UX','XX'):
            x,y = pair if prefix == 'first' else pair[::-1]
            lines.append(f'read {prefix}{pair} = other(change({x}a,{y}a),other(change({x}b,{y}b),change({x}b,{y}a)))')
        lines.extend([
            f'prove force(zero,0,other(other({prefix}XY,{prefix}UZ),other({prefix}YZ,{prefix}XV)),0)',
            f'prove force(zero,0,other(other({prefix}XY,{prefix}YX),positive),0)',
            f'prove force(positive,1,other({prefix}XY,{prefix}UX),0)',
            f'prove force(positive,1,{prefix}XX,1)',
            f'prove force(positive,1,{prefix}XY,"free")'])
    lines.extend(['prove force(positive,1,other(firstXY,secondXY),1)',
                  'prove force(positive,0,other(firstXY,secondXY),0)',
                  'refute covers([Ua,Ub,positive],firstXY)',
                  'prove covers([Xa,Xb,Ya,Yb],firstXY)'])
    return '\n'.join(lines)+'\n'

if __name__ == '__main__':
    print(render(), end='')
