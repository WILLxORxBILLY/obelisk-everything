"""Literal formula implementation on observed replies. Inputs contain no path controls."""
import tempfile,os,sys,struct,json,hashlib
from pathlib import Path
from proof33 import search
here=Path(__file__).resolve().parent
sys.path.insert(0,str(here.parents[1]/'blueprint-derive/compiler'))
def build(K,policy,a,Net):
    # Unroll all query branches. select = indicator of current prefix.
    cases=[(k,j) for k in K for j in [-1,k%12]]+[(11,j) for j in range(12)]
    n=Net(22)
    def add(T):
        T=list(T)
        while len(T)>1:T=[n.gate('other',i,j) for i,j in zip(T[::2],T[1::2])]+([T[-1]] if len(T)%2 else [])
        return T[0] if T else 0
    out=[[] for j in range(10)]
    nodes=[(policy,1)]
    reads=[]
    for level in range(13):
        live=[]
        for row,sel in nodes:
            if isinstance(row,int):
                for j in range(10):
                    if K[row]>>j&1:out[j].append(sel)
            else:live.append((row,sel))
        if not live:break
        query=[add(v for r,v in live if r[0]>>j&1) for j in range(10)]
        ans=add([n.gate('change',m,j+2) for j,m in enumerate(query)]+[12+level])
        reads.append(ans);nodes=[]
        for r,v in live:
            one=n.gate('change',ans,v)
            nodes.extend([(r[1],n.gate('other',v,one)),(r[2],one)])
    assert len(reads)==12
    target=[add(v) for v in out]
    errs=[add([v,2+i]) for i,v in enumerate(target)]
    err=0
    for x in errs:err=add([err,x,n.gate('change',err,x)])
    # Verify all 3,003 histories in a second evaluator.
    rows=[k|(1<<(j+10) if j>=0 else 0) for k in K for j in range(-1,12)]
    data=[0,(1<<len(rows))-1]+[sum(((k>>j)&1)<<i for i,k in enumerate(rows)) for j in range(22)]
    for op,u,v in n.nodes:data.append(data[u]^data[v] if op=='other' else data[u]&data[v])
    assert not data[err]
    lines=a.model('E')
    for i in range(24):
        lines.append(f'read r{i} = '+a.arr(i if i<2 else k>>(i-2)&1 if i<12 else int(lie==i-12) for k,lie in cases))
    for i,(op,x,y) in enumerate(n.nodes,24):lines.append(f'read r{i} = {op}(r{x},r{y})')
    lines+=['answer = '+a.arr(f'r{v}' for v in target),f'prove force(r0,0,r{err},0)']
    obj=a.lang('Adaptive','\n'.join(lines))
    assert all(sum(v<<j for j,v in enumerate(row))==k for row,(k,_) in zip(zip(*obj['answer']),cases))
    print('native key adaptive rows, all-lane verifier rows, products, other',len(cases),len(rows),sum(o=='change' for o,_,_ in n.nodes),sum(o=='other' for o,_,_ in n.nodes))
def run(K,policy,emit):
    with tempfile.TemporaryDirectory() as td:
        os.environ['DEST']=td
        import tools25 as a
        from circuits import Net
        build(K,policy,a,Net)
        for name,content in [('Adaptive.obl',(Path(td)/'native/Adaptive.obl').read_bytes()),('negative.json',(a.compact(a.native)+'\n').encode())]:
            if emit:(here/name).write_bytes(content)
            assert content==(here/name).read_bytes()
if __name__=='__main__':
    Y=struct.unpack('<8192Q',(Path(os.environ.get('DEMAND33',here.parent/'generated/derived.bin'))).read_bytes())
    K=[k for k in range(1024) if any(x!=k<<48 for x in Y[8*k:8*k+8])]
    run(K,search(K,0,2)[0],'--emit' in sys.argv)
