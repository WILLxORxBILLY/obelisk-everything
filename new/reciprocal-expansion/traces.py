from study import *
def traces(M,K):
    S=Square(M)
    def trace(reverse,short):
        v=K['e']
        seq=[v]
        for h in [K['h'],K['z']][::-1 if reverse else 1]:
            w=S.factors(h)
            for x in (w[:-1] if short else w):
                v=S.turn(x,v)
                seq.append(v)
        return dict(seq=[str(s)for s in seq],answer=S.b(K['reader'],v))
    allpaths=[[trace(rev,short) for rev in [0,1]]for short in [0,1]]
    for i in range(2):
        assert (allpaths[i][0]['seq'][-1]==allpaths[i][1]['seq'][-1])==(i==0)
    for d in ('h','z','e','reader'):assert K[d]<2**53
    return allpaths
if __name__=='__main__':
    A=json.loads(Path('evidence/atlas.json').read_text())
    save('traces',[traces(M,K['fork'])for M,K in zip([four,cube],A[1:])])
