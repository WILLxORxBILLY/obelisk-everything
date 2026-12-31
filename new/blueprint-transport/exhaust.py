"""Actual original interpreter, every full input, actor path and reverse path."""
from machine import *
from pipeline import invoke,getvalue
from costs import emit
import tempfile
from concurrent.futures import ThreadPoolExecutor

def evaluate(variant,q):
    n=8 if variant in ('eight','alt8') else 6
    x=q
    m=metric(n)
    path=[x]
    for v in ACTORS[variant]+ACTORS[variant][::-1]:
        x^=v*((cols(m,v)&x).bit_count()&1)
        path.append(x)
    assert path==path[::-1]
    mid=path[len(ACTORS[variant])]
    if n==8:assert mid==cols(B[8],q)
    elif variant!='five' or q<64:assert mid==cols(MATRIX,q)
    return path

def batch(v,base):
    n=8 if v in ('eight','alt8') else 6
    a=Lift(n,0,(0,0,0),v,'stagger',direct=True)
    a.prepare()
    paths=[]
    tests=[]
    for x in range(base,base+32):
        w=a.fixed_vector(x)
        steps=[]
        for p in a.actors+a.actors[::-1]:
            w=a.turn(p,w)
            steps.append(w)
        paths.append((x,steps))
        tests.append(a.eq(w,a.fixed_vector(x)))
    a.set(csv(tests),None,len(tests),'read packet')
    data=a.head+('\n'.join(a.src)+'\n').encode()
    return data,paths,n

def verify(exe,tmp,v,base,save):
    src,paths,n=batch(v,base)
    path=tmp/(v+str(base)+'.obl')
    values=invoke(exe,path,src)
    assert values['packet']==[1]*len(paths)
    mids=[];chain=[]
    for x,steps in paths:
        trace=[x]+[getvalue(values,t,n) for t in steps]
        assert trace==evaluate(v,x)
        mids.append(trace[len(steps)//2])
        chain.append(trace)
    if base==0:
        f=HERE/'native'/('All'+v+'.obl')
        if save:f.write_bytes(src)
        assert f.read_bytes()==src
    return dict(variant=v,base=base,bytes=len(src),source=sha(src),outputs=mids,trace=sha(dump(chain).encode()))

def main(exe,save):
    with tempfile.TemporaryDirectory() as tmp,ThreadPoolExecutor(max_workers=3) as pool:
        jobs=[pool.submit(verify,exe,Path(tmp),v,base,save) for v in ACTORS
              for base in range(0,256 if v in ('eight','alt8') else 1024,32)]
        answers=[j.result() for j in jobs]
    emit('exhaust.jsonl',''.join(map(dump,answers)))
    for v in ACTORS:
        outputs=[x for a in answers if a['variant']==v for x in a['outputs']]
        count=len(outputs); assert sorted(outputs)==list(range(count))
        delta=sum(y!=cols(MATRIX,i) for i,y in enumerate(outputs)) if count==1024 else None
        print(v,count,'inputs',2*count*len(ACTORS[v]),'intermediate and reverse results. Full A discrepancies',delta)
if __name__=='__main__':main(sys.argv[1],'--record' in sys.argv)

