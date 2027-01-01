"""Relax mask disjointness too. Charge both intersections via prepared local banks."""
from fusion import *
def descend(S,k):
    chunks=part(S,k)
    order=sorted({x&~k for x in range(1024)})
    log=[];trial=[]
    def evaluate(ops):
        _,A,_=rebase(chunks,order,ops)
        _,cap=intersections(A)
        return sum(map(len,A))-sum(cap)//2,A
    while True:
        b,A=evaluate(log)
        options=sorted((evaluate(log+[(i,j)])[0],i,j) for i,j in itertools.permutations(range(len(chunks)),2))
        trial.append(dict(bound=b,alternatives=options))
        r,i,j=options[0]
        if r>=b:return log,A,trial
        log.append((i,j))
def main():
    T,(R,K,acc,m),M=contract()
    rep=repeated(T);S=augment(shifted(T,rep),M)
    k=min(json.loads((Path(sys.argv[1])/'trials.json').read_text()),key=lambda d:d['full']['change'])['mask']
    log,A,trial=descend(S,k)
    E,dims=intersections(A)
    trace=[]
    for k0 in range(len(E)):
        chosen=fill(A,E[k0:]+E[:k0])
        trial0=dict(rotation=k0,bindings=len(chosen))
        trace.append(trial0)
        if len(chosen)!=sum(dims)//2:continue
        g=assemble(S,k,rep,chosen,log)
        net,stats=layers(g,M,m)
        trial0.update(changes=net['ands'],queries=stats['overlapQueries'],pairChoices=stats['pairChoices'])
        if net['ands']==g['ands']+4+24:break
    assert net['ands']==g['ands']+4+24==185
    cost=validate(net,T,R,K,acc)
    print(log,verify(g,T),cost)
    dump('proof.json',dict(plan=log,rounds=trial,pairs=chosen,dimensions=dims,attempts=trace,
        basis=list(map(len,A)),static=verify(g,T),full=cost,**stats))
    dump('static.json',g);dump('net.json',net)
    apply_native(g,H,T)
if __name__=='__main__':main()
