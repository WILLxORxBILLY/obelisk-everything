"""Give one product back where removing the crossings buys the most linear work."""
from derive import *
def spend(g,Y):
    H,F,Z,r,b=extract(g)
    costs=[];best=None
    for i,h in enumerate(H):
        if len(h)<2:continue
        a=factor(g,split=i)
        z=verify_all(a,Y);costs.append([z['xor'],i,z['products']])
        if best==None or z['xor']<best[0]:best=z['xor'],i,a
    v,i,a=best
    out,b=prune(a);result=verify_all(out,Y)
    dump('net.json',out)
    dump('choices.json',dict(costs=costs,selected=i,prune=b,final=result))
    print(i,v,result)
if __name__=='__main__':
    Y=struct.unpack('<8192Q',Path(sys.argv[1]).read_bytes())
    spend(readnet(sys.argv[2]),Y)
