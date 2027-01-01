"""Rebuild the starting basis without using an archived program."""
from prune import *
def build(path):
    y,T,M,d,rep,U,S,k,bill=instance(path)
    P,_=terms(U,k,[])
    J=Span(wires(assemble(U,k,rep,P)))
    missing=[(i,j) for i,row in enumerate(M) for j,x in enumerate(row) if J.add(x)]
    V={x:v|(pack(M[i][j]>>x&1 for i,j in missing)<<48) for x,v in U.items()}
    log,B,t=descend(V,k)
    results=[];nets=[]
    for j in range(len(log)+1):
        P,z=terms(V,k,log[:j]);g=assemble(V,k,rep,P,log[:j]);verify(g,T)
        net,r=emit(g,M,d,y)
        w,v=remake(net)
        w=factor(w)
        out,h=prune(w)
        price=verify_all(out,y)
        results.append(price);nets.append(out)
    print(results)
    # Return every prefix, retaining the declared selection for this replay.
    for j,net in enumerate(nets):dump(f'prefix{j}.json',net)
    dump('source.json',dict(source=hashlib.sha256(Path(path).read_bytes()).hexdigest(),results=results,missing=missing,mask=k,log=log))
if __name__=='__main__':build(sys.argv[1])
