"""Reprice each possible expenditure after pruning, including discarded candidates."""
from derive import *
def run(path,file):
    Y=struct.unpack('<8192Q',Path(path).read_bytes());g=readnet(file)
    H,F,Z,r,b=extract(g)
    costs=[];best=None
    for i,h in enumerate(H):
        if len(h)<2:continue
        a=factor(g,split=i)
        pre=verify_all(a,Y);out,details=prune(a);z=verify_all(out,Y)
        costs.append(dict(index=i,raw=pre['xor'],after=z['xor'],products=z['products'],**details))
        if best==None or z['xor']<best[0]:
            best=z['xor'],i,out
            print('record',i,z,flush=True)
    dump('net.json',best[2]);dump('choices.json',dict(costs=costs,selected=best[1]))
if __name__=='__main__':run(*sys.argv[1:])
