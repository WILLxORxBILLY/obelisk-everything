"""Compile the first collision test derived by Core into two execution interfaces."""
from deploy import *
from circuits import columns
from itertools import product,permutations
sys.path.insert(0,str(here.parent/'blueprint-sweep31/compiler'))
from barrier import liberal,assignment,issue,optimal,dot
def synth(target):
    # Search literal polarities and all factor orders. Unary list = complement.
    for i,j,h in permutations(range(3)):
        for pol in product(range(2),repeat=4):
            seq=[]
            def put(*v):
                seq.append(list(v));return len(seq)+2
            def literal(u,k):return put(u) if k else u
            z=literal(put(literal(i,pol[0]),literal(j,pol[1])),pol[2])
            end=put(z,literal(h,pol[3]))
            def run(r):
                t=a.bits(r,3)
                for g in seq:t.append(1^t[g[0]] if len(g)==1 else t[g[0]]&t[g[1]])
                return t[end]
            if [run(x) for x in range(8)]==target:return seq
    raise AssertionError("no such two-product decomposition")
def interval(gates,target):
    t,src,jobs,out,cuts,taps=liberal(3,gates);recipe,piv=optimal(3,jobs,range(8))
    assert len(piv)==2
    print('width 4, draws, taps, cells, fresh cut indices, retained independent product digits',len(out),taps,t.cells,cuts,piv)
    checked=0;double=None;paths=[]
    for r in range(8):
        b=assignment(3,jobs,r)
        path=issue(out,b);paths.append(path)
        assert dot(b,src[-1])==target[r] and all(path[k]==(b>>(i+1)&1) for i,k in enumerate(cuts))
        z=0
        for j,(l,w,m,y) in enumerate(t.ops):
            assert w==4 and 0<=path[j]<=4
            z^=((1<<path[j])-1)<<l
            assert z&m==y
            for v in range(5):
                if v!=path[j]:
                    diff=((1<<v)^(1<<path[j]))<<l
                    assert diff # exact error in terminal XOR after otherwise unchanged continuation
                    checked+=1
        assert z==0
        for j in reversed(range(len(path))):
            l,w,m,y=t.ops[j]
            assert z&m==y
            z^=((1<<path[j])-1)<<l
        assert z==0
        if double is None:
            for i,j in combinations(range(len(path)),2):
                l,w,m,y=t.ops[i]
                if l==t.ops[j][0] and path[i]==path[j] and any(t.ops[k][2]>>l&1 for k in range(i,j)) and path[i]<=1:
                    altered=path.copy();altered[i]^=1;altered[j]^=1
                    bad=[]
                    for k,(pos,_,mask,val) in enumerate(t.ops):
                        z^=((1<<altered[k])-1)<<pos
                        if z&mask!=val:bad.append(k)
                    assert z==0 and bad
                    double=(r,i,j,l,bad[0]);break
    from emit import program
    text,info,_=program(3,gates,list(range(8)),True)
    result=a.lang('IssueCommon',text)
    assert result['answer']==[target]
    for row,case in zip(zip(*result['route']),paths):
        assert [row[i]+2*row[i+1]+4*row[i+2] for i in range(0,len(row),3)]==case
    print('native interval program',info)
    assert double
    print('single substitutions change terminal',checked,'paired terminal bypass input,draws,site,first failed tap',double)
    a.save('generated/interval.json',dict(inputs=3,gates=gates,ops=t.ops,cuts=cuts,paths=paths,issue=out,attack=double))
def lowered(raw,target):
    gates=raw['nodes']
    w=live.reciprocal(3,gates,raw['roots'])
    size=live.size(3,w)
    for tag in 'EU':
        lines=a.model(tag);rows=[]
        for x in range(8):
            for seed in range(2):
                init=[0,1]+a.bits(x,3)+[seed]+[0]*(size-6)
                slots=['p'+str(k) for k in init]
                for stage in (0,1):
                    for u,t in live.unfold(tag,w if not stage else reversed(w)):
                        name=f'v{len(lines)}'
                        lines.append(f'{name} = turn({slots[u] if u>=0 else "p"+str(-1-u)},{slots[t]})')
                        slots[t]=name
                    want=init.copy()
                    if not stage:want[5]^=target[x]
                    rows.append((slots.copy(),want))
        lines+=['case end = '+a.arr(v for slots,_ in rows for v in slots),
                'read lo = compare(p0,end)','read hi = compare(p1,end)',
                'read code = other(lo,hi)','prove covers(other(code,code),code)']
        obj=a.lang('Collision'+tag,'\n'.join(lines))
        expect=[x for _,r in rows for x in r]
        assert obj['lo']==expect and obj['hi']==[1-x for x in expect]
        print(tag,'turns per issued query',len(list(live.unfold(tag,w))),'including clean scratch. Checked',len(rows),'complete snapshots')
def main():
    Y,L,I,R=data((here/'raw.bin').read_bytes());T=read('test')
    q,d=divmod(T['column'],64);idle=axis(Y)[2][0]
    target=[(Y[k*8+u]^(k<<48))>>d&1 for u in [idle,q] for k in T['keys']]
    assert target[4:]==T['truth'] and sum(target)%2
    print('requests',idle,q,'delta',d,'cube',target)
    raw=columns('Common',[a.bits(x,3) for x in range(8)],[[z] for z in target])
    gates=synth(target)
    print('minimum factored form',gates)
    a.save('generated/derived.json',raw)
    interval(gates,target);lowered(raw,target)
    a.save('evidence/common.json',a.native)
if __name__=='__main__':main()
