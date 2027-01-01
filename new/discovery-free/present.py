# Adapted from ../discovery-compact/transport_check.py. Verify the product count of the supplied circuit.
"""Recover every presented frame, then transport the full step and verify the cube."""
from compact import *
from presentations import old,normalize
def main():
    c=Core();bank=old.R.inputs(c);c.close()
    _,_,V,Y,_=bank
    ref,order,outputs,flips,w=normalize(V,Y)
    assert all(ref.values())
    raw=(here.parent/'discovery-marker/machine/raw.bin').read_bytes()
    assert len(raw)==65536
    g=json.loads((Path(sys.argv[1])/'simplify/rebase.json').read_text())
    tests=[]
    ins=[pack(x>>i&1 for x in range(8192)) for i in range(13)]
    for seed in range(128):
        X,W,oracle=old.present(bank,seed)
        normalized,I,O,F,w=normalize(X,W)
        assert ref==normalized
        # Derive inverse wiring from the common canonical columns alone.
        pin=[I[order.index(i)] for i in range(10)]
        signs=[flips[i]^F[j] for i,j in enumerate(pin)]
        outs=[outputs[O.index(i)] for i in range(47)]
        # Wire the presented circuit first. Only then consult the generator
        # permutation to check all input rows against the archived step.
        n=Net(13)
        v=[0,1]+[n.op('other',j+2,f) for j,f in zip(pin,signs)]+[12,13,14]
        for op,a,b in g['nodes']:v.append(n.op(op,v[a],v[b]))
        replies=[v[j] for j in g['roots']]
        n.roots=[replies[i] for i in outs]+replies[47:]
        for i,j in enumerate(pin):
            n.roots[48+j]=n.op('other',replies[48+i],signs[i])
        assert n.cost()==g['ands']
        _,perm,flip,cols=oracle
        # Enumerate keys in reference order and present them on permuted wires.
        N=8192;unit=(1<<N)-1
        inputs=[ins[p-1]^(f*unit) for p,f in zip(perm,flip)]+ins[10:]
        values=evalnet(n.result(),N,inputs)
        expected=[base[i] for i in cols]+[base[47]]+[base[47+p]^(f*unit) for p,f in zip(perm,flip)]+base[58:]
        assert [values[j] for j in n.roots]==expected
        tests.append(dict(seed=seed,hash=old.digest([X,W]),products=n.cost(),xor=len(n.nodes)-n.cost()))
    assert len({r['hash'] for r in tests})==128
    dump('transports.json',tests)
    print(len(tests)*8192*64,'bits')
if __name__=='__main__':
    raw=(here.parent/'discovery-marker/machine/raw.bin').read_bytes()
    seq=[int.from_bytes(raw[j:j+8],'little') for j in range(0,len(raw),8)]
    base=[pack(seq[(x%1024)*8+x//1024]>>j&1 for x in range(8192)) for j in range(64)]
    main()
