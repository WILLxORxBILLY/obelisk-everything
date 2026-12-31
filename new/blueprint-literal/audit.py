"""Independent scalar F18 audit of the physical receipts. No gate evaluator."""
from live import *
from ports import B,fan
from examples import specimen

T=[[t^a if B(a,t) else t for t in range(16)] for a in range(16)]
def execute(w,r):
    for op in w:
        d=slot(op[0]);q=r[d]
        for k in word(op):
            a=r[op[1]] if k=='x' else r[op[2]] if k=='y' else int(k)
            q=T[a][q]
        assert q in (1,2)
        if op[-1] not in 'CI':assert (q if op[0]<0 else r[d])==1
        r[d]=q
def decode(r,k,op):
    fields=[k,k,k,1] if op in ('Join','Split') else [*shape('Wide' if k==69 else 'Dense',op),1]
    assert max(r[sum(fields):])==1
    return [sum((r[sum(fields[:i])+j]-1)<<j for j in range(w)) for i,w in enumerate(fields)]
def audit(engine=None):
    jobs=turns=calls=reads=total=0
    for s in SCHEMES:
        logs=json.loads((DATA/('live-'+s.lower()+'.json')).read_text())
        a,b,c=specimen(s)
        targets=[('Join',[a,b],[0,0,c,1]),('Split',[c],[a,b,0,1])]
        if s=='Dense':
            p=44022719825636581393;l=433948538707861521;limit=288860735533098613311
            targets=[('Load',[10,1],[74,356,1]),('Load',[10,2],[138,0,0]),('Load',[1,0],[1,0,1]),
             ('Open',[p],[p,10+(15<<6)+(10<<12),1]),('Join',[l,390],[0,0,p,1]),
             ('Split',[p],[l,390,0,1]),('Join',[356,388],[356,388,0,0]),('Split',[limit],[0,0,limit,0])]
        for log,(op,values,out) in zip(logs,targets,strict=True):
            assert (s,op,values,out)==(log['scheme'],log['op'],log['inputs'],log['outputs'])
            size=log['size'];end,w=program(s,op,log['block'])
            assert sha(pack(w))==log['program'] and log['slots']==end
            r=prepare(s,op,values,end);assert sha(r)==log['initial']
            for entry,i in zip(log['chunks'],range(0,len(w),size),strict=True):
                ops=w[i:i+size]
                raw,index,t=source(ops,r)
                execute(ops,r)
                assert entry==[i,t,len(index),len(raw),sha(raw),sha(r)]
                turns+=t;calls+=1;reads+=4*len(index);total+=len(raw)
            assert decode(r,bits(s),op)==out and log['turns']==sum(c[1] for c in log['chunks'])
            if engine:
                with tempfile.TemporaryDirectory() as temp:
                    assert run(s,op,values,engine,Path(temp)/'Each.obl',size)==log
            jobs+=1
    print(jobs,'physical jobs',turns,'turns',calls,'setup turns',reads,'coordinate probes',total,'source bytes')
def guard():
    w=fan()
    for v in range(64):
        r=bytearray([1+(v>>j&1) for j in range(6)]+[1]*93);old=r.copy()
        execute(w,r)
        assert list(r[6:69])==[1+(v==i) for i in range(1,64)] and r[69:]==old[69:]
        execute(inv(w),r);assert r==old
    print('All 64 port strobes checked, including all-off. One way',sum(len(word(op)) for op in w),'turns')
    # Exhaust the one- and two-control positional orders, signs and bits.
    import itertools
    for m,k in [(1,'C'),(2,'A')]:
        for loc in itertools.permutations(range(6),1+m):
            for raw in range(64):
                a=bytearray([1+(raw>>j&1) for j in range(6)])
                if m==2 and a[loc[0]]!=1:continue
                op=(*loc,k);b=a.copy();ops=list(local(op))
                assert len(ops)==1+6*distance(op)
                execute([op],a);execute(ops,b);assert a==b
                execute(list(local(inv([op])[0])),b)
                assert b==bytearray([1+(raw>>j&1) for j in range(6)])
    print('Restoring routes checked for every placement on six slots')
if __name__=='__main__':
    guard()
    audit(sys.argv[1] if len(sys.argv)>1 else None)
