"""Endpoint routings from 3301c195, audited as address assignments."""
from relation import *
def rename(M,p):
    return tuple(sum(bit(M,i,j)<<b for b,j in enumerate(p))for i in p)
def generators(row):
    w=row['word'];M=tuple(row['trace'][0]['B']);H=M
    p=list(range(len(M)))
    for j,i in enumerate(w):
        assert bit(H,i,i+1)
        H=move(H,i,i+1)
        a=list(range(len(M)));a[i],a[i+1]=a[i+1],a[i];H=rename(H,a)
        p[i],p[i+1]=p[i+1],p[i]
        assert p==row['trace'][j+1]['p'] and list(H)==row['trace'][j+1]['B']
    assert H==M
    return p
def main():
    prev=json.loads(Path('paths-3301.json').read_text())
    results={}
    for k,V in BANKS.items():
        n=len(V);M=gram(FORMS[n],V)
        R=prev[k];assert tuple(R['F'])==V and tuple(R['M'])==FORMS[n]
        gens=[generators(row) for row in R['rows']]
        identity=tuple(range(n));Q=[identity];group={identity}
        for p in Q:
            for h in gens:
                q=tuple(p[j] for j in h)
                if q not in group:group.add(q);Q.append(q)
        assert len(Q)==math.factorial(n)
        D=Counter(rename(M,p)for p in Q)
        assert set(D.values())=={D[M]}
        results[k]=dict(order=len(Q),classes=len(D),automorphisms=D[M],bits=(len(D)-1).bit_length(),
                        hot=sum(tap(m)for m in D),edges=sum(v.bit_count() for v in M)//2)
        print(k,results[k])
    write('routing',results)
if __name__=='__main__':main()
