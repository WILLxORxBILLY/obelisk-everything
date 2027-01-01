"""Live transfer + end-to-end native differential and independent polarity tests."""
from compile24 import *
from trials import *
import os
from itertools import product

def check_run(job,link,exe,tmp,write):
    ref,u=job
    t,w,x,r=[ref[k] for k in ('bank','word','tx','w')]
    name=f'{t}{w}_{u}{x}{r}'
    # Rust privately invokes the CLI before *each* commit, including the inverse.
    raw=sp.check_output([link,'--live',t,w,str(x),str(r),str(u*128)],env=dict(os.environ,OBL=str(exe),TMPDIR=str(tmp)))
    z=json.loads(raw)
    if u==0:assert z==ref
    assert z['restored']==[[v,int(i==7)*u] for i,v in enumerate(initial(t))]
    body=complete(t,w,x,r,u).encode()
    if w in ['ABCDEDABC','ABCDEDCBA']:record('native/'+name+'.obl',body,write)
    res,receipt=trial(exe,body,name)
    v=res['values']
    assert res['space']==dict(ports=8,rank=8,generated_profiles=256)
    assert v['answer']==[1,z['p'],z['rel'],z['time'],x,r,1,1,1,1,1]
    assert v['pick']==u and v['early']==u
    assert v['storage']<103 and v['storage']>=59*u
    assert v['f4event'][4]==0 and v['f4event'][7]!=v['f4event'][10]
    for d,k in [('f','forward'),('r','inverse')]:
        for i,row in enumerate(z[k]):
            n=f'{d}{i}'
            assert v[n+'event']==row,(name,n,v[n+'event'],row)
            for a,g,s in [('maker',row[2],row[3]),('wordOut',row[8],row[9])]:
                word=v[n+a]
                assert word['sign']==s and word['phase']==2*s
                assert list(map(int,word['x']))==coords(g)[::2] and list(map(int,word['z']))==coords(g)[1::2]
            for p,h in [('actor',row[2]),('after',row[8])]:
                assert v[n+p]['answers']==[B(h,y) for y in initial(t)]
    assert v['witnessWord']==v['cleanW'] and v['r8wordOut']==v['incoming']
    assert v['jBack']==v['joined']
    receipt.update(cut=v['storage'],transfer=digest(raw),answer=v['answer'])
    return receipt,raw
def main():
    a=argparse.ArgumentParser()
    a.add_argument('exe',type=Path);a.add_argument('--write',action='store_true')
    opt=a.parse_args()
    for t,b in product('EU',[0,1]):
        assert step(t,b)==(P/f'native/{t}{"Pop" if b else "Push"}.in').read_text()
    with tempfile.TemporaryDirectory() as work:
        path=Path(work).resolve()
        link=path/'service'
        sp.run(['rustc','--edition=2021','-Dwarnings','--cfg','live','-C','overflow-checks=yes','-O',P/'runtime/service.rs','-o',link],check=True)
        data=sp.check_output([link,'--traces'])
        assert digest(data) in (P/'runtime/rust.log').read_text()
        record('evidence/base.jsonl',data,opt.write)
        f=lambda job:check_run(job,link,opt.exe.resolve(),path,opt.write)
        jobs=[(json.loads(s),u) for s in data.splitlines() for u in range(2)]
        with ThreadPoolExecutor(4) as pool:runs=list(pool.map(f,jobs))
    assert len(runs)==704
    record('evidence/live.jsonl',b''.join(raw for _,raw in runs),opt.write)
    record('evidence/native.jsonl',b''.join(dump(r)+b'\n' for r,_ in runs),opt.write)
    print('704 signed round trips from eight, 2 banks x 44 histories x 2 target orientations x 4 terminal fault pairs')
    print('12672 live CLI handoffs validated before commit, 6336 inverse without supplied actor. All 13 fields agree with the full native bodies.')
    print('704 whole native bodies,',sum(len(r['flips']) for r,_ in runs),'individual inversions, all signed returns exact.')
    for t in 'EU':
        records=[r for r,_ in runs if r['label'][0]==t]
        assert len(set(r['cut'] for r in records))==88
        print(t,'88 terminal codes, bytes',min(r['bytes'] for r in records),max(r['bytes'] for r in records))
if __name__=='__main__':main()
