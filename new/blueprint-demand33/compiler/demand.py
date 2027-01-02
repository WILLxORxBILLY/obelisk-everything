"""Regenerate the committed demand from the unexpanded E/U formulation."""
from pathlib import Path
import tempfile,sys,os,json,shutil,struct,hashlib
here=Path(__file__).resolve().parents[1]
os.environ.setdefault('DEST',str(here))
def grammar(w='',p=5):
    if len(w)==9:yield w;return
    for x in ('E' if len(w)==4 else 'ABCD'):
        b=1<<'ABCDE'.index(x)
        if w.count(x)<2 and bool(p&b)==(x!='E'):
            yield from grammar(w+x,p^(31^b if p&b else 0))
def specification():
    return dict(form=[22,41,73,134,97,146,148,104],
                roots=dict(E=[1<<i for i in range(8)],U=[14,13,11,7,16,32,64,128]),
                calibration=[1,0,1,1,0],cases=list(grammar()))
def main():
    cfg=specification()
    assert len(cfg['cases'])==44
    # Run unedited upstream routines against a freshly generated contract.
    with tempfile.TemporaryDirectory() as t:
        p=Path(t)/'compiler';p.mkdir()
        for py in ('tools25','geometry','closure','audit','circuits'):
            shutil.copyfile(here.parent/'blueprint-derive/compiler'/(py+'.py'),p/(py+'.py'))
        (p.parent/'contract.json').write_text(json.dumps(cfg))
        sys.path.insert(0,str(p))
        import tools25 as a,closure,audit,circuits
        data=closure.inputs()
        H,plans,v,rows,phase,hit=data
        graph,legal,_=closure.solve(data)
        permit=audit.native_controls(data,legal)
        net=circuits.circuits(data,graph,permit)
        probes=net['probes']
        def key(z):return sum(a.B(z['g'],H[i])<<k for k,i in enumerate(probes))+16*z['c']
        K=list(map(key,rows))
        assert len(K)==len(set(K))==231
        def evaluate(w):
            r=[0,1]+a.bits(w,10)
            for op,i,j in net['nodes']:
                r.append((r[i]&r[j]) if op=='change' else (r[i]^r[j]))
            return sum(r[n]<<i for i,n in enumerate(net['roots']))
        Y=[(x>>3)<<48 for x in range(8192)]
        for i,x in enumerate(K):
            f=evaluate(x);z=rows[i]
            assert f and f&1==(z['p']!=None) and (f>>1&1)==(z['p']==1)
            for u in range(8):
                if u<5:m=f>>(2+7*u);last=u
                else:m=f>>37 if u==5 else 0;last=m>>1&7
                ok=m&1;prev=ok*int(u==5)
                code=(m>>(4 if u==5 else 1))&63
                y=x
                if ok:
                    dx=sum((a.B(H[last],H[b]) if last!=4 else 0)<<j for j,b in enumerate(probes))
                    y=(x&15)^dx^(code<<4)
                check=(z['next']+[z['parent'],-1,-1])[u]
                assert ok==(check>=0) and y==(K[check] if check>=0 else x)
                Y[8*x+u]=f|(ok<<47)|(y<<48)|(ok<<(58+last))|(prev<<63)
        raw=struct.pack('<8192Q',*Y)
        (a.out/'generated/derived.bin').write_bytes(raw)
        a.save('generated/grammar.json',cfg)
        a.save('evidence/demand.json',a.corelog)
        a.save('evidence/origin.json',a.native)
        print('Generated keys, domain, traces',len(K),len(Y),len(cfg['cases']))
        print('Core calls',len(a.corelog),'native programs',len(a.native),'inversions',sum(len(x['flips']) for x in a.native.values()))
        print('Derived 64 KiB',hashlib.sha256(raw).hexdigest())
if __name__=='__main__':main()
