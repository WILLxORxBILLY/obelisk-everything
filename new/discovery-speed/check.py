"""Force all responses and pose the deletion-price ambiguity to the native engines."""
from packed import *
from discover import classes
import runpy
def whole(y,g):
    src=[H,'read nil = '+column(0,8192),'read unit = '+column((1<<8192)-1,8192)]
    names=['nil','unit']
    for j in range(13):
        names.append(f'x{j}')
        src.append(f'read x{j} = '+column(pack(x>>j&1 for x in range(8192)),8192))
    for i,(op,a,b) in enumerate(g['nodes']):
        src.append(f'read r{i} = {op}({names[a]},{names[b]})')
        names.append(f'r{i}')
    for j,r in enumerate(g['roots']):
        target=column(pack(v>>j&1 for v in y),8192)
        src.append(f'read miss{j} = other({names[r]},{target})')
        src.append(f'prove force(nil,0,miss{j},0)')
    data=native('Whole','\n'.join(src)+'\n')
    assert len(data['judgments'])==64
    print('full native',len(data['judgments']))
def price(d):
    rows=d['costs']
    x=[r['raw'] for r in rows];z=[r['after'] for r in rows];y=[a-b for a,b in zip(x,z)]
    # For each original price the savings form an integer interval of possible readings.
    C=classes(x);D=classes(y);T=classes(z)
    bits=(max(y)-min(y)).bit_length()
    probes=[[(v-min(y))>>i&1 for v in y] for i in range(bits)]
    core=Core()
    reply=core('repair',records=C,targets=T,probes=probes)['repair'];core.close()
    dump('minimum.json',reply)
    print('repair',reply['minimum'])
    def covers(seq):
        return len(set(zip(*seq)))==len(set(zip(*seq,T)))
    minima=[s for k in range(bits+1) for s in itertools.combinations(range(bits),k) if covers([C]+[probes[i] for i in s])]
    assert len(minima[0])==reply['minimum']
    assert not covers([C]) and not covers([D]) and covers([C,D])
    winner=[int(u==min(z)) for u in z]
    p=H+'read prior = '+str(C)+'\nread saving = '+str(D)+'\nread finalprice = '+str(T)+'\nread winner = '+str(winner)+'\n'
    p+='refute covers(prior,finalprice)\nrefute covers(saving,finalprice)\nprove covers([prior,saving],finalprice)\n\n'
    for i,u in enumerate(probes):p+=f'read bit{i} = {u}\n'
    fields=['prior']+['bit'+str(i) for i in reply['probes']]
    def judge(fs,yes):return ('prove' if yes else 'refute')+' covers(['+','.join(fs)+'],finalprice)\n'
    p+=judge(fields,True)
    for j in range(max(C).bit_length()):p+=f'read before{j} = {[x>>j&1 for x in C]}\n'
    p+='prove derive(['+','.join(['before'+str(j) for j in range(max(C).bit_length())]+fields[1:])+'],winner)\n'
    for field in fields[1:]:p+=judge([f for f in fields if f!=field],False)
    native('Price',p)
def transport(g):
    import transport_check as t
    import tempfile
    with tempfile.TemporaryDirectory() as w:
        dest=Path(w)/'simplify';dest.mkdir()
        (dest/'rebase.json').write_text(json.dumps(swap(g)))
        raw=Path('../discovery-marker/machine/raw.bin').read_bytes()
        seq=struct.unpack('<8192Q',raw)
        t.base=[pack(seq[(x%1024)*8+x//1024]>>j&1 for x in range(8192)) for j in range(64)]
        sys.argv=[sys.argv[0],w];t.main()
if __name__=='__main__':
    y=struct.unpack('<8192Q',Path(sys.argv[1]).read_bytes());base=Path(sys.argv[2])
    price(readnet(base/'choices.json'))
    g=readnet(base/'net.json')
    whole(y,g);transport(g)
