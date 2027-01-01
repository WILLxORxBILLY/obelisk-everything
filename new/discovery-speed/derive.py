"""Standalone derivation from the response function under a product budget."""
from prune import *
def derive(path):
    y,T,M,d,rep,U,S,k,bill=instance(path)
    P,_=terms(U,k,[])
    J=Span(wires(assemble(U,k,rep,P)))
    missing=[(i,j) for i,row in enumerate(M) for j,x in enumerate(row) if J.add(x)]
    V={x:v|(pack(M[i][j]>>x&1 for i,j in missing)<<48) for x,v in U.items()}
    audit=dict(mask=k,search=bill,missing=missing,source=hashlib.sha256(Path(path).read_bytes()).hexdigest())
    for name,A in [('min',V),('equal',S)]:
        log,B,t=descend(A,k)
        tried=[]
        for j in range(len(log)+1):
            P,z=terms(A,k,log[:j]);g=assemble(A,k,rep,P,log[:j])
            verify(g,T)
            net,r=emit(g,M,d,y)
            tried.append(dict(**z,**r))
            if r['products']<=185:break
        w,v=remake(net)
        t1=verify_all(w,y)
        w=factor(w)
        t2=verify_all(w,y)
        out,h=prune(w)
        final=verify_all(out,y)
        audit[name]=dict(log=log,rounds=t,tried=tried,prices=v,rebased=t1,factored=t2,prune=h,final=final)
        print(name,final,flush=True);dump(name+'.json',out)
    dump('proof.json',audit)
if __name__=='__main__':derive(sys.argv[1])
