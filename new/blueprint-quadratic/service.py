"""External issue harness. Independent controller consumes only the released bit."""
import sys,json,subprocess,tempfile
from pathlib import Path
from fixtures import frame,trial,trials,dump,reference
from walk import example
from rack import Rack,execute,HERE,sha
from emit import csv,B,cols

def header(n,F,q):
    ports=['p'+str(i) for i in range(n)]+['r'+str(i) for i in range(n)]+['ask','arg','reader','shadow']
    v=[1<<i for i in range(n)]+F+list(q)+[F[0]]
    rows=[csv((cols(B[n],a)&b).bit_count()&1 for b in v) for a in v]
    return ('model Installed {\n port '+csv(ports)+'\n compare = '+csv(rows)+'\n}\n').encode()

def template(n,k):
    return Rack(n,0,(0,0,0)).source(k)[0].split(b'}\n',1)[1]

def drive(exe,path,n,F,mode,flip,log,export):
    body=template(n,'data')
    stream=[]
    def serve(q):
        raw=header(n,F,q)+body
        packet=execute(exe,path,raw)
        if packet[0]!=1 or len(packet)!=2: raise RuntimeError('refused')
        b=packet[1]
        v=b^int(flip(len(stream)))
        stream.append([*q,b,v])
        log.append([sha(raw),*q,b,v])
        if len(stream)==1: export(raw)
        return str(v)
    init=header(n,F,[0]*3)+template(n,'setup')
    assert execute(exe,path,init)==[1]
    with subprocess.Popen([sys.executable,'-B',str(HERE/'controller.py'),str(n),mode],
                         stdin=subprocess.PIPE,stdout=subprocess.PIPE,text=True) as controller:
        try:
            for line in controller.stdout:
                if line.startswith('done '):
                    answer=json.loads(line[5:]); break
                q=list(map(int,line.split()))
                assert len(q)==3 and all(0<=x<(1<<n) for x in q)
                print(serve(q),file=controller.stdin,flush=True)
            else: raise RuntimeError('controller stopped')
            assert controller.wait()==0
        except BaseException:
            controller.kill()
            raise
    assert answer['answer']==sorted(F)
    return stream,answer


def main(exe,path,save):
    def emit(name,raw):
        p=HERE/name
        if save: p.write_bytes(raw)
        assert p.read_bytes()==raw,p
    log=[];traces=[]
    for n,u,t in trials():
        F=frame(n,u)
        label='EU'[u]+str(n)+('noisy' if t else '')
        errors={6:[0,10,20],8:[0,22,44,45,50,54,55,60,64]}[n] if t else []
        q,d=drive(exe,path,n,F,'coded' if t else 'clean',lambda i:i in errors,log,
                lambda raw:emit('native/'+label+'First.obl',raw))
        it=iter(q)
        def playback(*args):
            x,y,z,b,v=next(it)
            assert [x,y,z]==list(args)
            return b
        trace=trial(n,u,t,playback)
        assert [b for s in trace['steps'] for b in s['queries']]==q
        traces.append(trace)
        print('native',label,len(q),'readings',len(errors),'flips',d['answer'],flush=True)
    emit('evidence/traces.json',dump(traces).encode())
    F=frame(6,1)
    q,d=drive(exe,path,6,F,'walk',lambda i:i in (1,134,404,588),log,
               lambda raw:emit('native/WalkFirst.obl',raw))
    v,control=example(lambda *a:reference(F,*a))
    assert control==q and d['answer']==v['answer']
    for a,b in zip(v['events'],d['events'],strict=True): assert {**b,'flips':a['flips']}==a
    v['frame']=F
    emit('evidence/walk.json',dump(v).encode())
    print('native walk',len(q),'readings',sum(x['flips'] for x in v['events']),'flips',d['answer'])
    from random import Random
    channel=Random(257)
    F=[32^39,1^39,16,2^39,8,4^39]  # fresh frame, first three axes and last mixed
    q,d=drive(exe,path,6,F,'stochastic',lambda i:channel.randrange(50)==0,log,
               lambda raw:emit('native/ThirdFirst.obl',raw))
    assert all(reference(F,x,y,z)==b for x,y,z,b,_ in q)
    emit('evidence/stochastic.json',dump(dict(frame=F,count=len(q),**d)).encode())
    print('native stochastic',len(q),'readings',sum(a!=b for *_,a,b in q),'flips',d)
    emit('evidence/requests.jsonl',''.join(map(dump,log)).encode())
    print(len(log),'invocations plus ten setup programs',len(set(x[0] for x in log)),'distinct request sources')

if __name__=='__main__':
    if not __debug__: raise RuntimeError('assertions required')
    with tempfile.TemporaryDirectory() as w:
        main(sys.argv[1],Path(w)/'Service.obl','--record' in sys.argv)

