"""Recover the maximum allowed block support from the rational inputs alone."""
from modes import *
def forced(raw,h=1):
    assert h>=1
    x=unpack(raw)
    # Compress global signs only through the moment equations.
    slots=[i for i,z in enumerate(x) if z!=None]
    W=list(product(range(8),repeat=h+1)); n=len(W)
    columns=[]
    for w in W:
        a,c,b=zip(*(T[i] for i in w))
        v=edge(*T[w[0]],*T[w[1]])
        columns.append([v[j]-x[j] for j in slots]+[a[0]*c[j]-x[0] for j in range(1,h+1)]
                   +[c[0]*a[j]-x[0] for j in range(1,h+1)]
                   +[int(w[:-1]==u)-int(w[1:]==u) for u in product(range(8),repeat=h)])
    M=list(zip(*columns));alive=set()
    # Homogeneous balance and moments. Demand total at least one on the unseen columns.
    while len(alive)<n:
        d=[int(i not in alive) for i in range(n)]
        plan,y=old.simplex([*M,d],[0]*len(M)+[1])
        if y:break
        alive.update(plan)
    labels={};E={}
    for i in sorted(alive):
        w=W[i];labels[w[:-1]]=T[w[0]]
        E.setdefault(w[:-1],[]).append(w[1:])
    return labels,E

def test():
    q=read('filters')
    for k in ['good','bad']:
        d=q[k]
        labels,E=forced(d['point'])
        G={v[0]:[j[0] for j in row] for v,row in E.items()}
        assert len(G)==8 and all(set(row)==set(d['graph'][str(v)]) for v,row in G.items())
        from predict import analyze
        r=classify(labels,E)
        print(k,len(labels),sum(map(len,E.values())),r['spaces'],r['status'],'old test',bool(analyze(labels,E)))
    assert not forced([1,0,0,0,-1,None,None,None,None,None])[0]
    print('empty support verified')
if __name__=='__main__':
    if len(sys.argv)==1:test()
    else:
        V,E=forced(json.loads(sys.argv[1]),int(sys.argv[2]))
        print(classify(V,E) if V else 'empty support')
