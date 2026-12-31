"""Fixed contract controls including charged formation, transport faults and whole-source substitution."""
from extras import *
from pipeline import invoke,getvalue
from costs import emit
import tempfile
from concurrent.futures import ThreadPoolExecutor

def cases():
    for v in ('paper','seven','best7','five','eight','alt8'):
        n=8 if v in ('eight','alt8') else 6
        q=(21,4,8)
        for u in (0,1):
            for k in ['data','setup','reuse','stop']:
                a=Lift(n,u,q,v,'stagger',direct=True)
                want=[1,reference(a.F,*q)] if k in ('data','reuse') else [1]
                yield v+'EU'[u]+k,a,k,want
        for k in ('data','setup','reuse'):
            yield v+'Braid'+k,Lift(n,1,q,v,'stagger'),k,([1] if k=='setup' else [1,1])
        if v not in ('paper','five','eight'):continue
        for k in ('setup','data'):
            faults=(['cross','alias','hole','off','drift'] if k=='setup' else ['damage'])
            for mode in faults+['move','both','skip','clone','late']:
                a=Lift(n,1,q,v,'stagger',mode,True)
                b=int(mode in ('move','both','drift'))
                yield v+k+mode,a,k,([b] if k=='setup' else [b,b])
        drift=(3,1,2) if n==6 else (1,1,2)
        assert reference(frame(n,1),*drift)==0
        yield v+'drift',Lift(n,1,drift,v,'stagger','drift',True),'data',[1,1]
        if n==6:
            xyz=(1,4,1)
            assert reference(frame(n,1),*xyz)==0
            for mode in ('ok','wrongC'):
                yield v+'spectator'+mode,Lift(n,1,xyz,v,'stagger',mode,True),'data',[1,int(mode=='wrongC')]
            for label,typ,sched in [('parallel',Lift,'parallel'),('serial',Lift,'serial'),('clique',Clique,'serial')]:
                for k in ('data','reuse'):
                    yield v+label+k,typ(6,1,q,v,sched,direct=True),k,[1,1]
        if v in ('five','eight'):
            for k in ('setup','data','reuse'):
                yield v+'Paid'+k,Paid(n,1,q,v,'stagger'),k,([1] if k=='setup' else [1,1])

def score(exe,path,src,want,name,record):
    z=csv([0]*len(want))
    tail=(' force('+z+',0,other(packet,'+csv(want)+'),0)\n').encode()
    good=src+b'prove'+tail
    wrong=src+b'refute'+tail
    p=HERE/'native'/(name+'.obl')
    if record:p.write_bytes(good)
    assert p.read_bytes()==good
    d=invoke(exe,path,good)
    assert d['packet']==want,(name,d['packet'],want)
    assert execute(exe,path,wrong,2)==want
    return d,dict(name=name,packet=want,source=sha(src),judged=sha(good),inverted=sha(wrong))


def run_one(exe,folder,record,item):
    name,a,k,w=item
    path=folder/(name+'.obl')
    src,m=a.run(k)
    d,row=score(exe,path,src,w,name,record)
    row['cost']=m
    row['path']=[]
    def read(v):
        if v in a.inputs:return a.v[v]
        return getvalue(d,v,a.r)
    for key in a.actors if k!='stop' else []:
        assert read(key)==a.v[key],(name,key,read(key),a.v[key])
    for l,x,y,z in a.lifts:
        trip=[read(t) for t in (x,y,z)]
        assert trip==[a.v[t] for t in (x,y,z)]
        if a.mode!='damage':assert trip[0]==trip[2]
        row['path'].append([l,*trip])
    row['products']=[[read(v) if v else None for v in rec] for rec in a.records]
    return row

def packed(exe,tmp,record):
    rows=[]
    for n,v in [(6,'five'),(8,'eight')]:
        for mode in ('ok','skip','both','clone','move'):
            for kind in (['setup','data','reuse'] if mode=='ok' else ['data']):
                for who in ['old',v]:
                    q=(21,4,8)
                    raw=(Rack(n,1,q,mode).source(kind)[0] if who=='old' else
                         Lift(n,1,q,v,'stagger',mode,True).run(kind)[0])
                    name='Packed'+str(n)+who+mode+kind
                    out,price=pack(raw,n,who)
                    want=[1] if kind=='setup' else ([0,0] if mode in ('skip','clone') else [1,1])
                    d,row=score(exe,tmp/'pack.obl',out,want,name,record)
                    rows.append(dict(**row,cost=price))
    return rows

def wrong_product(exe,tmp,record):
    rows=[]
    for n,v in [(6,'five'),(8,'eight')]:
        a=Lift(n,1,(21,4,8),v,'stagger',direct=True)
        a.prepare()
        actor=a.actors[0]
        p=a.op('produce',actor,actor,value=0)
        z=a.op('produce',actor,a.zero,value=0)
        h=a.turn(actor,actor)
        bits=[a.eq(p,z),a.eq(h,p),a.eq(h,actor)]
        a.set(csv(bits),None,3,'read packet')
        raw=a.head+('\n'.join(a.src)+'\n').encode()
        _,row=score(exe,tmp/'erase.obl',raw,[1,0,1],'Erase'+str(n),record)
        rows.append(dict(**row,paid_products=2))
    return rows

def main(exe,record):
    with tempfile.TemporaryDirectory() as w,ThreadPoolExecutor(max_workers=3) as pool:
        jobs=[pool.submit(run_one,exe,Path(w),record,c) for c in cases()]
        rows=[j.result() for j in jobs]
        rows+=packed(exe,Path(w),record)+wrong_product(exe,Path(w),record)
    assert len(set(r['name'] for r in rows))==len(rows)
    emit('controls.jsonl',''.join(map(dump,rows)))
    for a in rows:
        if 'Paiddata' in a['name'] or 'cliquedata' in a['name'] or 'Packed' in a['name'] and 'okdata' in a['name']:
            print(a['name'],a['cost']['statements'],'assignments',a['cost']['ops'])
        if 'spectator' in a['name']:print(a['name'],a['packet'],a['products'])
    print(len(rows),'native judgments, same number individually inverted')
if __name__=='__main__': main(sys.argv[1],'--record' in sys.argv)

