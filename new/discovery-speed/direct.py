"""Standalone synthesis. Reuse truth columns and the decoder span for all choices."""
from accelerate import *
def run(path):
    y,T,M,d,rep,U,S,k,bill=instance(path)
    P,_=terms(U,k,[])
    J=Span(wires(assemble(U,k,rep,P)))
    missing=[(i,j) for i,row in enumerate(M) for j,x in enumerate(row) if J.add(x)]
    V={x:v|(pack(M[i][j]>>x&1 for i,j in missing)<<48) for x,v in U.items()}
    log,_,_=descend(V,k)
    inputs=[pack(x>>i&1 for x in range(8192)) for i in range(13)]
    expected=[pack(v>>i&1 for v in y) for i in range(64)]
    def check(net):
        vals=evalnet(net,8192,inputs)
        assert [vals[j] for j in net['roots']]==expected
        return len(net['nodes'])-net['ands']
    for n in range(len(log)+1):
        P,_=terms(V,k,log[:n])
        a=assemble(V,k,rep,P,log[:n]);verify(a,T)
        net,stats=emit(a,M,d,y)
        if net['ands']<185:break
    w,_=remake(net);check(w)
    g,_=prune(factor(w));check(g)
    assert g['ands']==184
    H,F,Z,r,b=extract(g)
    costs=[];best=None;cache={}
    for i,h in enumerate(H):
        if len(h)<2:continue
        a=factor(g,split=i,cache=cache)
        before=check(a);out,details=prune(a);price=check(out)
        costs.append(dict(index=i,raw=before,after=price,products=out['ands'],**details))
        if best==None or price<best[0]:best=price,i,out
    dump('net.json',best[2]);dump('choices.json',dict(costs=costs,selected=best[1]))
    print('Final',best[0],best[1])
if __name__=='__main__':run(sys.argv[1])
