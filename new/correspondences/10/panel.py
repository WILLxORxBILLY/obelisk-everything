"""Compile eight actual binary fixtures into native signed comparison and decision."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from native import run,digest
from hexagon import table,product,encode,G,Random,loop
Q=(0,1,4,6,9,11,14,15)
pairs=[s for s in G if s.bit_count()==2]
def raw(s,t):
    out=[]
    for k in Q:
        row=k//4;j=k%4
        rng=Random(360+row)
        f=table(t if (s>>row)&1 else 0,2,{k:rng.randrange(2) for k in product(G,repeat=2)})
        out.append([f[w] for w in loop(j)[:-1]])
    return out
# Literal table of attainable eight-bit outputs, constructed from the law, not the live fixture.
def codebook():
    d={}
    for s,t in product(pairs,range(8)):
        word=tuple(((s>>(k//4))&1)*encode(t,k%4) for k in Q)
        value=t+8*(s if t else 0)
        assert d.setdefault(word,value)==value
    assert len(d)==43
    return d
def compile_panel(taps):
    out=['model Panel { port [x,z] compare = [[0,1],[1,0]] }',
         'basis = word("Z")','crossed = enact(basis,"dual")',
         'zero = compare(x,x)','one = compare(x,z)']
    for i,wire in enumerate(taps):
        w='crossed'
        for a in wire:
            q='p'+str(len(out))
            out.append(q+' = word("'+('Z' if a else 'I')+'")')
            out.append(q+'w = enact('+q+','+w+','+q+')')
            w=q+'w'
        out.append(f'y{i} = enact(enact({w},"dual"),"sign")')
        out.append(f'n{i} = other(one,y{i})')
    def fold(op,nodes):
        if not nodes:return 'zero'
        a,*more=nodes
        for b in more:
            q='c'+str(len(out))
            out.append(q+' = '+op+'('+a+','+b+')')
            a=q
        return a
    gates={value:fold('change',[('y' if bit else 'n')+str(i) for i,bit in enumerate(word)]) for word,value in codebook().items()}
    bits=[fold('other',[q for v,q in gates.items() if v>>j&1]) for j in range(7)]
    good=fold('other',list(gates.values()))
    out.append('read decision = ['+','.join(bits+[good])+']')
    return '\n'.join(out)+'\n'
if __name__=='__main__':
    tests=[(raw(s,t),t+8*(s if t else 0),1) for s,t in product(pairs,range(8))]
    invalid=next(i for i in product((0,1),repeat=8) if i not in codebook())
    tests.append(([[i]+[0]*5 for i in invalid],0,0))
    src=[compile_panel(a) for a,_,_ in tests]
    print('49 panel digest',digest(''.join(src)))
    if '--write' in sys.argv:Path('Panel.obl').write_text(src[1])
    assert Path('Panel.obl').read_text()==src[1]
    if len(sys.argv)>1:
        for source,(_,v,good) in zip(src,tests):
            a=list(map(int,run(source)['decision']))
            assert a==[(v>>j)&1 for j in range(7)]+[good],(a,v,good)
        print('PASS 48 installation fixtures and one outside-code rejection. No live capture.')
