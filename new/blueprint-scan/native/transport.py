"""Only bind input pins and read outputs of the pinned historical evaluator.
Push and pop run in separate processes. No geometry or route calculation here."""
from pathlib import Path
from port import cross
import sys,subprocess as sp,hashlib,json,re
def sha(b):return hashlib.sha256(b).hexdigest()
def emit(x):print(json.dumps(x,separators=(',',':')),flush=True)
def cold():return {'row':0,'shift':0,'j':0}
def run(engine,work,src,op,packed):
    undo=op=='pop'
    raw=(src/(op.title()+'.obl')).read_bytes()
    header,body=raw.split(b'read w',1)
    body=b'read w'+body
    assert b'[' not in body
    keys=['row','shift','j','time']+([] if undo else ['actor'])
    pins=[(k,i) for k,n in zip(keys,[42,6,44,4,6]) for i in range(n)]
    names=[s.split()[1] for s in header.decode().splitlines()[1:]]
    assert names==['zero','unit']+[k+str(i) for k,i in pins]
    if undo:
        code=json.load(sys.stdin)
    else:
        stimuli=json.loads((Path(__file__).parent/'stimuli.json').read_text())
        code=[cold() for _ in stimuli]
    if packed:
        (work/(op[:3]+'.port')).write_bytes(b'')
        if not undo:code=[{'key':0,'j':0} for _ in stimuli]
    size=len(code)
    for t in (range(10,0,-1) if undo else range(1,11)):
        if packed:code=cross(engine,work,src,code,True,op+str(t))
        assert all(set(u)=={'row','shift','j'} for u in code)
        rows=[dict(u,time=t) for u in code]
        if undo:
            rows.extend([dict(rows[0],j=(1<<44)-1),dict(rows[0],time=0),dict(rows[0],row=64)])
        else:
            for u,(_,word) in zip(rows,stimuli,strict=True):u['actor']=word[t-1]
            rows.extend([dict(rows[0],actor=0),dict(rows[0],time=11),dict(rows[0],j=(1<<44)-1)])
        for u in rows:
            assert set(u)==set(keys)
            for k,n in zip(keys,[42,6,44,4,6]):assert 0<=u[k]<1<<n
        bind=['model Scan { case ['+','.join('z'+str(i) for i in range(len(rows)))+'] }']
        for i,name in enumerate(names):
            if i<2: col=[i]*len(rows)
            else:
                k,h=pins[i-2]
                col=[u[k]>>h&1 for u in rows]
            bind.append('read '+name+' = ['+','.join(map(str,col))+']')
        source=('\n'.join(bind)+'\n').encode()+body
        file=work/f'{op}{t}.obl'
        file.write_bytes(source)
        receipt=json.loads(sp.check_output([engine,'run',file]))
        assert receipt['payload']['input']['source_sha256']==sha(source)
        values=receipt['payload']['result']['values']
        out=[]
        for i in range(len(rows)):
            def get(k,n,start=0):
                return sum(values[k+str(b+start)][i]<<b for b in range(n))
            if not get('valid',1):
                out.append(None);continue
            item={'pins':{k:get('out'+k,n) for k,n in zip(keys,[42,6,44])},
                  'bits':''.join(str(values['route'+str(h)][i]) for h in range(12)),
                  'left':[get('left',44,44*h) for h in range(12)],'width':get('width',44),
                  'total':get('total',44),'r':get('rank',3),'m':get('m',3),'l':get('l',6),'d':get('d',6)}
            if undo:item['actor']=get('outactor',6)
            out.append(item)
        assert all(out[:size]) and out[size:]==[None]*3,(op,t,out)
        emit(dict(op=op,t=t,inputs=rows,outputs=out,sha=sha(source),body=sha(body),receipt=receipt['sha256']))
        code=[v['pins'] for v in out[:size]]
        if packed:code=cross(engine,work,src,code,False,op+str(t))
        del receipt,values,rows,out
    if undo:
        assert code==[({'key':0,'j':0} if packed else cold()) for _ in code]
    else:(work/'cut.json').write_text(json.dumps(code)+'\n')
if __name__=='__main__':
    assert __debug__
    run(Path(sys.argv[1]).resolve(),Path(sys.argv[2]),Path(sys.argv[3]),sys.argv[4],'--packed' in sys.argv)
