"""No chunk boundaries. Supply real pins directly and observe every slot once."""
import lzma
from live import *
from examples import specimen,code
from peers.literal import load

def fixture(s,op):
    a,b,c=specimen(s)
    return dict(Join=([a,b],[0,0,c,1]),Split=([c],[a,b,0,1]),Load=([10,1],[74,code(s,load(10,1)),1]),Open=([c],[c,10+(15<<6)+(10<<12),1]))[op]
def one(dest,engine,s,op,file,record=False):
    name=module(s,op);end,w=program(s,op)
    input_,expect=fixture(s,op)
    reg=prepare(s,op,input_,end)
    src,ix,n=source(w,reg,True)
    path=dest/(name+'.obl.xz')
    if record:path.write_bytes(lzma.compress(src,preset=2))
    else:assert lzma.decompress(path.read_bytes())==src
    if engine:
        invoke(engine,file,src,ix,reg)
        k=bits(s)
        widths=[k,k,k,1] if op in ['Join','Split'] else [*shape(s,op),1]
        observed=[1+(v>>j&1) for v,f in zip(expect,widths,strict=True) for j in range(f)]
        assert list(reg)==observed+[1]*(end-len(observed))
    print(name,n,end,len(src),sha(src),flush=True)
def main():
    record='--record' in sys.argv
    engine=None if sys.argv[1]=='-' else sys.argv[1]
    with tempfile.TemporaryDirectory() as t:
        for s in ['Stride','Wide','Dense']:
            for op in ['Join','Split','Load','Open']:
                one(ROOT/'native/turns',engine,s,op,Path(t)/'All.obl',record)
if __name__=='__main__':main()
