"""Independent comparison of machine output, the residual decoder and archived coordinate transports."""
import ctypes,subprocess,tempfile
from lower import *
from history import H,column,Core,dump,native
from presentations import old,normalize
from discover import pack as bits
def check(Y):
    with tempfile.TemporaryDirectory() as tmp:
        lib=Path(tmp)/'check.so'
        subprocess.run(['gcc','-O3','-march=native','-std=gnu11','-shared','-fPIC','-x','c','final/tree.h','-o',lib],check=True)
        f=ctypes.CDLL(str(lib)).obelisk_step
        f.argtypes=[ctypes.c_uint,ctypes.c_uint,ctypes.c_void_p];f.restype=ctypes.c_uint64
        actual=[f(i>>3,i&7,None) for i in range(len(Y))]
    assert tuple(actual)==Y
    p,I,R,B,diff,_=quotient(Y)
    rows=[I[i>>3]*8+(i&7) for i in range(8192)]
    delta=[v^((i>>3)<<p['shift']) for i,v in enumerate(actual)]
    keys={};target=[keys.setdefault(v,len(keys)) for v in delta]
    src=[H,'read index = '+str(rows),'read target = '+str(target),'prove covers(index,target)',
         'read nil = '+column(0,8192)]
    for i in range(3):src.append(f'read q{i} = '+column(bits(j>>i&1 for j in range(8192)),8192))
    # Mux expansion of all request-specific motion bits. Read only distinct lookup columns.
    names={0:'nil'}
    def pin(z):
        if z not in names:
            name='c'+str(len(names));names[z]=name
            src.append(f'read {name} = '+column(sum(255<<(8*i) for i,u in enumerate(I) if z>>u&1),8192))
        return names[z]
    for j in range(64):
        def field(z):return pin(bits(v>>j&1 for v in z))
        u=[field(d) for d in diff]
        for k in range(3):
            u=[x if x==y else f'other({x},change(q{k},other({x},{y})))' for x,y in zip(u[::2],u[1::2])]
        expected=column(bits(v>>j&1 for v in delta),8192)
        src.extend([f'read miss{j} = other(other({field(B)},{u[0]}),{expected})',f'prove force(nil,0,miss{j},0)'])
    assert len(native('Readout','\n'.join(src)+'\n')['judgments'])==65
    print(len(names),'columns',flush=True)
    return actual
def transport(actual,Y):
    core=Core();bank=old.R.inputs(core);core.close()
    _,_,V,T,_=bank
    ref,order,outputs,flips,w=normalize(V,T)
    def columns(y):
        return [bits(y[8*(x%1024)+x//1024]>>i&1 for x in range(8192)) for i in range(64)]
    C=columns(actual);E=columns(Y)
    unit=(1<<8192)-1;tests=[]
    for seed in range(128):
        X,W,oracle=old.present(bank,seed)
        normalized,I,O,F,w=normalize(X,W)
        assert normalized==ref
        pin=[I[order.index(i)] for i in range(10)]
        signs=[flips[i]^F[j] for i,j in enumerate(pin)]
        outs=[outputs[O.index(i)] for i in range(47)]
        # Construct the presented output wiring before consulting the oracle.
        Z=[C[i] for i in outs]+C[47:]
        for i,j in enumerate(pin):Z[48+j]=C[48+i]^(unit*signs[i])
        _,perm,flip,cols=oracle
        # Presented inputs are enumerated in reference order. Check that recovering
        # the keys feeding the compiled function gives every original input in order.
        assert all(perm[j]==i+1 and signs[i]==flip[j] for i,j in enumerate(pin))
        assert Z==[E[i] for i in cols]+[E[47]]+[E[47+p]^(unit*f) for p,f in zip(perm,flip)]+E[58:]
        tests.append(dict(seed=seed,signature=old.digest([X,W]),pins=pin,signs=signs,outputs=outs))
    assert len({r['signature'] for r in tests})==128
    dump('transports.json',tests)
    print(8192*64*len(tests),'bits')
if __name__=='__main__':
    Y=read('../discovery-marker/machine/raw.bin')
    transport(check(Y),Y)
