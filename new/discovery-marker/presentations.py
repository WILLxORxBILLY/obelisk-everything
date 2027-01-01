"""Transport the actual 47-output compiler across the previous 128 presentations."""
from tensor import *
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'discovery-orbits'))
import controller as old
def normalize(A,Y):
    # Reconstruct the invariant pin frame used in the earlier study, with no
    # given weight selected to split the axes.
    u=A[0];X=[min((x,x^u),key=int.bit_count) for x in A[1:]]
    for w in sorted({y.bit_count() for y in Y}):
        sig=[(x.bit_count(),sum((x&y).bit_count() for y in Y if y.bit_count()==w)) for x in X]
        if len(set(sig))==len(X):break
    assert len(set(sig))==len(X)
    order=sorted(range(10),key=sig.__getitem__)
    keys=[pack(X[i]>>j&1 for i in order) for j in range(231)]
    rows=sorted(range(231),key=keys.__getitem__)
    cols=sorted(range(47),key=lambda i:pack(Y[i]>>j&1 for j in rows))
    T={keys[j]:pack(Y[i]>>j&1 for i in cols) for j in rows}
    return T,order,cols,[int(x!=a) for x,a in zip(X,A[1:])],w
def main():
    c=Core();bank=old.R.inputs(c);c.close()
    t=[];reference=None
    for seed in range(128):
        A,Y,_=old.present(bank,seed)
        T,order,cols,flips,w=normalize(A,Y)
        if reference is None:
            reference=T
            rep=repeated(T);S=shifted(T,rep)
            best=cuts(S)[0]
            net,prices=build(S,best[1],rep)
            print(best,prices,verify(net,T))
            assert net['ands']==208
        assert reference==T
        # The circuit is compiled once. Restore the presented input and output wires.
        n=Net(10)
        wires=[0,1]+[n.op('other',2+i,flips[i]) for i in order]
        for op,a,b in net['nodes']:wires.append(n.op(op,wires[a],wires[b]))
        n.roots=[wires[net['roots'][cols.index(i)]] for i in range(47)]
        given={pack(x>>j&1 for x in A[1:]):pack(y>>j&1 for y in Y) for j in range(231)}
        bill=verify(n.result(),given)
        assert bill['change']==208
        t.append(dict(seed=seed,signature=old.digest([A,Y]),price=bill,weight=w))
    assert len(set(r['signature'] for r in t))==128
    dump('presentations.json',t)
if __name__=='__main__':main()
