"""Native comparison products on the two actual paired tables. Check every readout and its reversal."""
from streams import *
from native import replay
def arr(xs):return '['+','.join(map(str,xs))+']'
def source(m):
    X=json.loads(Path(f'certificates/stream{m}.json').read_text())
    pairs=X['pairs'];n=len(pairs);pts=range(1,2**m)
    a=lambda x:'p'+str(x)
    row=lambda v:arr((v>>j)&1 for j in range(n))
    lines=[f'model Stream{m} {{',' port '+arr(map(a,pts)),
           ' compare = '+arr(arr(link(x,y) for y in pts) for x in pts),'}',
           'case first = '+arr(a(x) for x,y in pairs),'case second = '+arr(a(y) for x,y in pairs),
           'read zero = '+row(0)]
    for i,v in enumerate(X['columns']):
        x,y=divmod(i,m)
        lines.extend([f'read q{i} = change(compare({a(1<<x)},first),compare({a(1<<y)},second))',
                      f'read c{i} = '+row(v),f'prove force(zero,0,other(c{i},q{i}),0)'])
    for i,w in enumerate(X['singleton']):
        b='zero'
        for k in w:b=f'other({b},q{k})'
        lines.extend([f'read s{i} = '+b,f'read t{i} = '+row(1<<i),
                      f'prove force(zero,0,other(s{i},t{i}),0)',
                      f'refute covers([zero],s{i})',
                      f'prove force(zero,0,other(other(s{i},q0),other(q0,t{i})),0)'])
    return ('\n'.join(lines)+'\n').encode()
if __name__=='__main__':
    for m in [4,6]:
        path=Path(f'Stream{m}.obl')
        if '--write' in sys.argv:path.write_bytes(source(m))
        assert path.read_bytes()==source(m)
        replay(path)
