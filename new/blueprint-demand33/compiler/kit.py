from demand import *
import itertools,math
scratch=tempfile.TemporaryDirectory()
sandbox=Path(scratch.name)
(sandbox/'compiler').mkdir()
(sandbox/'contract.json').write_text(json.dumps(specification()))
for name in ['tools25','circuits']:
    shutil.copyfile(here.parent/'blueprint-derive/compiler'/(name+'.py'),sandbox/'compiler'/(name+'.py'))
last=here.parent/'blueprint-reciprocal32'
sys.path[:0]=[str(sandbox/'compiler'),str(last/'compiler'),str(last/'turns'),str(here/'parity'),str(here/'context')]
import tools25 as a
from load import Net,Space,lin,material,netstats,linear,mux,evalnet,basis_keys,cols,selected,add
import live
from discover import eta,pair,q
import front33 as norm
def readfile(p):return json.loads((a.out/'generated'/p).read_text())
def live_data():
    Y=struct.unpack('<8192Q',(a.out/'generated/derived.bin').read_bytes())
    keys=[k for k in range(1024) if any(z!=k<<48 for z in Y[8*k:8*k+8])]
    f=readfile('sender.json')
    return Y,keys,f
def pack(bits):return sum(v<<i for i,v in enumerate(bits))
def parity(x):return x.bit_count()%2
def enc(k,f):
    return pack(parity(k&m) for m in f[:8])^((parity(k&f[8])&parity(k&f[9]))<<7)
def sender(g,source,f):
    w=[lin(g,[source[i] for i in selected(m)]) for m in f]
    return w[:7]+[g.gate('other',w[7],g.gate('change',w[8],w[9]))]
def native(name,n,net,tgt,inputs,expected,extra=()):
    assert evalnet(n,net,inputs,tgt)==cols(expected,len(tgt))
    row=lambda vs:a.arr(vs)
    src=a.model('E')+[f'read r{i} = '+row(i if i<2 else (x>>(i-2)&1) for x in inputs) for i in range(n+2)]
    for j,(op,u,v) in enumerate(net.nodes,n+2):src.append(f'read r{j} = {op}(r{u},r{v})')
    src+=['answer = '+row('r'+str(k) for k in tgt)]
    src+=list(extra) or [f'refute covers(r0,r{tgt[0]})']
    v=a.lang(name,'\n'.join(src))
    assert [pack(col) for col in zip(*v['answer'])]==expected
    material(name,n,net,tgt)
def shrink(net,outs):
    g=Net(net.k)
    from functools import lru_cache
    @lru_cache(None)
    def take(i):
        if i<net.k+2:return i
        op,u,v=net.nodes[i-net.k-2]
        return g.gate(op,take(u),take(v))
    return g,[take(j) for j in outs]
def costs(n,g,outs):
    w=live.reciprocal(n,g.nodes,outs)
    return dict(slots=live.size(n,w),E=len(w),U=sum(1 for _ in live.unfold('U',w)))
def restore(g,V,labels,K,maxdeg=4):
    # Only monomials of the proved minimum degree. Eliminate on attained inputs.
    columns=cols(labels,len(V));A=Space();vs=[]
    goal=cols(K,10)
    for d in range(maxdeg+1):
        for J in itertools.combinations(range(len(V)),d):
            c=(1<<len(K))-1
            for j in J:c&=columns[j]
            if A.take(c):
                def balanced(I):
                    if not I:return 1
                    if len(I)==1:return V[I[0]]
                    t=len(I)//2
                    return g.gate('change',balanced(I[:t]),balanced(I[t:]))
                vs.append(balanced(J))
        if all(not A.reduce(x)[0] for x in goal):break
    assert d==4
    return [linear(g,vs,A.coef(z)) for z in goal]
def native_sender():
    Y,K,f=live_data()
    labels=[enc(k,f) for k in K]
    assert len(set(labels))==len(K)==231
    A=Net(10);send=sender(A,list(range(2,12)),f)
    first=send[:7]
    extra=['read actual = '+a.arr(K),
           'refute covers('+a.arr(f'r{i}' for i in first)+',actual)',
           'prove covers('+a.arr(f'r{i}' for i in send)+',actual)']
    native('Pack',10,A,send,K,labels,extra)
    print('sender into clean buffer',costs(10,A,send))
    N=Net(8);out=restore(N,list(range(2,10)),labels,K);B,back=shrink(N,out)
    native('Recover',8,B,back,labels,K)
    print('inverse into arbitrary XOR buffer',costs(8,B,back))
    T=Space([(1<<231)-1]+cols(labels,8));S=Space(T.accepted+cols(K,10))
    ranks=[]
    for _ in range(4):
        ranks.append((len(T),len(S)+len(T)-len(Space(S.accepted+T.accepted))))
        for x in T.accepted[:]:
            for y in cols(labels,8):T.take(x&y)
    assert [r for d,r in ranks]==[9,9,10,12]
    print('inverse interpolation rank and raw intersection',ranks)
    # Aliasing control. Original controller validity requires an external promise or test.
    i,k=next((i,k) for i in range(1024) if i not in K for k in K if enc(i,f)==enc(k,f))
    twins=[x for x,y in itertools.combinations(K,2) if all((Y[8*x+j]^(x<<48))==(Y[8*y+j]^(y<<48)) for j in range(8))]
    print('unused alias and live',i,k,'delta duplicate first',twins)
    a.save('evidence/sender.json',a.native)
if __name__=='__main__':native_sender()
