from machine import *

def baseline(n,kind):
    raw,m=Rack(n,1,(21,4,8)).source(kind)
    return dict(n=n,kind=kind,variant='old',direct=False,schedule='baseline',turns=m['turns'],
          ops=m['ops'],peak=m['bits'][1],assigned=m['bits'][0],bytes=len(raw),
          statements=m['assignments'],body=m['body'],output=m['bits'][2],aux=0,
          prepared=None,ports=m['ports'],lifts=0,produce=0)

def costs():
    for n in [6,8]:
        for kind in ['data','setup','reuse']:
            yield baseline(n,kind)
            for v in (['paper','seven','best7','five'] if n==6 else ['eight','alt8']):
                for sched in (['stagger','parallel','serial'] if n==6 and kind!='setup' else ['stagger']):
                    for direct in [False,True]:
                        a=Lift(n,1,(21,4,8),v,sched,direct=direct)
                        raw,m=a.run(kind)
                        assert a.reply==([1] if kind=='setup' else [1,1])
                        assert raw.split(b'}\n')[1]==Lift(n,0,(0,0,0),v,sched,direct=direct).run(kind)[0].split(b'}\n')[1]
                        yield m

def emit(name,data):
    p=HERE/'evidence'/name
    if '--record' in sys.argv:p.write_text(data)
    assert p.read_text()==data,p
if __name__=='__main__':
    rows=list(costs())
    emit('costs.json',dump(rows))
    for a in rows:
        if a['schedule'] not in ['baseline','stagger'] or a['variant']=='alt8':continue
        print(a['n'],a['kind'],a['variant'],int(a['direct']),a['statements'],a['turns'],a['peak'],a['ops'].get('read',0))

