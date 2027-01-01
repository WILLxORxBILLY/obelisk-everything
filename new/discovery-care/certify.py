from edit import *
def signature(g):
    R,n=flatten(g)
    return [sorted(R[j:j+2]) for j in range(0,2*g['ands'],2)]+[R[-64:]]
def verify(g,Y,base):
    S=signature(base)
    ids={tuple(v):1<<(14+i) for i,v in enumerate(S[:-1])}
    assert len(ids)==g['ands']==base['ands']
    V=[0]+[1<<i for i in range(14)]
    for op,a,b in g['nodes']:
        if op=='other':z=V[a]^V[b]
        else:
            assert op=='change'
            z=ids.pop(tuple(sorted([V[a],V[b]])))
        V.append(z)
    assert not ids and [V[i] for i in g['roots']]==S[-1]
    return verify_all(g,Y)
if __name__=='__main__':
    y=struct.unpack('<8192Q',Path(sys.argv[2]).read_bytes())
    ref=readnet(sys.argv[1])
    for path in sys.argv[3:]:
        g=decode(Path(path)/'plan')
        assert json.loads(json.dumps(g))==readnet(Path(path)/'net.json')
        print(path,verify(g,y,ref))
