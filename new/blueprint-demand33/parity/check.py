"""Independent native replay of arithmetic compatibility acquisition and correction."""
from pathlib import Path
import os,sys,tempfile,subprocess as sp,json,hashlib
import front33 as f
import height as h
from functools import reduce
from math import prod
here=Path(__file__).resolve().parent
sys.path.insert(0,str(here.parents[1]/'blueprint-derive/compiler'))
def keep(path,obj):
    path=here/path
    if '--write' in sys.argv:path.write_bytes(obj)
    assert path.read_bytes()==obj,path.name
def join(net,w,i):return reduce(lambda a,b:net.gate('other',a,b),(w[j] for j in f.bits(i)),0)
def acquire_net(n,inputs,masks):
    # Direct compiler on the promised positive squarefree integer representative.
    # Division by a fixed p using a p-bitlength remainder and a conditional subtraction.
    def mul(a,b):return n.gate('change',a,b)
    def x(a,b):return n.gate('other',a,b)
    keys=[]
    for p in f.P:
        m=p.bit_length()
        r=[0]*m
        for u in reversed(inputs):
            inp=[u]+r
            diff=[];borrow=0
            for j,t in enumerate(inp):
                v=(p>>j)&1
                diff.append(x(x(t,v),borrow))
                borrow=x(v,mul(x(borrow,v),x(x(t,1),v)))
                # borrow -> (~t & borrow) if v=0, (~t | borrow) if v=1.
            r=[x(t,mul(borrow,x(t,q))) for t,q in zip(diff[:m],inp[:m])]
        keys.append(reduce(mul,[x(t,1) for t in r]))
    return keys,[join(n,keys,m) for m in masks]
def run(name,n,inputs,out,a):
    lines=a.model('E')
    wires=['v'+str(i) for i in range(n.k+2+len(n.nodes))]
    for i in range(n.k+2):
        lines.append(f'read v{i} = '+a.arr(i if i<2 else (v>>(i-2))&1 for v in inputs))
    for j,(op,y,z) in enumerate(n.nodes,n.k+2):
        lines.append(f'read v{j} = {op}(v{y},v{z})')
    lines+=['answer = '+a.arr(wires[t] for t in out),
            'refute covers(v0,'+wires[out[0]]+')']
    if name=='Arithmetic':
        lines+=['prove covers('+a.arr(wires[t] for t in out[8:20])+','+wires[out[0]]+')']
    elif name=="Ratio":
        lines+=['prove covers('+a.arr(wires[2:2+n.k])+','+wires[out[0]]+')']
    else:
        lines+=['prove force('+wires[out[-1]]+',1,'+wires[out[-1]]+',1)']
    obj=a.lang(name,'\n'.join(lines))
    text=(a.out/'native'/(name+'.obl')).read_bytes()
    keep(name+'.obl',text)
    g=sum(op=='change' for op,y,z in n.nodes)
    print(name,n.k,'pins',len(inputs),'cases',len(out),'outputs',g,'products',len(n.nodes)-g,'xor',len(text),'bytes')
    return [sum(v<<i for i,v in enumerate(row)) for row in zip(*obj['answer'])]
def repair(cases,Net,a):
    for tag,site in zip(('Fold','Integer','Rational'),cases):
        G=site['used']
        order,H,inv=h.basis(G)
        net=Net(12)
        corrected,s,ok=f.net(net,[2+i for i in order],H)
        X=[join(net,corrected,m) for m in inv]
        assert sum(op=='change' for op,i,j in net.nodes)==9
        answers=run(tag,net,list(range(4096)),X+s+[ok],a)
        seen={}
        for x in range(256):
            word=sum(f.parity(x&m)<<i for i,m in enumerate(G))
            if tag=='Fold':assert f.encode(x)==word==f.acquire(x)
            for j in range(13):
                t=word^(1<<order[j] if j<12 else 0)
                syn=H[j] if j<12 else 0
                assert t not in seen and answers[t]==(4096|(syn<<8)|x)
                if tag=='Fold':
                    assert f.decode(t)==x and f.uncorrect(x,f.syndrome(t))==t
                seen[t]=x
        assert len(seen)==3328
        for t in range(4096):
            if t in seen:continue
            assert answers[t]>>12==0
            if tag=='Fold':
                try:f.decode(t)
                except ValueError:pass
                else:raise AssertionError(t)
        wrong=next(t for t in seen if t.bit_count()==2 and seen[t]!=0)
        print('double fault miscorrected',tag,0,wrong,seen[wrong])
def verify(a,Net):
    G,H,F=f.panel()
    cases=[dict(used=G,menu={m:(prod(p),1) for m,p in zip(G,F)},height=max(map(prod,F)))]
    assert cases[0]['height']==507841
    for rat in (False,True):
        z=h.compile_panel(rat)
        assert z['height']==(1223 if rat else 24469)
        cases.append(z)
    for c in cases:
        qs=h.verify(c)
        print('height',c['height'],'masks',list(c['used']),'ratios',qs)
    keep('panels.json',(json.dumps(cases,sort_keys=True,indent=1)+'\n').encode())
    # Every individual partner fails at one paired selection on noncoordinates.
    for m,pair in list(zip(G,F))[8:]:
        q,r=pair
        i,j=list(f.bits(m))[:2]
        d=f.represent((1<<i)+(1<<j))
        assert h.joint(q*r,d) and not h.joint(q,d) and not h.joint(r,d)
    assert f.read_class(f.represent(0))==f.read_class(f.represent(0)*9)
    assert h.local_rows(14551)[2]==149 and h.local_rows(14551)[14551]==149
    print('one-prime unrestricted contrast, mask',149,'at 14551')
    M=[m for c in cases for m in c['used']]
    inputs=list(map(f.represent,range(256)))+[9]
    n=Net(max(inputs).bit_length())
    k,w=acquire_net(n,list(range(2,2+n.k)),M)
    results=run('Arithmetic',n,inputs,k+w,a)
    for x,v in enumerate(results[:-1]):
        assert v==(x|(sum(f.parity(x&m)<<j for j,m in enumerate(M))<<8))
    assert results[-1]!=results[0] and results[-1]&255==1
    print('non-squarefree representative detected as unsafe',inputs[-1],results[-1]&255)
    import fold
    fold.test(cases,Net,a,run)
    repair(cases,Net,a)
    with tempfile.TemporaryDirectory() as d:
        sp.run(['rustc','--edition=2021','-C','overflow-checks=yes','-O','height.rs','-o',d+'/height'],check=True,cwd=here)
        print(sp.check_output([d+'/height']).decode(),end='')
    keep('judgments.json',(a.compact(a.native)+'\n').encode())
    print('individually inverted native judgments',sum(len(d['flips']) for d in a.native.values()))
    res=sp.check_output(['lean','-DwarningAsError=true','Read.lean'],cwd=here)
    assert b'sorryAx' not in res
    keep('lean.log',res)
    print('Lean kernel pass')
def main():
    if not __debug__:raise RuntimeError('Enable assertions')
    with tempfile.TemporaryDirectory() as d:
        os.environ['DEST']=d
        import tools25 as a
        from circuits import Net
        verify(a,Net)
if __name__=='__main__':main()
