from bank import *
import itertools,operator,functools
def mons(V,d):
    return [functools.reduce(operator.and_,z) for i in range(1,d+1) for z in itertools.combinations(V,i)]
def project(S,v):
    for i in sorted(S.basis,reverse=True):
        if v>>i&1:v^=S.basis[i]
    return v

def prepare(V,T):
    C=Span(mons(V,3)); W=Span(mons(V,3)+T)
    def write(f,v):
        f.write(v.to_bytes(32,'little'))
    assert len(C)==137 and len(W)==182
    with (OUT/'space.bin').open('wb') as f:
        for v in V[1:]:write(f,v)
        for i in range(231):
            x=project(W,1<<i)
            y=project(C,1<<i)
            u=pack(x>>j&1 for j in range(231) if j not in W.basis)
            z=pack(y>>j&1 for j in range(231) if j not in C.basis)
            write(f,u|(z<<64))
    (OUT/'v.bin').write_bytes(b''.join(x.to_bytes(32,'little') for x in V+T))
    return C
