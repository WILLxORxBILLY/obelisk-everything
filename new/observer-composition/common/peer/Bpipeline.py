"""Every controller encounter launches an actual unmodified .obl process."""
from machine import *
from costs import emit
import subprocess as sp,tempfile
from concurrent.futures import ThreadPoolExecutor
from random import Random

def sessions():
    archive=[json.loads(s) for s in (PREV/'evidence/requests.jsonl').read_text().splitlines()]
    index=0
    for mode in ('clean','coded'):
        for n in (6,8):
            for u in range(2):
                size={'clean':{6:6,8:17},'coded':{6:21,8:65}}[mode][n]
                yield mode+'EU'[u]+str(n),n,frame(n,u),mode,archive[index:index+size]
                index+=size
    yield 'walk',6,frame(6,1),'walk',archive[index:index+1080]
    yield 'stochastic',6,[7,38,16,37,8,35],'stochastic',archive[index+1080:]
    for a in json.loads((PREV/'evidence/paired.json').read_bytes()):
        yield 'pair'+a['name'],a['n'],a['frame'],'paired',a['requests']

def invoke(exe,path,raw):
    path.write_bytes(raw)
    result=json.loads(sp.check_output([exe,'run',path]))['payload']
    assert result['input']['source_sha256']==sha(raw)
    assert result['result']['all_satisfied']
    return result['result']['values']

def getvalue(values,key,n):
    item=values[key]
    if isinstance(item,int):return item
    a=item['answers']
    d=D[n]+([128,64,512,256] if n==6 else [])
    coeff=a[:n]+(a[16:20] if n==6 else [])
    return cols(d,sum(b<<i for i,b in enumerate(coeff)))

def read(exe,path,raw,m,n,q):
    values=invoke(exe,path,raw)
    packet=values['packet']
    assert packet[0]==1
    orig=dict(zip(('ask','arg','reader'),q))
    orig.update({p:1<<i for i,p in enumerate(m.axes)})
    aux=[]
    for label,k,v,w in m.lifts:
        x=orig[k] if k in orig else getvalue(values,k,n)
        a,b=[getvalue(values,t,n) for t in (v,w)]
        assert b==x and a==cols(D[n],x)^(cols(F,x)<<6 if n==6 else 0)
        aux.append(a>>n)
    return packet,aux

def one(exe,folder,variant,schedule,job):
    name,n,f,mode,old=job
    path=folder/(variant+schedule+name+'.obl')
    def compile_job(kind):
        m=Lift(n,0,(0,0,0),variant,schedule,direct=True)
        body=m.run(kind)[0].split(b'}\n',1)[1]
        return m,body
    init,body=compile_job('setup')
    raw=header(n,f,[0]*3)+body
    assert read(exe,path,raw,init,n,[0]*3)[0]==[1]
    initial=sha(raw)
    m,body=compile_job('data')
    records=[]
    channel=Random(257)
    with sp.Popen([sys.executable,'-B',str(PREV/'controller.py'),str(n),mode],stdin=sp.PIPE,stdout=sp.PIPE,text=True) as child:
        try:
            for line in child.stdout:
                if line.startswith('done '):
                    ans=json.loads(line[5:]);break
                q=list(map(int,line.split()))
                assert len(q)==3 and all(0<=x<1<<n for x in q)
                raw=header(n,f,q)+body
                packet,aux=read(exe,path,raw,m,n,q)
                b=packet[1]
                i=len(records)
                if mode=='stochastic':flip=channel.randrange(50)==0
                elif mode=='walk':flip=i in (1,134,404,588)
                elif mode=='coded':flip=i in ({6:[0,10,20],8:[0,22,44,45,50,54,55,60,64]}[n])
                else:flip=False
                v=b^int(flip)
                print(v,file=child.stdin,flush=True)
                records.append([sha(raw),*q,b,v,*aux])
            else:raise RuntimeError('controller stopped early')
            assert child.wait()==0
        except BaseException:
            child.kill()
            raise
    assert ans['answer']==sorted(f)
    assert [line[1:6] for line in records]==[line[1:] for line in old]
    return dict(variant=variant,schedule=schedule,session=name,n=n,frame=f,setup=initial,answer=ans['answer'],
                flips=sum(a[4]!=a[5] for a in records),records=records)


def plans():
    for job in sessions():
        _,n,_,mode,_=job
        if n==6:
            variants=['paper','five']
            if mode in ('clean','paired','coded'):variants.extend(['seven','best7'])
        else:variants=['eight']
        for v in variants:
            yield v,'stagger',job
        if mode in ('clean','paired','coded') and n==6:
            for sched in ('serial','parallel'):yield 'five',sched,job

def main(exe):
    with tempfile.TemporaryDirectory() as w, ThreadPoolExecutor(max_workers=3) as pool:
        jobs=[pool.submit(one,exe,Path(w),*args) for args in plans()]
        ret=[]
        for j in jobs:
            q=j.result()
            print(q['variant'],q['schedule'],q['session'],len(q['records']),q['flips'],q['answer'],flush=True)
            ret.append(q)
    emit('pipeline.jsonl',''.join(map(dump,ret)))
    print('sessions',len(ret),'scalar requests',sum(len(r['records']) for r in ret),'injections',sum(r['flips'] for r in ret))

if __name__=='__main__':main(sys.argv[1])

