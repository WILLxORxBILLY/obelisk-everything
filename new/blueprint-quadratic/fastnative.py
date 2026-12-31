"""Separate paid sessions with the faster adaptive controller."""
from service import *
def run(exe,path,save):
    def emit(rel,raw):
        f=HERE/rel
        if save: f.write_bytes(raw)
        assert f.read_bytes()==raw, f
    rows=[]
    for n,u in [(6,0),(6,1),(8,0),(8,1)]:
        f=frame(n,u)
        log=[]
        name='EU'[u]+str(n)
        q,d=drive(exe,path,n,f,'paired',lambda i:False,log,
                  lambda raw:emit('native/'+name+'Paired.obl',raw))
        for x,y,z,b,v in q:
            assert v==b==reference(f,x,y,z)
        assert [[c['x'],c['y'],z,b,b] for c in d['history']
            for z,b in zip(c['readers'],c['bits'],strict=True)]==q
        rows.append(dict(name=name,n=n,frame=f,requests=log,**d))
        print(name,len(q),'reads',len(d['history']),'columns',d['answer'])
    emit('evidence/paired.json',dump(rows).encode())
if __name__=='__main__':
    with tempfile.TemporaryDirectory() as w:
        run(sys.argv[1],Path(w)/'Pair.obl','--record' in sys.argv)
