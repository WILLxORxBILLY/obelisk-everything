"""Independent arithmetic adapter for the length-ten live stimuli only."""
from peers.literal import split,unpack,hit,blocks,C,path
from functools import lru_cache
import json,sys
from pathlib import Path
@lru_cache(None)
def short(c):
    n,x,z,r=unpack(c)
    if n<2:return 0
    a,b=split(c)
    i,_,y,_=unpack(a);j=n-i
    t,u,v=hit(x,z),hit(x,y),hit(y,z)
    _,_,_,lo,_,step=next(row for row in blocks(n,t) if row[:3]==(i,u,v))
    d=(r-lo)//step
    return lo+d*step+(short(a)*C[j][v]+short(b) if i<=j else short(b)*C[i][u]+short(a))
def code(s,c):
    if s=='Dense':return c
    n,x,z,_=unpack(c)
    r=sum(C[j][hit(x,z)] for j in range(n))+short(c)
    if s=='Wide':return (x<<63)+(z<<57)+r
    return (3906*67<<50)+x-1 if n==0 else (((x-1)*62+(x if z==63 else z)-1)*67<<50)+r
def specimen(s):
    c=path(10,[4,1]+[4]*8)
    a,b=split(c)
    return [code(s,k) for k in [a,b,c]]
def twin(s,engine,dest):
    from live import run, tempfile
    a,b,c=specimen(s)
    with tempfile.TemporaryDirectory() as folder:
        def call(op,values):
            return run(s,op,values,engine,Path(folder)/'Physical.obl')
        deposit=call('Join',[a,b])
        assert deposit['outputs']==[0,0,c,1]
        withdraw=call('Split',[deposit['outputs'][2]])
        assert withdraw['outputs']==[a,b,0,1]
        dest.write_text(json.dumps([deposit,withdraw],indent=1)+'\n')
if __name__=='__main__':
    for s in ['Stride','Wide']:twin(s,sys.argv[1],Path(sys.argv[2])/('live-'+s.lower()+'.json'))
