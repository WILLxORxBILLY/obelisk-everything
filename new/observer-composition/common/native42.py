"""Rust replay at all input values. The independent all-leaf replay parses the body."""
from schedule import *
import hashlib,sys,os,lzma
sys.path.insert(0,'../witness/peer')
from native import run
def sha(data):return hashlib.sha256(data).hexdigest()
def emit(t,body,ports,seen,detail):
    table=csv(csv(pair(x,y)for y in ports)for x in ports)
    head='model Common {\n port '+csv(t.names)+'\n compare = '+table+'\n}\n'
    checks={k:[pair(7,v)for v in values]for k,values in seen['samples'].items()}
    ok=checks['sealed'][0];checks['passbit']=[ok]
    diag=''
    if detail:
        diag='case trail = '+csv(t.trail)+'\n'
        vs=seen['log']+seen['restored']
        for i in [1,2]+[t.slot('anchor'+str(k))for k in ANCHORS]+[t.slot('aux'+str(k))for k in range(4)]:
            tag='col'+str(i)
            diag+='read '+tag+' = compare('+t.names[i-1]+',trail)\n'
            checks[tag]=[pair(ports[i-1],v) for v in vs]
    raw=(head+body+diag+'read zeros = [0]\n'+('refute' if ok else 'prove')+' force(zeros,0,passbit,0)\n').encode()
    return raw,checks
def job(z):
    key,F,p,flow,mode,detail,perm=z
    t=Tape().program(mode);body=t.render()
    ports=t.ports(F,p,flow)
    if perm:
        start=t.slot('dock0r0')-1
        a=ports[start:]
        ports[start:]=[a[6*j+i] for j in range(5,-1,-1)for i in range(6)]
    seen=t.simulate(ports,True)
    raw,checks=emit(t,body,ports,seen,detail)
    assert run(os.environ['B'],raw,checks)==1
    r=dict(raw=p,roster=F,mode=mode,overflow=flow,release=checks['sealed'],
           downstream=checks['later'],digest=sha(raw),body=sha(body.encode()),
           detail=detail,diagnostics=sum(len(x)for k,x in checks.items() if k.startswith('col')),
           alphabet=seen['alphabet'],actors=seen['actors'],nonzero=seen['peak'],
           verified=seen['cuts']['verified'][0]//32,relative=seen['cuts']['relative'][0]//32,
           nativeBytes=len(raw),changes=seen['ledger']['Full inverse'][3])
    if detail:
        path=Path('words')/(key+'.obl.xz')
        if '--record' in sys.argv:path.write_bytes(lzma.compress(raw))
        assert lzma.decompress(path.read_bytes())==raw
        r.update(ledger=seen['ledger'],cuts=seen['cuts'])
    return key,r

def main():
    import multiprocessing as mp
    packets=json.load(open('packet/packet.json'))
    todo=[]
    for i,F in enumerate([E,U]):
        for mode in ['clean','damage']:
            for x in range(64):
                p=next(a for a in range(4096) if ingress(a)==x)
                if x==36:p=1554
                key=('Frame' if mode=='clean'else 'Loss')+'EU'[i]+('' if x==36 else str(x))
                todo.append((key,F,p,False,mode,x==36,False))
    controls=[
       ('Switched',E,1554,False,'switch',True,False),
       ('Split',E,1554,False,'split',True,False),
       ('UndoSwap',U,1554,False,'undo',True,False),
       ('ForwardSwap',E,1554,False,'forward',True,False),
       ('Missing',E[:-1],1554,False,'clean',True,False),
       ('Overflow',U,1554,True,'clean',True,False),
       ('ChangedChart',[turn(4,v)for v in E],1554,False,'clean',True,False),
       ('Alias',[1]+E[:-1],1554,False,'clean',False,False),
       ('Spurious',[1,8,22,32,42,56],1554,False,'clean',False,False),
       ('ReverseArrivals',U,1554,False,'clean',True,True)]
    todo+=controls
    with mp.Pool(3) as pool:
        rows=dict(pool.imap(job,todo,chunksize=2))
    for name,F,p,flow,mode,detail,perm in todo:
        r=rows[name]
        if name in [q[0] for q in controls]:
            assert r['release'][0]==int(perm or name=='Split')
            if name in ('Switched','Split'):
                assert r['cuts']['local']==[32,32*int(name=='Split'),32]
                assert all(r['cuts']['tests']) and r['cuts']['product']==r['cuts']['second']==[36]
            if name.endswith('Swap'):
                assert all(r['cuts']['tests']) and r['cuts']['product']==r['cuts']['second']==r['cuts']['restored']==[36] and 0 in r['cuts']['order']
            if name=='ChangedChart':assert r['relative'] and not r['verified']
            continue
        x=ingress(p)
        _,tag,w,z,b=packets['clean' if mode=='clean' else 'damaged'][x]
        assert r['release']==[b,w,z,int(F==U)*b]+[dot(tag,a)for a in axes(4)]
        assert r['downstream']==[dot(a,x)*b for a in E+[51]]+[int(F==U)*b]
    for mode in ['clean','damage']:
        assert len({r['body']for r in rows.values()if r['mode']==mode})==1
        t=Tape().program(mode)
        body=t.render()
        spec=dict(ops=t.ops,names=t.names,width=t.width,boot=t.boot,base=t.base,record=t.record,
                  phases=t.phases,taps=t.taps,views=t.views,trail=t.trail,observe=t.observe,
                  emitted={v:body.count(v+'(') for v in ['turn','read','compare','braid','other']})
        Path(mode+'.json').write_text(json.dumps(spec,separators=(',',':'))+'\n')
        print(mode,len(t.ops),t.width,spec['emitted'])
    Path('native.json').write_text(json.dumps(rows,separators=(',',':'),sort_keys=True)+'\n')
    print(len(rows),'native schedules checked with independent judgment reversals.')
if __name__=='__main__':main()
